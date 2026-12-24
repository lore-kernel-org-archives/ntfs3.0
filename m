Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078980;
	b=RNiHjKktVbit8pAgdH2rW892JTsBe+MeLzTq+RJ0RuGmNgduvN22B3d48wu3D1kLmlIa
	 Pi/hs6BqeE/LFSXn3/NneeqDyHRPdxuCFoVEiPLy4g19A8dJ6BhfFF8IPJDyafvOUT7/0
	 tr1FWcGHxIQIY/0qV/5+fV430xqW0ghryk3uMGaNIhQImC1yWVvT8+qvQ+w2+bF7GJ1d7
	 q2PgSw9VlxNZ2C/TKJPhBcsneoQ8eeNH9Lyn8mZTsaCnFXnLA9Q6F8RkOQAQi+tOBaPJO
	 Qr/Mz/R80ijrx/i88GKg4FxZ6/fsgnFtszrgmQbT2s1g/o55L/9qXTlGkxSctlsI4oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XjUZXwdeKAvhCrQgHewwRlln2JFIWv/21DEVfjhGusU=;
	b=Q3pfsdTtUEMlpJeM99LGHxL2e72CgHd80nxok521xdVh9LArMvMblNEXxGZ9oW4W2cxr
	 hqYC2Pnjle4vQekb7m0dOXLsW15Hhs8rPX9GyNSoVFlnYAB67UC+kwtPb4MWbsMWjhf34
	 7mydh6bV6aPIUO/Y6lnQreerpYKtJLhJSDKOCwlALRgHUM5XbXDAzkdSTuxEJaIzzx6hA
	 FyscWiqIatrMa8kes4az26L8LbBPNI85WizewPJSo9GSvtqgIgcvd9k4E3ntWBYgE/mwF
	 /REyAS/dbpuIUhMbU0F0SXyW066yva8+VNn2SCbob3sWB3lCruBOUg3jC/JPan4HIwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9W12b24;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E9A606A31F
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 02:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9W12b24
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce4444892a7so982223a12.2
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 18:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078979; x=1798683779; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjUZXwdeKAvhCrQgHewwRlln2JFIWv/21DEVfjhGusU=;
        b=w9W12b24/5RzMyr52VW4N+hd7gE9XDAekyRY5ntAqFMMRnVqf+32dlR5PiaGCheELb
         ZI6ZMK/xvji+Tf3rFN3bYHtWcS6D+e+qlmgKbUSUpeDwmPt4vEdSmVGJwjtttfRXdFuZ
         ZHiFBdJuDgdhwQiJxMXPgM92vOsOZmu6S4lfjUM5EZQFcV+kbdrVip68R9Mmuvf2QCfU
         nVHFTfTQ6PbTm+aaK6eEQ+59jUSShUR4XSvSH3Q6LiwadP63nlEl7EeZ/KulyWf7Z5VR
         /D3MqIVG9WivBJNnaOweYM74AxbujX8VsQK7IZBatqAOQPCz6eJyj+HpDbAmBQbZN8yP
         V9VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078979; x=1798683779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XjUZXwdeKAvhCrQgHewwRlln2JFIWv/21DEVfjhGusU=;
        b=Ta5RRxKkwoDWpJP67qSaF/0PyaIgaJ5BdHqsnKWOJo8lD4/+A12QYw+yn58nkQLPka
         rl+7abZkKlFUA7OvQ/cQLXkmKWJJI+SzLl9B72MliKzGRVMUpFXFUuGel/fXs3i6xYD7
         sxWZ7e9u8U8LFXLgackCZABaHq3aGWf0bd3iqfJ6FaN9mmdE3Ie2VT1ljk93nDFhAL5G
         EwhB8/Ysd9jMwm6U2rXdMEhZfOQHZXu4tJrYu1Le7V5qxTFEYI0yij5htCMHPEX2VHQV
         zaL4mYQuF09wiVDXN55RNT+fc9xNTv0vDyXNfbi7KReDoSOudOMHjId1QoonvFDjbFEX
         fclA==
X-Gm-Message-State: AB4q+uGipfnHl8QNsumMuTMNxRkDwdqGTB8LcEs0n5aj3QWcmivsMPSM
	1cd/WQ2nqij8oVRKaZefhwPRrTwVl4Ui8a5xeVIgpD5zBWtmhZyne/jG
