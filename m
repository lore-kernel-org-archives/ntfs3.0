Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677735;
	b=tYgZzjuK7BmnF07YxEVU4sdi4FPdE8c2bkkYISxqL4WHfREswWz2BVJj9dBzZ2jjnMGW
	 /NJfT7VbTUBBtzWeHeIS6+paLB7pE5bbiBSqPVK4+0hTFYFmXBGrgRtkvflN8p64IvDQ5
	 JdlGFOuXykQMGZ3oc6yNW8WFEEBSDlhp0M1hu0DCvtUT0VsStQ5ZdklVbMKkD8zTZph7D
	 JYcr3FyXyMJcspsXW5/d/Lh+3arQgKJWz3BEAHjzXbcmnAY83FTgwQ8FKrxCyLBzFisIq
	 7tPOttlL/wt8BegqYKWjLCPAON8G1JxJdBJJ7AjHdVKOpu4T9qZ/DphV8fMN8ZPGwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4gEmf6Yckpu2/vCSa4DV2kEGMGnnNjPla8LkALyKvjI=;
	b=5S2UtrlrAkpipTPSe3zFOTIu3AI4aE/D1/ORIlz4caFYsWsIfQLTatf69U8fUy+JR204
	 AQgiD4YOtNjHRmt0gdpQ0chLsndNSRewI2DzOD4I1WB4/Zq7MqYUhBm35NytvrcQ2TVwL
	 VJHGEF3iughrtAD0T4WV3CsbhRoOuoLNf4W0LRCA0pmq8fyhxiSBQ9tuEYy1ms/vJame6
	 qUpArGZ6WmiPPBGhWCJjnFDMYwTscLBtD+X9Xx1nzOV+k5ZfMaBhR5W1HC+VCt0RtZHOq
	 ioHhIbh3M9M+cIVjebq0duTAtR4Mg3HG6Qo8s/9UJ4WHUP4Xriny0XovPPmbtNpGt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1UZ7BK4;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC13606A683
	for <ntfs3@lists.linux.dev>; Thu, 31 Dec 2026 00:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC13606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1UZ7BK4
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5625a37a618so2334121cf.0
        for <ntfs3@lists.linux.dev>; Wed, 30 Dec 2026 16:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677734; x=1799282534; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gEmf6Yckpu2/vCSa4DV2kEGMGnnNjPla8LkALyKvjI=;
        b=P1UZ7BK4jZgtnRAmrMxAynnKxKT6KTtOYrVAo2wHdgYRbhjTrNL6FN7UQ09n/qmJyV
         +40aT4QjTUEUbajGvXYtNmKPSb2ZftLl0hqednZoakSlTGZ3VcLPTgXHhDFK6Pzbg/SU
         8tretxiiVo3NRmJXoD0PiZ/FDk5Vq5vFmGA+qFcD5Exh1Uv+PkLfBvvGfEra6AQBni3A
         A/ANqoA7pN+nOZf7iQGILYpF9LsUX/wZzfWNB2qo2XtWIpEHc5W+I6J/xVfW/Yhp+AJ9
         qz1gUZGdkjR9WZc35g9smJUrUsfSap/Jv9YBDJg6ed8C5s0o8OYnBXY01kETc3ao+Ebg
         eXRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677734; x=1799282534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gEmf6Yckpu2/vCSa4DV2kEGMGnnNjPla8LkALyKvjI=;
        b=TVGJecKHnd/lxV6fVFlXsMz2HqrDNvwkVZnr3gUeXxsEQLZNAvpBKKPnkqHb9X+xbX
         p8yKm7Iluh4fWVmEctxf5gyIW7X3Z7rqCs2V46aih+fClCaTgJd2jjKefASiweTifkvd
         Cqqs9Y7BRtJ4MHQw0u++R7O1ga+YLdiqD/P7IyWkE8Mjwq2RPvYXG7Nqlg8J8vXXHlEz
         C61ty5/S7tvzK/1BbfJFHPQraokWMkIHNE/WtHnT+6Wy29v6JU/A76NJdm4QDyFegftY
         xxON8CwJH/mu6+hFweVZXIki7py+kTBVYjRakzK7nPwa6ov1ipNxZupt6SB+7U6wLFjb
         Sk/Q==
X-Gm-Message-State: AB4q+uGTdlXBprXfvNHK3QvhMZ/kcje7u5rOdHqDKlNxQEo+S2bOsHks
	v1pqBr/ZLzZW8fLREo3WPmP5SLXzdjlUl3jC27iB+dDpY2pmQXRrtPSsRtsuRw==
