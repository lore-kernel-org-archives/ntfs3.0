Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518717;
	b=T/jZ48jdh+C9pzY4vnYkb4+cANmpoGqFkl+4soxFD1sLTkjrZWvQmgL3CJ/wGG842IHB
	 gJehHUzACI9aiWwEWBRac96CdwkUbLXV4kTABaXj+sShrZLoszIovmLqxrtCk8OAYW3uU
	 0C2FqQScEzR0xVY71SvRYn7bdhRjrr+vtllSWEvjVgiYoSoedwaIDp3/fz3fTNVNwuVqL
	 5iornTK6hdHfQIxBEgxVu6Gqkgki5bu79hTvkJav3LndSY2Hu/0rVq2w8i9wtooR+CJTR
	 Ed7mbkDpd7lqHr3m+3YH3qvKJKTqPfEx0xOdRTaSgdGGNrlv4tlgDsvZZqSPb7JdCNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7hcDFacRchdQsVNpO4buGZJczH8X5xCU0ufsr1iuOWI=;
	b=hX4UA07qb/Li67On3XsxAnAU1uYp9YwLQjn1zNKoZ4Aq1kATooLQETJI+tdkdoTQ8r4w
	 c1D7m9HXvgB/pv/onG73bxyNPU3l8sTs/T5vxBenipwFTAzeIbxdMZINsSCJ5zr43Y0pO
	 Ekp5YWIErB15CDA/XIWE1T35I5sdf3dgnZN6hshQbMztZzR5Ml2sKCZL35Fo1eVBSgZ1B
	 cjttYoWJtxHicg4E6eYVLL6wN9GuG2+mL6JCWsTnps/I3Wq4kL4pBNB4KVCswg6kHgw5k
	 1JoZ8FSNNLG/1VUj4CuvYg/VHQpAjSmm6Z+Yaaz4r3RaQKANs18WAMxhpsOvLYxBIiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HACOYVEn;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B96606A31F
	for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 04:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B96606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HACOYVEn
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b324c772so3251667a12.2
        for <ntfs3@lists.linux.dev>; Mon, 28 Dec 2026 20:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798518716; x=1799123516; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7hcDFacRchdQsVNpO4buGZJczH8X5xCU0ufsr1iuOWI=;
        b=HACOYVEn2Wd4fSHCYN2Zqsj7ceX2/uE1ap/vqBL6X64/1CJQkqFTtYDRo/N2EpCs23
         CxouBmxDkBj8UsipUPajrqCku+27VToY+OJhqd65jC4LMehpaOkPocvdr1c2kPcHtoRy
         8fQNTj5uwMh5yHbsWS2UNHXigbdja3MhNLLhh/kVxHfqeXedFW6IISOwEZPlAjT0H+0l
         7OBcZP0MzDfjCzOdwrwOk0ng3+qSYapZsVtaqt9LfK9qkIh22FRhdNaaHm1uXDnDvKvF
         ZhW7aMqXuDKrRJM4ZMlw2xcl1E+LC6apecedmr4sfsNrnw+5xEVzud2BM445euKJwilg
         p9gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798518716; x=1799123516;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hcDFacRchdQsVNpO4buGZJczH8X5xCU0ufsr1iuOWI=;
        b=ld3b2Ni4Um+hEYahnFGDL5TS6Vl0IDAQXkgQfbhofgjguabRq9l93Ri5H6sPk7jJHB
         G4D3O3pe32xePOpGwNc8/AV8YaiNPEtfmJImrfWN7UsHDm4G3TMdZTmKxoPdBT10rNyL
         ebtK1KUKrCOgF8NXogR7dqcHVuHSRzWpHXEeHKRrG2/NA5uWE9N8npk2zolG1J42Zk/x
         9qh+xileCaGYzHGAem2EMHVMoKFU7oXY/khD7zr76SUvPaAQpfWTasnJpUn7Rl7Qav47
         mp33SGR4V1v1azfZSdLKt+QrJZpbJJra92aR1ulxvjdZ24GOGNWrbKwrW5cOOwdqO7fd
         5/Xw==
X-Gm-Message-State: AB4q+uEHNdOHVMhI4Q1I4qBj4YE0zPD2Gyi9jYUdUSPaSc1Si1+Wyu/o
	6ENlC1HfkG0/sWNkFuArsImle+nqCnQr1bgh88/2T0FZjvq0R34AYQK1+egm1Q==
X-Gm-Gg: AZFdTZfmU75ZoHZXU72ZT9FJUQ0fmPTUNFyXfOdhI+IXXEpWbwXXEl4m5520P50mh4U
	1tsBnrRIewMJQtOq2NCmqpRaRfXEpWTUy6PHsxyGaujn6luLljnvv62uGOu7XjWjJSJ4uJ4WQKY
	uu1jqqugxYeSv5Itvz11Yxws5wEhlQWgWJhNKik7hDPureyRgOhLBeUz/ePEq6ZBiuZtT3hZml4
	YJ7307xnmLsD+v02iQvRW7qdVEDQ32JuwJGmuy9zb3frwZZPY3yr5ecJQayboSDSinvBHffWTKx
	Ghj+nbW8V0zt1khg6weccLbzUjXEpmc0s5tejHqeLBbpMFPHrBy75r+tEl6pj1MtvkPG9HFVweQ
	vqhwb4iorMQ2+D0yhtkssSG072yWgD+1T1fAV0/iZOnVnfL0C+c3wuvjWQSZ7SVoyknTNcXpOKL
	vdN43isS0B26JruALB4V/kCdGUZ2+WzZuK+tel9M957mmEauPmV7NrF3SD63uVf58q5XQBwQBSW
	Lvno+4kmAsVHnG3lTtX5LWVjkWVMtQm+VJaBCyTKAcQ/L070KpMgwSaJNpI6r74Vwmh+C/UfXYO
	M8pYAK1Mbz4TZFZlwFRP6eFm3XHcdEnQveMfyFYjxNEMY3MGfCmo4XGzrL68iR7QeoGCS4rYY86
	9oxBzfIXKF1cQj996iGFwPIup5kGNTdKj3bEKi+h1UQ==