X-Gm-Gg: AZFdTZcpnx/zG9C4zTGWfhNT9ygx7sIEMC6kxY3VgRMeE9EtOgpkEnihoduQ4Nk/ze5
	pjQwKaPeL8mTHKXPG+zWadWDbOHmfF0Yruer1+kuuepcsr5IMUd4k7ajzpg9tVzHEjS3SbUwBDW
	A7ZdnWAFq90uEhNl7BudLqYVWelpRn37M0/1306fdRWp75bP9GctD5lZdk3LSoVaOMYMn6q2B61
	+B8V2sRSlGo6ipFseJPO+UldYIJyyvtNxteDi65MHlEBrl0FkTijfrCc2aYYORBy43xq9+z2oLP
	NLgPsoTwzNeYBWDN5FrC5xWN6+xI7Niuj+IFgZQj+37qqvGBVjtKD6f3C2h53seZWbaisfrnKVf
	voASOHS0EO0zuORTaVosyGVaJBcitGh+CezG3Jy5bXJY6XvgwIG8oW5p+E82kS5rtmeGS6QBH0j
	fn3EcTLm1HrYZe/pFf+bNfr8adRXRn2d3KwS4jKGbI6tdw398SYE6v9r6YeUMdFqU3usm6+741u
	YTsquLTi6pENfbPCncXSimuiN6zyODqyV35Tg5z63R8/A8Jp0dPj/75peQMtmJZ7KpuUHVxH00N
	YRh9+o2X6m7eTL3Ml92Y93E4WnTxpEjnNNkq1Q1mzuAyVa3sfvJ9q3JFU3IyO7BjlE5bNsdrbHv
	nMz+mEBhh
X-Received: by 2002:a17:90b:2645:b0:3bb:9fc6:2ea with SMTP id 98e67ed59e1d1-3bbbb49a685mr6007573a91.46.1798078978662;
        Wed, 23 Dec 2026 18:22:58 -0800 (PST)
