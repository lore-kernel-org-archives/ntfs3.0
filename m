Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436433;
	b=WXEnknXQlhHuJKdKdGr1HAz+G/UIzDwG6fQr4s6IqVP7kL4g/pUhdIOLo0ICL8vE/noW
	 J/NvxSPaurCbF9rpLxI0jWFl9ZgvaskvVsWwE3IvQv8J/IE6fA0vbxkVMl03oUTWx/+Mj
	 OF/L6Vm+VeuR3p/1KaCBLg6IOuu5bfCfysZEsgsNudhF9WDanIpBAoHNWhP17U65v+W3F
	 KRnRYovxySMuKBFNhq4L5Xmh0LE9FNBO+Pa2jL2y1/XIPBvgh2tGfS4z2cR/RWsYt1Q6S
	 kw8yBlKG6hsepahrzl8HiXucMoospdsMZIbKcEMqHenvtWBgaWh38ML0hQh5DWspPJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UR4Vi2RX6OZi9lZJmBbdtQIw3FQC/CpbeJVN2bXL0AU=;
	b=ihF4J4/DIGCQkdtNJqx94yBD1KKnFgorYSb86QIksUZuIC9/C9OwVlIk1r8H/5Cn+uOD
	 4PHwT8Zoxzfbz+S5CifO9LB3RpzoWse4n8ITvti+//wFH5nVgN3hkb+uKjB6viyf9vupF
	 0Rp+j4jZvXPRXxzHBLbLL7CldR+9w5+v2O0kOyFH0reEjydB9kQUKC6KWSOT97U5oCR3i
	 VvgoFSSaJsUGUM0gj8ZL13f7Z9FOk2igcn9YQMb3QJMykQXvJk5Ti31OenqzIBcw8Cv+v
	 hpzs1/QsOefql1WI7iC4+/BibjkvLhmplnELeuTRmm2AduvJ0RnmLCM0BL9SEmA059g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6CTs3rj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3A0606A31D
	for <ntfs3@lists.linux.dev>; Wed, 16 Dec 2026 15:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6CTs3rj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B1091F00936;
	Wed, 16 Dec 2026 15:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436433;
	bh=UR4Vi2RX6OZi9lZJmBbdtQIw3FQC/CpbeJVN2bXL0AU=;
	h=From:To:Cc:Subject:Date;
	b=Z6CTs3rjbH5DL+AuLK2mpKYlN+XsReQiWdozf7YKFCVTwGXOgODR4DRRheE9ROA4k
	 UrSZiVReNGxRSi7V7Bm+Sf0R3BsjzsTLWucPRzVKhHgZUlGC0N7fWjJVjyXevZXSog
	 iPbadUSz0Rl/1QFpHRMFbObeCA6X4hQERiuU9sDInpfYL76M+STLzyZxncsrZlBsbb
	 d2JxJrrsk2mGAVJqBQ8plbRo0hJa1j1q5XKafofocymdOn52qrWHn39iNQFBY+zn0k
	 qFCPol+oDyIIg7TYC0+nWAb6Hir4nNbnUZrWYXgkP0zBPeCmw++hEljo0MonS88HFq
	 fIDaMrCgkEv0w==
From: Sasha Levin <sashal@kernel.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev
Subject: [PATCH] fs/ntfs3: do not retake the MFT bitmap lock while extending $MFT
Date: Wed, 16 Dec 2026 10:53:51 -0500
Message-ID: <20261216155352.896326-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Creating files on an ntfs3 volume can hang forever once $MFT has to grow
and the runs of $MFT::$BITMAP no longer fit in the MFT record that holds
them. Any user who can create files on the mounted volume can hit it.
On a volume formatted with 512 byte clusters it took about a million
files, with some file data written in between so that each growth of
the MFT bitmap lands in a new fragment.

ntfs_look_free_mft() takes the MFT bitmap rw_lock for write and calls
ntfs_extend_mft(), which resizes $MFT::$DATA and then $MFT::$BITMAP.
When the bitmap needs a new attribute segment, ni_ins_attr_ext()
allocates the extension record with ntfs_look_free_mft() and passes
is_mft_data. That is false for $BITMAP, so the nested call takes the
same rw_lock again. The task deadlocks on itself and every later file
creation on the volume blocks behind it:

  WARNING: possible recursive locking detected
  7.4.0-rc7+ #1 Not tainted
  --------------------------------------------
  mkfiles/3716 is trying to acquire lock:
  ffff888110f64138 (&wnd->rw_lock/1){+.+.}-{4:4}, at: ntfs_look_free_mft+0x331/0xd00 [ntfs3]

  but task is already holding lock:
  ffff888110f64138 (&wnd->rw_lock/1){+.+.}-{4:4}, at: ntfs_look_free_mft+0x331/0xd00 [ntfs3]
  [...]
  Call Trace:
   down_write_nested+0x8f/0x1e0
   ntfs_look_free_mft+0x331/0xd00 [ntfs3]
   ni_ins_attr_ext.isra.0+0x1e5/0x9b0 [ntfs3]
   ni_insert_attr.isra.0+0x25c/0x8b0 [ntfs3]
   ni_insert_nonresident+0x260/0x750 [ntfs3]
   attr_set_size_ex+0x1c44/0x2b80 [ntfs3]
   ntfs_extend_mft+0x268/0x400 [ntfs3]
   ntfs_look_free_mft+0x471/0xd00 [ntfs3]
   ntfs_create_inode+0x475/0x4e70 [ntfs3]
   ntfs_create+0x1d/0x30 [ntfs3]
   lookup_open+0xa7b/0x1b20
   path_openat+0xd26/0x22f0
   do_file_open+0x204/0x480
   do_sys_openat2+0x123/0x170
   __x64_sys_openat+0x109/0x210

