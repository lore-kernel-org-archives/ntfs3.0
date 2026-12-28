Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.189.189.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433611;
	b=FBGy4gHh6ROoz/lTBDgLUTbveHqX7pT14TZpemqmPI+MsFKlCDRe3QXsHubAmTF4qSmN
	 E+F9qLM2VRUjAS5AYn00/XZkHHTjzYglWsNgFkptvukuShF1UZ5IJVtpzMHM9HsYHMQCL
	 PgjMi1R24N6D279x1RkYY9WQE5K2yQa5ElJriTE36Xt6m0MH9+s0lnmKNdODrUFMv6h3B
	 HQJzO0AbQp3KsyAsRVukOhpTt8B5DUx7B/k41CN6y613BDD/xZuAf8UdfBFW5eA6wLHOi
	 XfKehMdlf2Vn7cdgoqTmdqRH+Wh3+q5xx9RLODds6wKnyKm/VuckwoLV8ZuPI+bZyEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433611;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0XJWGx4uGuIFQki098PwIhZLZRXP3jHUzQ2UPv6EON4=;
	b=5ZMEBbqk6BDl3QzIMA9Z1IAMfkd/I6nVWzZGEgeHDs/UoK4Z9VqB+UtCcj99zcY9pDNH
	 vqsbvv6ZPh2KZSBkW9b+HB9oOvDGGZDQvvEFGRUgEVeWFMSLxB8HiRCxYppeyuQ20oxT5
	 HTKqLQJeICaG+vXKAzhyXv3B0aM7m0bO1AY+xb0i2b4vhzoKj7WQb7pLGeJwIH2XKSRRy
	 0X4zkwpRJtugtiSghy2H2dVsXalEY15dwcXJO9yKzf3I7twnc92bePaijXVLvbDOEWKvd
	 g7cSN/SniFkmVuCJbUQtE44HkoPnRAKX02MpXcZgI5I9QllxlV+h1hmF2du+XyIYJPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ten.jp;
	spf=pass smtp.mailfrom=ten.jp;
	dkim=pass header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=Cj6tRJ2w;
	arc=none smtp.remote-ip=103.189.189.57
Received: from b.same.jp (b.same.jp [103.189.189.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C73606A682
	for <ntfs3@lists.linux.dev>; Mon, 28 Dec 2026 04:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C73606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ten.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ten.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=Cj6tRJ2w
Received: from b.same.jp (localhost [127.0.0.1])
	by b.same.jp (HAKO) with ESMTP id A4F47164CED;
	Mon, 28 Dec 2026 13:53:29 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ten.jp; h=cc:cc
	:content-transfer-encoding:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=hina;
	 bh=0XJWGx4uGuIFQki098PwIhZLZRXP3jHUzQ2UPv6EON4=; b=Cj6tRJ2w7m89
	LstPICt+fmrFo/SUpSLkscIig1rJbgbMsebh8E4ALVwG7cek1DeKZhDT3bY6/dlB
	lJeI7P0Q0VItvYhcfuxpJyvthgaElZhlxLB1wWLaPYDUcz7VTCKI5daff8WJah4h
	IpYQzDp4DJT69U1mZekbNQzQt8XjGAR+OZp728MQRHTvx4YbyAv+JaU+tfzXYDe6
	jSSP+0WOja8RX9y5R/7+4+do0BqZkuozIb9t4cia3zwrfZOsXpHOpU3EfwVYwNLi
	QZ/MXsckgbaENHnjxuLoxvVaexIqwOeg+YsVdsSvQBOiPMWb2/c66+mv2ozrDy3e
	l+wOOFWgMw==
From: Haru Yang <haru@ten.jp>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] fs/ntfs3: store the valid size whenever the inode is written
Date: Mon, 28 Dec 2026 13:53:02 +0900
Message-ID: <20261228045304.36608-2-haru@ten.jp>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228045304.36608-1-haru@ten.jp>
References: <20261228045304.36608-1-haru@ten.jp>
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

A file that is written while something else calls sync can read back as
zeros after the next mount. The data is on the disk, but valid_size in
the record is not.

valid_size is only set in ni_update_parent(), and ni_write_inode() calls
that only if the times or flags differ from the record. If writeback
runs between file_modified() and ntfs_iomap_end(), it stores the new
times with the old valid size. ntfs_iomap_end() then raises i_valid and
marks the inode dirty, but the next ni_write_inode() sees no change of
the times and leaves valid_size alone. fsync() returns 0 and umount does
not store it either.

With files of 1 MiB, each written with one write() while another task
calls sync in a loop, 13 of 240 were all zeros after a remount. With an
fsync() after each write it was 116 of 160. With this patch it is none.

Set valid_size in ni_write_inode() whenever it differs.

ntfs_compress_write() has the same window, and it does not mark the inode
dirty after it raises i_valid. Do that as well.

Found with Claude.

Cc: stable@vger.kernel.org
Signed-off-by: Haru Yang <haru@ten.jp>
---
 fs/ntfs3/file.c    |  2 ++
 fs/ntfs3/frecord.c | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index f72e848..5fca8da 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1204,6 +1204,8 @@ static ssize_t ntfs_compress_write(struct kiocb *iocb, struct iov_iter *from)
 		ni->i_valid = iocb->ki_pos;
 	if (iocb->ki_pos > i_size)
 		i_size_write(inode, iocb->ki_pos);
+	/* Writeback may have stored the inode since file_modified(). */
+	mark_inode_dirty(inode);
 
 	return written;
 }
diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 16ac847..5918990 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -3166,6 +3166,36 @@ static bool ni_update_parent(struct ntfs_inode *ni, struct NTFS_DUP_INFO *dup,
 	return re_dirty;
 }
 
+/*
+ * ni_store_valid - Put the valid size of $DATA into its record.
+ *
+ * ni_update_parent() does it as well, but only where the times or the flags
+ * have changed since the record was last written.  Write-back that comes
+ * between file_modified() and the data stores the times; the valid size that
+ * rises after it is the only change then, and all that was written read as
+ * zeros after the next mount.
+ */
+static void ni_store_valid(struct ntfs_inode *ni)
+{
+	struct ATTRIB *attr;
+	struct mft_inode *mi;
+	__le64 valid;
+
+	if (!S_ISREG(ni->vfs_inode.i_mode) || is_resident(ni))
+		return;
+
+	attr = ni_find_attr(ni, NULL, NULL, ATTR_DATA, NULL, 0, NULL, &mi);
+	if (!attr || !attr->non_res)
+		return;
+
+	valid = cpu_to_le64(min_t(u64, ni->i_valid,
+				  le64_to_cpu(attr->nres.data_size)));
+	if (attr->nres.valid_size != valid) {
+		attr->nres.valid_size = valid;
+		mi->dirty = true;
+	}
+}
+
 /*
  * ni_write_inode - Write MFT base record and all subrecords to disk.
  */
@@ -3246,6 +3276,9 @@ int ni_write_inode(struct inode *inode, int sync, const char *hint)
 		if (modified)
 			ni->mi.dirty = true;
 
+		if (!ntfs_is_meta_file(sbi, inode->i_ino))
+			ni_store_valid(ni);
+
 		if (!ntfs_is_meta_file(sbi, inode->i_ino) &&
 		    (modified || (ni->ni_flags & NI_FLAG_UPDATE_PARENT))
 		    /* Avoid __wait_on_freeing_inode(inode). */
-- 
2.47.3

