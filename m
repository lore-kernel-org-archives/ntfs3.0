Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024316;
	b=zVg9PRm7DZ7subkw/8pHTD3Udd7Fh9GexEAyijSh45v5Jt5JOgAMLYeXrvXtdgSmnaYj
	 vyW5rySUAaP4GzFxn0x65GIRR2bB3FyqQ6G06PjIyqi1pWJR6sXsy+7nRQWLmNY0XvLHk
	 8ky1D4bBWOTodBj0v+5hlQXcKR5DKKP8wHpZ/UaFiF9b+uK9nSMVFiCrkmhv/B58Z6duE
	 WcfUkTq2udYq5lxsTPeBZpBJkqZxF5XsHyPXhLWg790r9SVCUYSrwsHWwZyL4GBJ897Pw
	 woDLBWvwlnQtbf681vGpAkp4LkiHr63iH4kAiZU9G/KxZ/+4Pk7+vspdKtSorifCHsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cFIr5mJDB7hmZZ3G06IDuJiXlV+GHSqtJsthKLj2mDg=;
	b=nALdnuIwqYBUDDpGzVweIyWQSwj6GhH7UJJCR+jZeUeg1Ad7Kx+wXfRT/QlDu8ifh1Mv
	 NjiI5PPcgfqoLk+z1AEezFN+sZ37QOEg1cLbevcDFiOphsTc6JQ42RFW0vAbiGuCfIKfA
	 XidrDGDbs8dYna8XU+3Yi93E32y1c+XJ+tMiw7coqh1tMyRNtAgEqbsAS/7ls1lUa//MU
	 07MNMaCAtdCky/GhL00eA5BxXcgbDFwi7FSatrQcgjht2a0+8Rr61BEUsTtgLw+unJmeU
	 ZAu+XXGh3koVl4AnNdDHqtTy1qDnbSH/OMQQq2Rfbc7pYoGwl1KrxBSyQZ/NZWTZx2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngCIjpqU;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E92606A333
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 11:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E92606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngCIjpqU
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5606ff21b94so21004371cf.0
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 03:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024315; x=1798629115; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cFIr5mJDB7hmZZ3G06IDuJiXlV+GHSqtJsthKLj2mDg=;
        b=ngCIjpqUTJCcFsyvgarsy8Ks0fJuj3f5Qpmd10m1ej1fhRQacG8QuRf78eEdkqNtQu
         V+AFcBaecJEAxeD0BsoEy4vZqlLogkRkX6rrL9dQKYeSgETlwk6OPplqWCcRObg/46Zl
         /N5Jyd3EWPCWUKcMwUUdxy0dUcQYghH4gpPIUimmCw0wVoqUiuq+pPrJQj/CVRiJCJlA
         2Drs5UGTSFhYYYJbbNN6q2NjDd3EqQGgzfP2KWJSpivIQSOMz2d4KS3UQXWlwck3cy1v
         8XFI6ZIjCTi+5jCcEU6CsfDn68bWOl4LgHMz0XsNBigQh51jIcP0FKOrJXaXT4Q89I4+
         GElg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024315; x=1798629115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cFIr5mJDB7hmZZ3G06IDuJiXlV+GHSqtJsthKLj2mDg=;
        b=RGGPBS1BjDK+77eYJRgOF7+bpaN8FgEiexwGdV296s/CG9wbXbRfxVt4B8rBa3NWfK
         MGYouAmBD4DEjUli7bTQWqiUgeL6BV/TERzMvV8igyVFZQc8Oi2fgUZbVTbN17lNsnvF
         IrFV4Yw1SsWlob2JN/VKWYzFCNzkOzhOwHJjjzYHfeWefu0QTE0k0KnxEtURLzUDLK6Y
         IEztki/LXrCBP/uVZ+FslJjovbMGiyr+amzrddI9SwwxyAQsi389aI3A6Hy4JQ5BVldL
         zz7nKangIevNOFG4FIyjv0d7rrJktxwk9kV1mrPB+GuIExZFOp7cdnDSCuKhNvz1hgPK
         jLWA==
X-Gm-Message-State: AB4q+uHXM8E2+daI6BWzVUlzPrOirAOhcdokPCG1+QX5uME4UzYyz+PY
	XqmFKfP1CnJIi20zLltfjABzSzJFU/XyP2n41Jouoxc0toPv0Ah4nvi5