X-Received: by 2002:a05:6a21:4eb8:b0:42e:b619:5518 with SMTP id adf61e73a8af0-430daddcd09mr20377287637.4.1798518716292;
        Mon, 28 Dec 2026 20:31:56 -0800 (PST)
Received: from LDYT9Q2G2M.pvgl.sap.corp ([2a09:bac5:cad5:3705::57b:3f])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce46f97995csm6210259a12.20.2026.12.28.20.31.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 20:31:55 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH] fs/ntfs3: avoid out-of-bounds user access in ntfs_fiemap()
Date: Tue, 29 Dec 2026 12:31:43 +0800
Message-ID: <20261229043143.67251-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

After iomap_fiemap() returns, ntfs_fiemap() walks fieinfo->fi_extents_start
for fieinfo->fi_extents_mapped entries on compressed files to set
FIEMAP_EXTENT_ENCODED on extents whose fe_physical equals COMPRESSED_LBO.

However, when userspace calls FS_IOC_FIEMAP with fm_extent_count == 0 to
count extents, fieinfo->fi_extents_max is 0 and fieinfo->fi_extents_start
points immediately past struct fiemap with zero allocated extent slots,
while fiemap_fill_next_extent() still increments fi_extents_mapped.
Iterating up to fi_extents_mapped therefore performs out-of-bounds
get_user() reads past struct fiemap; if an adjacent user word at
&fe->fe_physical equals COMPRESSED_LBO ((u64)-3), ntfs_fiemap() ORs
FIEMAP_EXTENT_ENCODED (0x8) into &fe->fe_flags, silently corrupting
userspace memory.

The same loop also ignores the return values of get_user() and put_user(),
silently swallowing -EFAULT on failed user accesses, and evaluates
is_compressed(ni) after dropping inode_lock_shared(inode).

Sample is_compressed(ni) while holding inode_lock_shared(inode), bound the
post-processing loop to min(fieinfo->fi_extents_mapped,
fieinfo->fi_extents_max), and return -EFAULT if any get_user() or
put_user() fails.

Tested in QEMU (arm64, KASAN, PROVE_LOCKING, PREEMPT, USERFAULTFD) with a
reproducer exercising count-only FIEMAP (fm_extent_count == 0) and
userfaultfd-injected faults on get_user() and put_user(): before this fix,
adjacent canary entries were corrupted and faulted accesses returned 0;
after this fix, canaries stay untouched, a count-only query before a
PROT_NONE guard page succeeds, faulted accesses return -EFAULT, and normal
compressed and uncompressed FIEMAP queries pass with no kernel warnings.
Also checked fs/ntfs3/file.o with W=1 C=1 (upstream sparse) on arm64,
x86_64, and 32-bit arm with zero warnings.

The bug was discovered by the author; the fix, commit message, and QEMU
reproducer were prepared with assistance from Gemini.

Fixes: bc059fdd8e3b ("fs/ntfs3: support fiemap for compressed files")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 fs/ntfs3/file.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 4350bd83a9e6..782471380332 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1486,6 +1486,7 @@ int ntfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		__u64 start, __u64 len)
 {
 	int err;
+	bool compressed;
 	struct ntfs_inode *ni = ntfs_i(inode);
 
 	/* Avoid any operation if inode is bad. */
@@ -1506,6 +1507,7 @@ int ntfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 
 	inode_lock_shared(inode);
 
+	compressed = is_compressed(ni);
 	err = iomap_fiemap(inode, fieinfo, start, len, ntfs_iomap_next);
 
 	inode_unlock_shared(inode);
@@ -1514,17 +1516,30 @@ int ntfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 	 * iomap_fiemap does not process FIEMAP_EXTENT_ENCODED.
 	 * Correct extents for compressed files after iomap_fiemap.
 	 */
-	if (!err && fieinfo->fi_extents_mapped && is_compressed(ni)) {
-		u64 lbo;
-		u32 k, fe_flags;
+	if (!err && compressed) {
+		unsigned int k;
+		unsigned int count = min(fieinfo->fi_extents_mapped,
+					 fieinfo->fi_extents_max);
 		struct fiemap_extent __user *fe = fieinfo->fi_extents_start;
 
-		for (k = 0; k < fieinfo->fi_extents_mapped; k++, fe++) {
-			get_user(lbo, &fe->fe_physical);
+		for (k = 0; k < count; k++, fe++) {
+			u64 lbo;
+			u32 fe_flags;
+
+			if (get_user(lbo, &fe->fe_physical)) {
+				err = -EFAULT;
+				break;
+			}
 			if (lbo == COMPRESSED_LBO) {
-				get_user(fe_flags, &fe->fe_flags);
+				if (get_user(fe_flags, &fe->fe_flags)) {
+					err = -EFAULT;
+					break;
+				}
 				fe_flags |= FIEMAP_EXTENT_ENCODED;
-				put_user(fe_flags, &fe->fe_flags);
+				if (put_user(fe_flags, &fe->fe_flags)) {
+					err = -EFAULT;
+					break;
+				}
 			}
 		}
 	}

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.43.0