Knowing that the inode is $MFT is not enough to skip the lock:
ni_ins_attr_ext() also adds attributes to $MFT from link(), setxattr
and named stream creation on "$MFT", and those callers do not hold it.

Record the task that holds the lock in ntfs_look_free_mft(). In
ni_ins_attr_ext(), skip the lock for an attribute of $MFT only when the
current task is that owner, and free the record on the error path the
same way. The unnamed $DATA attribute of $MFT keeps its current
behaviour and never takes the lock there. Inside ntfs_extend_mft(),
the record for $BITMAP, and for any other $MFT attribute moved into a
new record, then normally comes from the zone kept for the MFT itself.

If the MFT zone is empty and no MFT record is free when the nested call
runs, it recurses into ntfs_extend_mft() and blocks on the $MFT
run_lock instead, as the unnamed $DATA case already can. This patch
does not fix that case.

Found with slockdep.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on the ntfs3 tree. On 7.4 and the stable trees the last hunk of
fsntfs.c has different context lines; the change itself is the same.

 fs/ntfs3/frecord.c | 8 +++++---
 fs/ntfs3/fsntfs.c  | 8 ++++++--
 fs/ntfs3/ntfs_fs.h | 2 ++
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 5e744b994e746..43dfc8698e865 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -932,12 +932,14 @@ static int ni_ins_attr_ext(struct ntfs_inode *ni, struct ATTR_LIST_ENTRY *le,
 	u64 vbo;
 	struct rb_node *node;
 	int err;
-	bool is_mft, is_mft_data;
+	bool is_mft, is_mft_data, mft_locked;
 	struct ntfs_sb_info *sbi = ni->mi.sbi;
 
 	ni = ni->base;
 	is_mft = ni->mi.rno == MFT_REC_MFT;
 	is_mft_data = is_mft && type == ATTR_DATA && !name_len;
+	mft_locked = is_mft_data ||
+		     (is_mft && READ_ONCE(sbi->mft.bitmap_owner) == current);
 
 	if (asize > sbi->max_bytes_per_attr) {
 		err = -EINVAL;
@@ -1020,7 +1022,7 @@ static int ni_ins_attr_ext(struct ntfs_inode *ni, struct ATTR_LIST_ENTRY *le,
 
 insert_ext:
 	/* We have to allocate a new child subrecord. */
-	err = ntfs_look_free_mft(sbi, &rno, is_mft_data, ni, &mi);
+	err = ntfs_look_free_mft(sbi, &rno, mft_locked, ni, &mi);
 	if (err)
 		goto out;
 
@@ -1053,7 +1055,7 @@ static int ni_ins_attr_ext(struct ntfs_inode *ni, struct ATTR_LIST_ENTRY *le,
 
 out1:
 	mi_put(mi);
-	ntfs_mark_rec_free(sbi, rno, is_mft);
+	ntfs_mark_rec_free(sbi, rno, mft_locked);
 
 out:
 	return err;
diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index 90cb7332d899b..11929cfe5eef7 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -596,8 +596,10 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 	static_assert(sizeof(sbi->mft.reserved_bitmap) * 8 >=
 		      MFT_REC_FREE - MFT_REC_RESERVED);
 
-	if (!mft)
+	if (!mft) {
 		down_write_nested(&wnd->rw_lock, BITMAP_MUTEX_MFT);
+		WRITE_ONCE(sbi->mft.bitmap_owner, current);
+	}
 
 	zlen = wnd_zone_len(wnd);
 
@@ -762,8 +764,10 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 	}
 
 out:
-	if (!mft)
+	if (!mft) {
+		WRITE_ONCE(sbi->mft.bitmap_owner, NULL);
 		up_write(&wnd->rw_lock);
+	}
 
 	return err;
 }
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index f400cf94d05ba..e5903d0575142 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -261,6 +261,8 @@ struct ntfs_sb_info {
 		u64 lbo, lbo2;
 		struct ntfs_inode *ni;
 		struct wnd_bitmap bitmap; // $MFT::Bitmap
+		/* Task that holds bitmap.rw_lock in ntfs_look_free_mft(). */
+		struct task_struct *bitmap_owner;
 		/*
 		 * MFT records [11-24) used to expand MFT itself.
 		 * They always marked as used in $MFT::Bitmap
-- 
2.53.0