X-Gm-Gg: AZFdTZdUTfAf0azQi4A4ZkipGr3CWEYN9c1cJi54haEFFnUMgfLCwjdeRKbNOa0grgK
	iqnXNPuTqWw37voRqNmi88yWAs07Ax6gY1VXBNSoQ2e6IvJn2Q0S+wEBGrkZx9CoAW7xr9w/7O/
	uq61vGL6vasLYxifSaXIViK+7ouNQB3VcwUhJJruGZh8KwwgPKGy/+o+650o2nI5vqF5YqLtTIZ
	hOhCGJ9ZzJoNXPW55YmvKavMXA2E8+uat3MBivKEAwaZOTbZbd8qvDPmwFuITB8JDwyKx/DQMPd
	aNWiFJu48pCJncVohcJb8aLZF6F64556BhQ5dP1yLImDiuwU3vNKAzDbhu4o/s118BL1JONFWsJ
	Pqifb3qr6pEpLvvkT28KEqdffsMnNcUAr0lkWS/rUCdaENFIKCbT8n4vjAgUHNjTTzAroKyKije
	mKS2Vw+6eKXb8NtAI4aG3JxaB8x5LuuIK33peRXTuOIfLoFJ+6h6B/aUwUdsorY6/SBCTeawKEq
	FqRAOziIpqCN8mz4yms3JmynSojFQyBKrb5Q0aJhfpYZu3ZQusRlhbnn41xPLmusbSTFKmWG7B2
	RcQd5sFmAUvZpQ2JKHngMN40Vf+6DOGZsIGZsN/hirqYmtSQe0K87HCECKO0x11OVPT6lwIAdYi
	R3Yr1wINooX6IYvofpmAkUSwPfg6MT1atPpiQcSdX0Lh9n3tv7xlx
X-Received: by 2002:ac8:598c:0:b0:55c:6662:8f2e with SMTP id d75a77b69052e-5608f478c32mr86227441cf.30.1798024315165;
        Wed, 23 Dec 2026 03:11:55 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm113461121cf.24.2026.12.23.03.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:11:54 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>
Subject: [PATCH 3/5] fs/ntfs3: wait for ni_lock when fsync() writes an inode
Date: Wed, 23 Dec 2026 06:11:41 -0500
Message-ID: <20261223111144.998658-4-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223111144.998658-1-rich.varone271@gmail.com>
References: <20261223111144.998658-1-rich.varone271@gmail.com>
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

ni_write_inode() only tries to take ni_lock. When another task holds it,
the inode is marked dirty again and 0 is returned, so fsync() reports
success although the MFT record was not written. After a power cut the
new size, the new cluster map or the contents of a small file are missing.
This happens for ordinary files.

Wait for the lock when the inode is written for data integrity: in fsync(),
sync, the last iput() at unmount and the metadata commit for NFS. None of
these holds a ni_lock. Two callers keep the trylock, because they can
already hold one: ntfs_rename(), through ntfs_sync_inode(), holds the one
of the same directory, and ntfs_set_state() can be called with the one of
another inode.

fdatasync() has the same problem, because it calls write_inode_now()
without sync. The size and the cluster map are needed to read the data
back, so always pass sync there. ntfs_file_fsync() waits for the block
device afterwards anyway.

Check for a bad inode after the lock is taken, because the inode can
become bad while the task waits.

Claude, an AI assistant, found the problem while it tested another change,
and wrote the fix, the tests and this message.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Fixes: dcd9d6a47199 ("fs/ntfs3: fsync files by syncing parent inodes")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
 fs/ntfs3/file.c    |  3 ++-
 fs/ntfs3/frecord.c | 19 +++++++++++++------
 fs/ntfs3/fsntfs.c  |  2 +-
 fs/ntfs3/inode.c   |  3 ++-
 fs/ntfs3/ntfs_fs.h |  6 ++++--
 fs/ntfs3/super.c   |  1 -
 6 files changed, 22 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index f72e8483a833..995c55e44cc3 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1533,7 +1533,8 @@ int ntfs_file_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 	if (ret)
 		return ret;
 