X-Gm-Gg: AZFdTZdYbtc+Nq/NOD7z1JD+oJHyFbciW6D8FEUa3hh8T13MMaZTDwKeZndx9RXaYzq
	a8uU9A4Y8hv/4anHJ8B298QuvULBBKgs8Yj00JleYeg4nC0CwxmOo2eJUrgMICnlPbDXtAUkDnJ
	QAJDDrvAfC8wyGy/DsS2cPArN2aqucg3D8fCxW5twnJM9Qsi9QyQBIvBReZTgAig3TT3o0gPOA4
	v7rc8HhyA9m2bm95fkauCxqRO//bamcFhk41wxGstjdlRK7Qp3WxnKKSyLaWYTA0UL4odHQHmyI
	zbwKq9cmMaeNDuHt8Zw8VMstuChMKVImJ1e2rofoWOdrSBGJb0LD8Yi2OXVgef3YS3CHifSfkC0
	vURwHoSiYw2pthgcl8Xwc4Jqn8lwRi+LV8M70kaVaZoc7AsGgyWwyeU/FjX0ATlWkcStz/bjn2u
	VsSPnwwOIvJITz9c9RoENju0QoP37ss15pBanTBzFpBPCVl4x9UwjJnXBpLAXy9mKEUSUX4kCpf
	ab5HTaL4uzH7Tj+ECEoNqBy6E+57gaqt+HF+iCNDXcAjTxxqxUGvfJuKhKFnb580XPj6O6iLKu/
	49oXVPwEExggWAsYygedmOuBKKGULXUX6XGEOZZYnFD2AWyXRthkFD76CbsacSeH7QLKpBaS5cR
	g/WPbbpeB5gGdazGzv3E5w9/4NNPL5TB4Kx8TBUo6LFVQk4/7t8jW9IPRPF7z7S/BERuNJi9wZv
	1WN3/dOeXHNtm92NnXck/JfHgWraUMT/4=
X-Received: by 2002:a05:622a:648:b0:560:707a:9074 with SMTP id d75a77b69052e-5622a081c42mr265484631cf.1.1798677733947;
        Wed, 30 Dec 2026 16:42:13 -0800 (PST)
