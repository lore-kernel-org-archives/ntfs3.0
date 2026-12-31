Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677736;
	b=arD1pyslXwgDYR9spNPOe3RbjonG5QW3e31QkKoe8xszVm2S5s3d0Qsf93LPFBoAR7OY
	 M6IcCpWlcFOaxAe7kzDHGR0JhMVo+OYrngKHMR+V/XvYF21HOu8U3nv2tARBjCKf3Vo6K
	 t1XHFlqas5U0ajulfVeHx8Mp9dUTVlQKkvwhX++9fHo/l6UAB7yS7oFCgBE7DSJh1/zag
	 C/09fGjPOnGDiunXe/8PxuJZ4JCPDic1jJBW1xQNck7WdVeKqVt/ffy5HMncfBTFl+tOH
	 FPsdvTvXOReojq6BpQy/QyomsJFtK7p4z7/Z7pvaJiKT21CcPZ0apzFOpSIaoo4/4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kg4mmvuD7NU9MTU3hhgYzWLcCETYtKRVZ5g9xvpvRhE=;
	b=D13rfZVet4RN7BpIACd0+KeDx2RW7/rapFj+IN7GPDOciOy9G4wkUAj9a1eHPJJsH0z0
	 o/CLr7QMhZtdsoK2XZTPr2ErBQbIAt+gs++4DpI4Mdvy1dSQgBWQeHENpFJOn+hN7h8BZ
	 qYqSXOTDQiZBHKi3ZcXk2r6wztFouwydn+QxqMorPiy5heZEwDEnYtXzn5MlVzbITZelx
	 F8J+nsOoqIJD/Lj2t0d/VhX7RgslYWP4h05OVettT+c78ItQ3RsNZcRhk27iTmA40WJp1
	 Veg5WwuU0wVVraX7FkiW9mL5OpwTtoY3ws8B/d4MmBhJQUwlPe+Urc0UxPkhj/Aoq3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuMqO+it;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B7D606A683
	for <ntfs3@lists.linux.dev>; Thu, 31 Dec 2026 00:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B7D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuMqO+it
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9249ee83464so58657006d6.1
        for <ntfs3@lists.linux.dev>; Wed, 30 Dec 2026 16:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677735; x=1799282535; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kg4mmvuD7NU9MTU3hhgYzWLcCETYtKRVZ5g9xvpvRhE=;
        b=fuMqO+itJ3i+ScHmCz89pg6df3kJu09BDJFeaXRiOeBl25mZQhxxCD58Fdnwhl71ik
         fhG4/PJlz8Np/1vfpRhC4oqXRPv+ibDuRMlHy5MrFiCORVGVZpFGincvHny5TmGZACZF
         CyLADEg4zcWqvGACP3pG1ebhfyU6KkstBSuUg16OBp1U9DNhz5iKZm6tcSejpv5syUUV
         tD8M4djFNLuC+n+PrODXPfRET1FU37THOO3Qj+unHi7PjZ+NnnokB/dXvazriLzZY3oX
         NDS7sHuT3EkJdyGcmNyNpJz3ZvEoJBMyWtfgVWElD9X6dCSoz3ttUEAhH3SyEaxI4kzE
         Jg7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677735; x=1799282535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kg4mmvuD7NU9MTU3hhgYzWLcCETYtKRVZ5g9xvpvRhE=;
        b=N3IRxRL2W7DOnRsYi3vWeFXuIJIYvG/CDM4ylGlDYm8847WAMh1Gm387ffufo/D7nP
         toMKBLDo4CWhJCZw9niwrN7wbWzvs5H/AxDzNO/nLuVY1CqNTaiSxGpMWs2+0EblOuJd
         yzHTJrKlXODZmB8aIQvQmYkUGa5de4UH+alQ26H5pzs8YOnR3SoRHIWKYgH7YpoUZiNT
         CMvOpyJuIw+E6ieU1z3Sumvg0pkjtvUkcVtihMEzMb3Id3qRL3zY+gEoWwtn1ljK/iA8
         Oz7xO+nrX/bXcAwMx1Ku5oMljKZheFfC1WscnETZMZDQ8bKEz7CrS+zyOyjWS87x9Kew
         mNnw==