Received: from localhost.localdomain ([14.22.11.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm24954315a91.15.2026.12.23.18.22.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:22:58 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	Pavel Zun <pavel.zun@gmail.com>,
	Hungyu Lin <dennylin0707@gmail.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 1/4] fs/ntfs3: make base system files immutable
Date: Thu, 24 Dec 2026 10:22:39 +0800
Message-ID: <fb88116bab052cbb388b5ee53c58067f4d8acece.1798077277.git.zyhengzhang@tencent.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <cover.1798077277.git.zyhengzhang@tencent.com>
References: <cover.1798077277.git.zyhengzhang@tencent.com>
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

From: Ziheng Zhang <zyhengzhang@tencent.com>

By default, ntfs3 hides NTFS metadata files from readdir(), but they
remain accessible by name via ntfs_lookup() -> dir_search_flags()
regardless of the showmeta mount option.  When mounted without
sys_immutable (the default), these base metadata inodes are bound to the
full file inode/file operations without S_IMMUTABLE, and only
ntfs_unlink_inode() and ntfs_rename() reject metadata files.

As a result, userspace can open /$MFT or other base metadata files for
writing, call write()/fallocate()/truncate(), link them, or modify their
extended attributes and permissions (via setxattr(), chmod()/chown() ->
ntfs_save_wsl_perm() / ntfs_acl_chmod() -> ntfs_set_ea()).  Furthermore,
two paths bypass S_IMMUTABLE even when set:

- ntfs_fileattr_set() lets a privileged caller clear S_IMMUTABLE or
  modify flags on base system files via FS_IOC_SETFLAGS (chattr -i) or
  FS_IOC_FSSETXATTR / file_setattr(2).
- ntfs_init_ads_node() creates a new named $DATA attribute (alternate
  data stream) during lookup when LOOKUP_CREATE is set (e.g.
  open("/$MFT:stream", O_CREAT | O_RDONLY)), mutating the base inode via
  ni_insert_resident() before VFS checks IS_IMMUTABLE() on the target.

Modifying base NTFS system files from userspace can corrupt the volume.
Specifically for $MFT, userspace modifications can violate the internal
MFT locking contract on current mainline: write()/fallocate()/truncate()
on /$MFT can reach attr_set_size_ex($MFT, ATTR_DATA) ->
ni_ins_attr_ext(..., is_mft_data=true) -> ntfs_look_free_mft(...,
mft=true), and setxattr()/link() on /$MFT can reach
ni_create_attr_list($MFT) -> ntfs_look_free_mft(..., mft=true), without
holding sbi->mft.bitmap.rw_lock (and for ni_create_attr_list(), without
sbi->mft.ni->file.run_lock either), allowing lockless races with
concurrent file creations.

Always mark non-directory base NTFS system files (ino < MFT_REC_FREE &&
!S_ISDIR(mode)) with S_IMMUTABLE in ntfs_read_mft(), regardless of the
sys_immutable mount option, reject fileattr modifications on them in
ntfs_fileattr_set(), and forbid LOOKUP_CREATE ADS creation on immutable
base inodes in ntfs_init_ads_node().  Directories are skipped so that
the root directory (ino 5) and $Extend (ino 11) remain usable.  The
ino < MFT_REC_FREE boundary is used instead of ntfs_is_meta_file()
because $ObjId/$Quota/$Reparse/$UsnJrnl record numbers are only recorded
in sbi after their inodes are read by ntfs_read_mft(), and this matches
the record number boundary used by fs/ntfs in commit f72df3a4c33b
("ntfs: make system files immutable to prevent corruption").

Update Documentation/filesystems/ntfs3.rst accordingly.

Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Fixes: 33f29fc7c67e ("fs/ntfs3: add fileattr support")
Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
Notes:
- Sasha Levin's pending "[PATCH 1/2] fs/ntfs3: do not create streams on
  system files"
  (https://lore.kernel.org/ntfs3/20261220212349.1731228-1-sashal@kernel.org/,
  part of a 2-patch series with "[PATCH 2/2] fs/ntfs3: keep named
  streams on $MFT out of the $MFT::$DATA path",
  https://lore.kernel.org/ntfs3/20261220212349.1731228-2-sashal@kernel.org/)
  adds an ntfs_is_meta_file() check covering metadata files including
  records outside the first 16 MFT records.  The IS_IMMUTABLE() check
  here also covers immutable regular files (via chattr +i or
  sys_immutable).  Both patches modify the same location in
  ntfs_init_ads_node() and require a small conflict resolution.
- Piyus Kedia's pending fix for attribute list cleanup on stream inode
  eviction
  (https://lore.kernel.org/all/20261207170045.2895105-1-piyus@iiitd.ac.in/)
  is also relevant to failed ADS lookups and applies independently of
  this patch.
- In ntfs_fileattr_set(), this patch applies cleanly in either order
  with Hungyu Lin's "[PATCH v2] fs/ntfs3: accept unchanged read-only
  fileattr flags"
  (https://lore.kernel.org/ntfs3/20261204082133.58562-1-dennylin0707@gmail.com/).
  There is a context conflict with the pending ptime RFC v4 in
  ntfs_fileattr_set().
- Older stable kernels without fileattr and ADS support require an
  adjusted backport of the base system file protection.

 Documentation/filesystems/ntfs3.rst |  4 +++-
 fs/ntfs3/file.c                     |  4 ++++
 fs/ntfs3/inode.c                    | 11 +++++++++++
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/ntfs3.rst b/Documentation/filesystems/ntfs3.rst
index e1d86dcc3316..bf7c1c0d2ad2 100644
--- a/Documentation/filesystems/ntfs3.rst
+++ b/Documentation/filesystems/ntfs3.rst
@@ -67,7 +67,9 @@ this table marked with no it means default is without **no**.
 
    * - sys_immutable
      - Files with the Windows-specific SYSTEM (FILE_ATTRIBUTE_SYSTEM) attribute
-       will be marked as system immutable files.
+       will be marked as system immutable files.  Non-directory base NTFS
+       system files (MFT records 0..15) are always marked immutable regardless
+       of this option.
 
    * - hide_dot_files
      - Updates the Windows-specific HIDDEN (FILE_ATTRIBUTE_HIDDEN) attribute
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index a02244e3b532..6a791659696c 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -142,6 +142,10 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (unlikely(is_bad_ni(ni)))
 		return -EINVAL;
 
+	/* Base NTFS system files are managed by the driver and immutable. */
+	if (inode->i_ino < MFT_REC_FREE && !S_ISDIR(inode->i_mode))
+		return -EPERM;
+
 	if (fileattr_has_fsx(fa))
 		return -EOPNOTSUPP;
 
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index c31423c4e0c1..5518be74b99a 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -502,6 +502,14 @@ static int ntfs_read_mft(struct inode *inode, const struct cpu_str *name,
 		inode->i_flags &= ~S_IMMUTABLE;
 	}
 
+	/*
+	 * Base NTFS system files (MFT records 0..15) are maintained by the
+	 * driver itself; always mark non-directory ones immutable regardless
+	 * of sys_immutable so userspace cannot corrupt them.
+	 */
+	if (ino < MFT_REC_FREE && !S_ISDIR(mode))
+		inode->i_flags |= S_IMMUTABLE;
+
 	inode->i_mode = mode;
 	if (!(ni->ni_flags & NI_FLAG_EA)) {
 		/* If no xattr then no security (stored in xattr). */
@@ -565,6 +573,9 @@ static int ntfs_init_ads_node(struct inode *inode, const __le16 *ads_name,
 			return -ENOENT;
 		}
 
+		if (IS_IMMUTABLE(&nb->vfs_inode))
+			return -EPERM;
+
 		/* Create new ADS. */
 		err = ni_insert_resident(nb, 0, ATTR_DATA, ads_name, ads_len,
 					 &attr, NULL, NULL);
-- 
2.43.7