Received: from battlestation (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm250241706d6.23.2026.12.30.16.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:42:13 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Haru Yang <haru@ten.jp>
Subject: [PATCH v2 2/4] fs/ntfs3: compare the names of all attribute list entries
Date: Wed, 30 Dec 2026 19:42:07 -0500
Message-ID: <20261231004209.2537616-3-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231004209.2537616-1-rich.varone271@gmail.com>
References: <20261231004209.2537616-1-rich.varone271@gmail.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An attribute with many fragments is spread over several MFT records. The
attribute list of the file then has one entry for each part, sorted by
type, name and VCN. Two functions compare the name of an entry only if its
VCN is 0. For the later parts al_find_ex() looks at the type and the length
of the name, and al_find_le_to_insert() only at the type.

This goes wrong when a file has a named stream "aa" that is spread over
several records, and another stream "bb":

- Searching for "bb" can return a later part of "aa", because the names
  have the same length. ni_find_attr() does not find "bb" in that record
  and marks the inode of the file as bad. Reading or writing "bb" is enough
  for that. Then the file itself cannot be opened any more, the volume is
  marked dirty, and the next mount is refused.

- Adding "bb" puts it in front of the second part of "aa". The list is
  then: aa, bb, aa, aa. This happens with names of any length. ntfsck
  reports errors, and later changes of "aa" fail. When "aa" grows, its new
  part is put in front of older parts, the write fails with EINVAL, and
  after the next mount "aa" cannot be read (EIO) or is empty. When "aa"
  gets shorter, attr_set_size_ex() steps back in the list, finds "bb"
  there and marks the inode of the stream bad.

The data of the file itself, which has no name, is hit by the second fault
too when it is spread over several records and a stream is added.

Compare the name of every entry in both functions. They are changed
together, because with only one of the changes some streams that work today
fail.

al_find_ex() now skips an entry with another name and does not stop at a
greater one, because in a list from an older kernel the entries of one
stream are not always next to each other. memcmp() is enough there: only
equal names matter, and ntfs_cmp_names() with bothcase set returned 0 only
for identical ones.

If a list is already out of order, al_find_le_to_insert() puts a new part
behind the last smaller part of the same attribute, so that al_find_ex()
still finds all of them. This patch does not sort old lists. In such a
list, making a stream shorter still fails, and a stream whose own parts are
already in the wrong order still cannot be read.

Programs can open named streams since commit be310476e886 ("fs/ntfs3: Add
basic support for alternative data streams"). The mount option "ads" was on
by default there, until commit de0f2cc568f0 ("fs/ntfs3: disable the 'ads'
mount option by default").

Tested on ntfs3 master in a virtual machine with KASAN and lockdep: 26
checks of such files, among them ntfsck and reading the file after a new
mount, failed before and pass with this series. 31 others fail with it,
because ntfs3 loses changes of named streams. That is a separate fault: 29
of them fail without the series too, and 2 cannot run there, because the
mount is refused.

Claude, an AI assistant, found both problems while it reviewed and tested
other changes, and wrote the fix, the tests and this message.

Fixes: be71b5cba2e6 ("fs/ntfs3: Add attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Changes in v2:
- Joins patches 1 and 2 of version 1, because each alone does harm.
- No change in the code. The message is new; it says what is not repaired
  in old lists, why memcmp() is enough and which kernels turn "ads" on.
- Not a fix for the use-after-free in al_find_ex() that was reported on
  25 December:
  https://lore.kernel.org/r/20261225100007.244842674-1-junzheyu1@gmail.com

 fs/ntfs3/attrlist.c | 59 +++++++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 31 deletions(-)

diff --git a/fs/ntfs3/attrlist.c b/fs/ntfs3/attrlist.c
index 8710560cf294..cd46be0ebab7 100644
--- a/fs/ntfs3/attrlist.c
+++ b/fs/ntfs3/attrlist.c
@@ -217,21 +217,15 @@ struct ATTR_LIST_ENTRY *al_find_ex(struct ntfs_inode *ni,
 		if (le->name_len != name_len)
 			continue;
 
-		le_vcn = le64_to_cpu(le->vcn);
-		if (!le_vcn) {
-			/*
-			 * Compare entry names only for entry with vcn == 0.
-			 */
-			diff = ntfs_cmp_names(le_name(le), name_len, name,
-					      name_len, ni->mi.sbi->upcase,
-					      true);
-			if (diff < 0)
-				continue;
-
-			if (diff > 0)
-				return ret;
-		}
+		/*
+		 * Compare the name of every entry. Do not stop at a greater
+		 * name: a list from an older version can have a name between
+		 * two entries of another one.
+		 */
+		if (memcmp(le_name(le), name, name_len * sizeof(short)))
+			continue;
 
+		le_vcn = le64_to_cpu(le->vcn);
 		if (!vcn)
 			return le;
 
@@ -250,14 +244,19 @@ struct ATTR_LIST_ENTRY *al_find_ex(struct ntfs_inode *ni,
 /*
  * al_find_le_to_insert
  *
- * Find the first list entry which matches type, name and VCN.
+ * Find the place for a new list entry: before the first entry that is not
+ * smaller in type, name and VCN.
+ *
+ * A list from an older version can have a name between two entries of another
+ * one. Keep the entries of each name in the order of their VCNs even then,
+ * al_find_ex() relies on it.
  */
 static struct ATTR_LIST_ENTRY *al_find_le_to_insert(struct ntfs_inode *ni,
 						    enum ATTR_TYPE type,
 						    const __le16 *name,
 						    u8 name_len, CLST vcn)
 {
-	struct ATTR_LIST_ENTRY *le = NULL, *prev;
+	struct ATTR_LIST_ENTRY *le = NULL, *prev, *pos = NULL;
 	u32 type_in = le32_to_cpu(type);
 
 	ni = ni->base;
@@ -269,26 +268,24 @@ static struct ATTR_LIST_ENTRY *al_find_le_to_insert(struct ntfs_inode *ni,
 			continue;
 
 		if (diff > 0)
-			return le;
+			return pos ? pos : le;
 
-		if (!le->vcn) {
-			/*
-			 * Compare entry names only for entry with vcn == 0.
-			 */
-			diff = ntfs_cmp_names(le_name(le), le->name_len, name,
-					      name_len, ni->mi.sbi->upcase,
-					      true);
-			if (diff < 0)
-				continue;
-
-			if (diff > 0)
+		diff = ntfs_cmp_names(le_name(le), le->name_len, name, name_len,
+				      ni->mi.sbi->upcase, true);
+		if (!diff) {
+			if (le64_to_cpu(le->vcn) >= vcn)
 				return le;
-		}
 
-		if (le64_to_cpu(le->vcn) >= vcn)
-			return le;
+			/* Right after the last smaller VCN of this name. */
+			pos = Add2Ptr(le, le16_to_cpu(le->size));
+		} else if (diff > 0 && !pos) {
+			pos = le;
+		}
 	}
 
+	if (pos)
+		return pos;
+
 	return prev ? Add2Ptr(prev, le16_to_cpu(prev->size)) : ni->attr_list.le;
 }
 
-- 
2.56.1