X-Gm-Message-State: AB4q+uH+3g7PToSQPFCdRZ3d7x20gxtryeduU3k1h0of18f4fnjWaaNs
	9+7+f0O0kB+mT8Sk+52SCyJ524i8LZX6pHRUIDn6A7X6Xb4GKQdRr4Ls
X-Gm-Gg: AZFdTZeXb6SZi6Ra6INW9egUoFVlPn2OYgtLxhwh+E9dMhs6UIP7Us9A+5iRcY4hRk9
	cZtnkGN1Mu2iZoQj5KM4cxw3B92h2fzpA26svzr+Qr/WFAIQGafFUx3fdt6c4uSkJXgOM2BXVis
	rBUfahH+TuVtkaXJzsYlnPftiZfZJH9Q5eKxN/rVo9Ndx2dfvSgvhIca/avw5hQWQNNti7U+7k8
	uT/iMtyVIcPt8ETmj1aXBv3nqddbtCxbDVZTHJQQC89WLKYwdYxivT/bqcs9eQxrzr6X1KwpWOU
	CYtID/mch1ReMlVbUJ0kbKp6YJKUGOhFn0DPyjtp67B1YnwxD5o1WY2EKA/+Jzqj0ZOn0Ox4Q0L
	rJNpBtXOpPj+1S+01CusIc2FqeKjT8sq2TrdUARM/Gv+Ui4vpO1pIhOmBFaMgtJJeaPX1CjI+DY
	ShzaBUYlM7Vjd3xIEqic2ol+T7LAfl4MTaD1TMTrwDvg16Gh+O4p7r92RXTltFE2iuCQgfFE82p
	MN8SIucM6RjFQbA6JMqn6yQ23LJGtSoP+MBGdSNwUQdheIVw9l+cgInLnHXEHQg75H4Md+ZJCq8
	tlU6nJ05rd3rOVh/iUCa104WxxQEq5OsYhyfcvevPOy+0mZPdq0R6B3HD7HgMnZjepo1WCFwEvb
	UDHWnLBTFvDD9V5FtqJOP8oVlTmS90AMqsTSWwqyXzSwP4x1/15LIuWWIVh4w5lq+frBnBcWmVE
	dgvjN/wnZr2A==
X-Received: by 2002:a05:6214:19cf:b0:924:4b32:c4d9 with SMTP id 6a1803df08f44-9249fd4606bmr538505436d6.52.1798677734628;
        Wed, 30 Dec 2026 16:42:14 -0800 (PST)
