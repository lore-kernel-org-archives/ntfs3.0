Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836781;
	b=4vUgRVwHQcb/jOMi7OVZ5bmTl/QvhNTsn1m7u8+mieN2Se4Ilg+9Qo/dYGUC06NE8DUP
	 uenZBh4ecXFXtBNZp41fWohojHNq83j+9B4w5QBCiz0D+my2yzeD1Li1tNW2SGDUBIVqn
	 1FC6gp1kuVXVLj02IhGX17pKK7aSsl+DExaNqlUXPLbJM8tRWKiz1qo2QAL79ojrtZO/v
	 ee04wkaQwEkTuU60fAwO7qfRS07DPmXIFuHB5SfmumXNTDzf111zrSQbpx2hZX3XCBvwI
	 ucPWd1Ckv9QoBuw+4nst+Ejlvdw7n2BcPRQUXcO0Q0ppxcl8wQSJuhHn8pMrBKIAbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836781;
	h=DMARC-Filter:Received:From:Date:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=if2Ipb1s6xFJxcQpMuyBcaAPGfNd0Eqm+ZG02KeomCM=;
	b=yXS+f7Vn62jQ0y68wCZfWIxiRRFUtn2ADjU4vP2CSGlOhdLgJVU0Urr3J1pXcrj9zBps
	 bIQNDeVx6dF8N7hhDNJixOeZW19tvZh13qIuIByQlbcOo5aBtOYk9Mg2LSCd7VPiKSesb
	 Bqt9h1mVEGWbQT48NfcQ9njyNUUg2Lq6NhD/fYN2MMECUr2Sp8hP36ANI5oGFAiupCrAr
	 TuGzfV1OsVXux1T3Nk4pnEiCSEn7Fb+DHhz+t5M7JFMKNymHimYqaYswEKdWsadzRAxYY
	 jt5kONusrQ2aukCgkEX18yEWbvBd3mxI1yIrEk/DUEH9ZpOl+uvTMXeLbrLrPQIowqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3C55606A685
	for <ntfs3@lists.linux.dev>; Wed,  9 Dec 2026 17:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C55606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 3EDFAC9311; Thu, 10 Dec 2026 02:19:40 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Thu, 10 Dec 2026 12:00:02 +0900
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 2/3] fs/ntfs3: count the stream name in d_hash and d_compare
Message-ID: <20261210-ntfs3-label-2@snowrabbit.org>
In-Reply-To: <20261210-ntfs3-label-0@snowrabbit.org>
References: <20261210-ntfs3-label-0@snowrabbit.org>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With "nocase", writing to f:é and then to f:è gives one stream, and
both names read what was written last.  ntfs_d_hash() and
ntfs_d_compare() fall back to ntfs_nls_to_utf16() once they meet a
non-ASCII byte, and that cuts "file:stream" at the ':' for the lookup,
so only "f" is hashed and compared and the second name finds the dentry
of the first.

A dentry name is the whole string, as the ASCII loops already treat it.
Count the stream name back in before hashing and comparing.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/namei.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index f4286c642..9d2a15047 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -403,6 +403,18 @@ struct dentry *ntfs3_get_parent(struct dentry *child)
 	return ERR_PTR(-ENOENT);
 }
 
+/*
+ * ntfs_nls_to_utf16() cuts "file:stream" at the ':' (and zeroes it) for the
+ * lookup.  A dentry name is the whole string, as the ASCII loops below treat
+ * it, so count the stream name back in.  Otherwise two names that differ
+ * only in non-ASCII letters of the stream name hash and compare equal.
+ */
+static void ntfs_join_ads(struct cpu_str *uni)
+{
+	if (uni->ads_len)
+		uni->len += uni->ads_len + 1;
+}
+
 /*
  * dentry_operations::d_hash
  */
@@ -451,6 +463,7 @@ static int ntfs_d_hash(const struct dentry *dentry, struct qstr *name)
 		goto out;
 	}
 
+	ntfs_join_ads(uni);
 	hash = ntfs_names_hash(uni->name, uni->len, sbi->upcase,
 			       init_name_hash(dentry));
 	name->hash = end_name_hash(hash);
@@ -523,6 +536,8 @@ static int ntfs_d_compare(const struct dentry *dentry, unsigned int len1,
 		goto out;
 	}
 
+	ntfs_join_ads(uni1);
+	ntfs_join_ads((struct cpu_str *)uni2);
 	ret = !ntfs_cmp_names_cpu(uni1, uni2, sbi->upcase, false) ? 0 : 1;
 
 out:
-- 
2.54.0 (Apple Git-157)