-	ret = write_inode_now(inode, !datasync);
+	/* fdatasync() needs the size and the cluster map on disk as well. */
+	ret = write_inode_now(inode, 1);
 
 	if (!ret) {
 		ret = ni_write_parents(ntfs_i(inode), !datasync);
diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 16ac847de48d..f1c4864dd826 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -3168,8 +3168,11 @@ static bool ni_update_parent(struct ntfs_inode *ni, struct NTFS_DUP_INFO *dup,
 
 /*
  * ni_write_inode - Write MFT base record and all subrecords to disk.
+ *
+ * With @wait the caller must not hold any ni_lock. Without it the inode stays
+ * dirty when somebody else holds the lock, and nothing is written.
  */
-int ni_write_inode(struct inode *inode, int sync, const char *hint)
+int ni_write_inode(struct inode *inode, int sync, bool wait, const char *hint)
 {
 	int err = 0, err2;
 	struct ntfs_inode *ni = ntfs_i(inode);
@@ -3186,19 +3189,23 @@ int ni_write_inode(struct inode *inode, int sync, const char *hint)
 	if (!is_ni_base(ni))
 		return 0;
 
-	/* Avoid any operation if inode is bad. */
-	if (unlikely(is_bad_ni(ni)))
-		return -EINVAL;
-
 	if (unlikely(ntfs3_forced_shutdown(sb)))
 		return -EIO;
 
-	if (!ni_trylock(ni)) {
+	if (wait) {
+		ni_lock(ni);
+	} else if (!ni_trylock(ni)) {
 		/* 'ni' is under modification, skip for now. */
 		mark_inode_dirty_sync(inode);
 		return 0;
 	}
 
+	/* Avoid any operation if inode is bad, maybe since we waited. */
+	if (unlikely(is_bad_ni(ni))) {
+		ni_unlock(ni);
+		return -EINVAL;
+	}
+
 	if (!ni->mi.mrec)
 		goto out;
 
diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index b55311ccd229..9cfa0025eaa2 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -1017,7 +1017,7 @@ int ntfs_set_state(struct ntfs_sb_info *sbi, enum NTFS_DIRTY_FLAGS dirty)
 	/* verify(!ntfs_update_mftmirr()); */
 
 	/* write mft record on disk. */
-	err = _ni_write_inode(&ni->vfs_inode, 1);
+	err = _ni_try_write_inode(&ni->vfs_inode, 1);
 
 	return err;
 }
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index ba9fc0d9f0e0..57ae88ee25b4 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1271,7 +1271,8 @@ int ntfs3_write_inode(struct inode *inode, struct writeback_control *wbc)
 
 int ntfs_sync_inode(struct inode *inode)
 {
-	return _ni_write_inode(inode, 1);
+	/* ntfs_rename() holds the lock. */
+	return _ni_try_write_inode(inode, 1);
 }
 
 /*
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 16e7eab3e16d..3bb9e06db0c7 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -618,8 +618,10 @@ struct ATTR_FILE_NAME *ni_fname_type(struct ntfs_inode *ni, u8 name_type,
 int ni_new_attr_flags(struct ntfs_inode *ni, enum FILE_ATTRIBUTE new_fa);
 enum REPARSE_SIGN ni_parse_reparse(struct ntfs_inode *ni, struct ATTRIB *attr,
 				   struct REPARSE_DATA_BUFFER *buffer);
-int ni_write_inode(struct inode *inode, int sync, const char *hint);
-#define _ni_write_inode(i, w) ni_write_inode(i, w, __func__)
+int ni_write_inode(struct inode *inode, int sync, bool wait, const char *hint);
+#define _ni_write_inode(i, w) ni_write_inode(i, w, w, __func__)
+/* For callers that may hold the ni_lock of this or of another inode. */
+#define _ni_try_write_inode(i, w) ni_write_inode(i, w, false, __func__)
 int ni_read_folio_cmpr(struct ntfs_inode *ni, struct folio *folio);
 int ni_decompress_file(struct ntfs_inode *ni);
 int ni_read_frame(struct ntfs_inode *ni, u64 frame_vbo, struct page **pages,
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 3a638d2503a7..171f6633d5c6 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -931,7 +931,6 @@ static struct dentry *ntfs_fh_to_parent(struct super_block *sb, struct fid *fid,
 				    ntfs_export_get_inode);
 }
 
-/* TODO: == ntfs_sync_inode */
 static int ntfs_nfs_commit_metadata(struct inode *inode)
 {
 	return _ni_write_inode(inode, 1);
-- 
2.56.1