Received: from battlestation (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm250241706d6.23.2026.12.30.16.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:42:14 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Haru Yang <haru@ten.jp>
Subject: [PATCH v2 3/4] fs/ntfs3: wait for ni_lock when fsync() writes an inode
Date: Wed, 30 Dec 2026 19:42:08 -0500
Message-ID: <20261231004209.2537616-4-rich.varone271@gmail.com>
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

ni_write_inode() only tries to take ni_lock. When another task holds it,
the inode is marked dirty again and 0 is returned, so fsync() reports
success although the MFT record was not written. After a power cut the
new size, the new cluster map or the contents of a small file can be
missing. This happens for ordinary files.

Wait for the lock when the inode is written for data integrity: in fsync(),
sync, the last iput() at unmount and the metadata commit for NFS. None of
these holds a ni_lock.

Background writeback does not wait. It skips an inode whose lock is taken,
and the inode stays dirty. Two other callers do not wait either, because
they can already hold a ni_lock:

- ntfs_set_state() can be called with the lock of another inode held.

- ntfs_rename() always holds the lock of the directory it passes to
  ntfs_sync_inode(), so with dirsync that call still writes nothing, as
  before.

fdatasync() has the same problem, because it calls write_inode_now()
without sync. The size and the cluster map are needed to read the data
back, so always pass sync there. ntfs_file_fsync() waits for the block
device afterwards anyway.

Check for a bad inode after the lock is taken, because the inode can
become bad while the task waits. Remove the TODO in super.c: the function
there waits now and ntfs_sync_inode() does not.

Tested on ntfs3 master in a virtual machine with KASAN and lockdep. While
another process wrote to a stream of the same file and synced it, 197 of
273429 fsync() and fdatasync() calls on the file returned before its data
was on the disk. With this series it was 0 of 253528.

fsync() gets slower when others use the file at the same time: a busy lock
made it skip the write before, now it waits and writes. Beside a process
that renames the file, about 35 % fewer fsync() calls were done in the
same time. This was measured with debug kernels and is not a proper speed
test.

As fsync() now writes the MFT record more often, a crash while a file is
being written might leave old data from the disk in that file more often
(not measured). Haru Yang reported such old data after a power cut on
7.3.11 (link below), so it also happens without this patch, which does not
address it.

Claude, an AI assistant, found the problem while it tested another change,
and wrote the fix, the tests and this message.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Fixes: dcd9d6a47199 ("fs/ntfs3: fsync files by syncing parent inodes")
Link: https://lore.kernel.org/r/20261228045304.36608-1-haru@ten.jp
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Changes in v2:
- Was patch 3 of version 1 as well. No change in the code.
- The message says what fsync() costs now, what a crash might show, that
  background writeback does not wait either, and that rename() with dirsync
  writes as little as before.

 fs/ntfs3/file.c    |  3 ++-
 fs/ntfs3/frecord.c | 19 +++++++++++++------
 fs/ntfs3/fsntfs.c  |  2 +-
 fs/ntfs3/inode.c   |  3 ++-
 fs/ntfs3/ntfs_fs.h |  6 ++++--
 fs/ntfs3/super.c   |  1 -
 6 files changed, 22 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 2e37acc6fd6c..2f04229e64a7 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1566,7 +1566,8 @@ int ntfs_file_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 	if (ret)
 		return ret;
 
-	ret = write_inode_now(inode, !datasync);
+	/* fdatasync() needs the size and the cluster map on disk as well. */
+	ret = write_inode_now(inode, 1);
 
 	if (!ret) {
 		ret = ni_write_parents(ntfs_i(inode), !datasync);
diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index e0a1aa6b6d20..2df2240025c2 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -3142,8 +3142,11 @@ static bool ni_update_parent(struct ntfs_inode *ni, struct NTFS_DUP_INFO *dup,
 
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
@@ -3160,19 +3163,23 @@ int ni_write_inode(struct inode *inode, int sync, const char *hint)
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
index 4eca751f6b36..eb365cc8c3a8 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -1071,7 +1071,7 @@ out:
 	/* verify(!ntfs_update_mftmirr()); */
 
 	/* write mft record on disk. */
-	err = _ni_write_inode(&ni->vfs_inode, 1);
+	err = _ni_try_write_inode(&ni->vfs_inode, 1);
 
 	return err;
 }
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 11ac94960aff..d62b5b211751 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1287,7 +1287,8 @@ int ntfs3_write_inode(struct inode *inode, struct writeback_control *wbc)
 
 int ntfs_sync_inode(struct inode *inode)
 {
-	return _ni_write_inode(inode, 1);
+	/* ntfs_rename() holds the lock. */
+	return _ni_try_write_inode(inode, 1);
 }
 
 /*
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index be069febe820..ad1f245b4765 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -629,8 +629,10 @@ struct ATTR_FILE_NAME *ni_fname_type(struct ntfs_inode *ni, u8 name_type,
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
index 506409d12742..7c3353232133 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -956,7 +956,6 @@ static struct dentry *ntfs_fh_to_parent(struct super_block *sb, struct fid *fid,
 				    ntfs_export_get_inode);
 }
 
-/* TODO: == ntfs_sync_inode */
 static int ntfs_nfs_commit_metadata(struct inode *inode)
 {
 	return _ni_write_inode(inode, 1);
-- 
2.56.1

