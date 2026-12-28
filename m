Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464654;
	b=n1m5JJTi5oQp2/2qpiGXJmQ062Tz1XD+WJxRVeGXj+coWr6Q0SX0fOH5OHsZ5VNgdnfB
	 zcgDW+ekGor3jvw4PCN6QN0+JIS+g3T9p5Td8QujW1zSx/8zXyLG7WNgIIheRm43flJ+k
	 sNkbgrXjiMFucP2k8INz15MJHXwXSrbkP5/urxx7Dnzj9bEN4r9L+R1dQTgCJ7oL6nOhD
	 iWHTwsM8jKYltGM2IatuDl0TvTptf5J8Zpf53RdbMJTR8lr+RnRnAGTYWucfFfc7Uv1su
	 LGOkeMcN6xgpLZvVwK8B0N+bc+uv0jnS0AkJ+Zoo2P8IHi2OgEvKuiIC7D/uCTAY8xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464654;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References;
	bh=GrG09uf4ORl5TMte5Mgfgbw+yi1pNwMQ3LZ/aTrdAIk=;
	b=RwPmV7vUR2KsqrVxGxeZupehBpeGoDl1KrwMPj3PbmeyV8yR1mWA8U2fHFqflHfRQ4Uh
	 f1wMf8dQz/P7CxcA6rxJEHgVmKVQSwBE2scBlvRs4RJ7Iz/HYNqPf63UBen/ZAPoPcpcB
	 /uA2OnRJ2xLOlOJf+5p58/BJlWQ9Y3QAsm9sB2SKckYCFijx+UjkJrvtdCbKLubVyUMhy
	 5vQswOXiRnuJbo12TGTlyDIXeoDsGYFPtFrtR2Gs5ThodLk8kVMrG/MAR6tNu0t0KSzOd
	 J0Qqzvj629h4A628S/LdJ/FlHhGH8BHVzb29vmkhsubhNPZiF5rtnBCzQ6dXG8SN+Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=x4K1RCJm;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 211E1606A686
	for <ntfs3@lists.linux.dev>; Mon, 28 Dec 2026 13:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211E1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=x4K1RCJm
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 23A01C92FC; Mon, 28 Dec 2026 22:30:52 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798464652;
	bh=3Z0EZfa9Ypfzqzy6STdf6bbTmwe8FQy1fqdsXbsPyfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=x4K1RCJmGjGbmH8esxQN4JE4xTZCc1r1WyVJKXyPOYe915wnspzHbCW0zFNSkAkdK
	 O9fAgM4N9ka+vYHjffEam2IMeMiSR+DIv/vX1N7iXQFbASVrX6ft5tOOng4eeOOEZR
	 BVgNklhcRoNzLxqa7BLw9wsfEi9dXL+3KBM3F4zbJ5j3xkTiftd7BF+UJ9V1wlL294
	 rhT9+TK3MTzQDmA6xqGvqlLpb0nw+QhB4Ubp9zSR9oypHSQTjURh1Fx71P0G68SKpc
	 Gmkq4rX2YPJ13yjkfhgX+5HJ7QuBDfkZlDgzAXxaW6AUU3nTQMPffzbU4vLLyYV5JD
	 YmQNFNbxmmN4w==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2] fs/ntfs3: keep the reparse tag of a long symlink in the parent
Date: Mon, 28 Dec 2026 22:02:21 +0900
Message-ID: <20261228-ntfs3-02-v2@snowrabbit.org>
In-Reply-To: <20261125-ntfs3-02-v1@snowrabbit.org>
References: <20261125-ntfs3-02-v1@snowrabbit.org>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list

readdir() returns DT_REG for a symlink with a long target once the
symlink itself has been changed:

  # ln -s $(printf 'a%.0s' $(seq 200)) l
  # touch -h l

After a remount l is a symlink for lstat() and a regular file for
readdir().  ntfs3 keeps the reparse data of such a symlink non-resident,
and ni_update_parent() takes the tag only from resident data, so it
writes 0 over the tag in the parent.

Read the tag from disk when the data is non-resident.

I tried targets of 10, 100, 200, 500 and 1000 bytes.  Without the patch
touch -h made the last three DT_REG, and with it all five stay DT_LNK,
also after chown -h and a rename.

Fixes: 8df35e16a92c ("fs/ntfs3: fix symlinks cannot be handled correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: add the Fixes: and Cc: stable tags.  No change in the code.
v1: https://lore.kernel.org/r/20261125-ntfs3-02-v1@snowrabbit.org

 fs/ntfs3/frecord.c | 45 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index e0a1aa6b6d2..fe7667142f6 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -3013,6 +3013,36 @@ int ni_write_parents(struct ntfs_inode *ni, int sync)
 	return err;
 }
 
+/*
+ * ni_reparse_tag - Return the tag of the reparse point in @attr.
+ *
+ * The tag is the first field of the reparse data (MS-FSCC 2.1.2.2).
+ * ntfs_create_inode() keeps the reparse data of a long symlink
+ * non-resident, so it may have to be read from disk.  Returns 0 if it
+ * cannot be read.
+ */
+static __le32 ni_reparse_tag(struct ntfs_inode *ni, struct ATTRIB *attr)
+{
+	const struct REPARSE_POINT *rp;
+	struct runs_tree run;
+	__le32 tag;
+
+	if (!attr->non_res) {
+		rp = resident_data_ex(attr, sizeof(struct REPARSE_POINT));
+		return rp ? rp->ReparseTag : 0;
+	}
+
+	if (le64_to_cpu(attr->nres.data_size) < sizeof(tag))
+		return 0;
+
+	run_init(&run);
+	if (attr_load_runs_vcn(ni, ATTR_REPARSE, NULL, 0, &run, 0) ||
+	    ntfs_read_run_nb(ni->mi.sbi, &run, 0, &tag, sizeof(tag), NULL))
+		tag = 0;
+	run_close(&run);
+	return tag;
+}
+
 /*
  * ni_update_parent
  *
@@ -3072,15 +3102,12 @@ static bool ni_update_parent(struct ntfs_inode *ni, struct NTFS_DUP_INFO *dup,
 		attr = ni_find_attr(ni, NULL, NULL, ATTR_REPARSE, NULL, 0, NULL,
 				    NULL);
 
-		if (attr) {
-			const struct REPARSE_POINT *rp;
-
-			rp = resident_data_ex(attr,
-					      sizeof(struct REPARSE_POINT));
-			/* If ATTR_REPARSE exists 'rp' can't be NULL. */
-			if (rp)
-				dup->extend_data = rp->ReparseTag;
-		}
+		/*
+		 * Reading only resident data here used to leave extend_data 0
+		 * for a long symlink, and readdir then reported it as DT_REG.
+		 */
+		if (attr)
+			dup->extend_data = ni_reparse_tag(ni, attr);
 	} else if (ni->ni_flags & NI_FLAG_EA) {
 		attr = ni_find_attr(ni, attr, &le, ATTR_EA_INFO, NULL, 0, NULL,
 				    NULL);

base-commit: 3399c2334823973959d41809a8a1b1d467f75ff9
-- 
2.54.0 (Apple Git-157)

