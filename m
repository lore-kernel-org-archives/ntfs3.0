Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078976;
	b=oHAlb4QebKvsOQoaQioKSUsC7lLmTsm0m6nzgE7Ve1Hx7Q5bnEMMHcAYyjCslI6Xhyfq
	 fHkie5bLbCoke3ihnBycjgCNTwsPBDnKynYiR+BL5oLIJZzB030FkYo/kyUfg7X1b6WPS
	 s7YzsyRagiSPDITllR9qhFxj9FgGHBLorlOjYLRSlDVbQIP9biqWpActA7akD7El/RYlV
	 HEP65FD9eNsJBrXMrrohPXDZ8iJtmYY6HF5T3YVvpqmA4wVpz2Z6eUmQtlZnlFHcuxUI7
	 VOq6HlXnQ8VEwp7wi2dVbdvqrd5OO76vZp+VxI3jvm/TILzsSKWd3/uZI26EUrU93Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xDqVgLE0AOe4OaKeOl/1XH18kE6r0wrJsdhWOd1zkWM=;
	b=ArCCM0SKNuuhAFEJrUBFCFoPeJ/spqYikrOcgY759gTAV3xC/3IbODJhnMykwtFloplW
	 OcKJ1irtrCV6jF8kK7ZuV6CocpLU+Nt4Wueq9lZvI+I1ecAoP5Dyk2m3sDGJ4F0fQCRlg
	 LbeEfRBRdLGzRQ7VNYNiAQ/vA2JHfpBK+0zQDYzJvoZqUPuL5oAHivXgns+4YlM/BWvd3
	 DIYn/wU6ZyNTc6MyL86f9HaoqKNeaY26sHN4/N31Hs5pkI8kgD8LcRSUdnI8CuC49tqg+
	 SSAlftk+Ni6aCePhJ8J+7Ey56sISO/hf+Fe+AAYNHEdel2kJBNU+S7JpufnWJ9rn+/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIQH6haU;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D3FC606A31F
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 02:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D3FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIQH6haU
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1ded16011so1398954a12.1
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 18:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078975; x=1798683775; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xDqVgLE0AOe4OaKeOl/1XH18kE6r0wrJsdhWOd1zkWM=;
        b=eIQH6haUoCIp2pQB/NJK4aJfO/ybr1BIT6YGwBEV0mYNDkA63E0dJWUHnIT5N/gZNf
         cFSMQJ2eiMXTb2NFOFwV2+yskaJJq4KxtIKSZDoQlNZn9yeLuRQfE8+Re2LPCp03mTUz
         dnqIKlzFgIq/FrQEs5/wFUE9UrSfq4XH2P5+EYwaICKFYpGk6fysFmwqq9R09aLjjhPq
         5kVZebHN412VBFbbwRLuEQ0TwA831r3FiphDiFs1RNn+5B2Yhv/jooaTD2bjFUJ5zUAu
         +6QeWCjL2z4/rGzvILT/rw/fJK3yVowmSEPS3fiAn7FOSlg5EifXvO7tes+BrH0NvpG2
         w7Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078975; x=1798683775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDqVgLE0AOe4OaKeOl/1XH18kE6r0wrJsdhWOd1zkWM=;
        b=xM5KOGhT6lYhEBKGgFCZhtyH3LNoh61VSg1XUXdu8n88frgPZ1aIXFGAJQ3wrov/Xm
         gl96yw1eqxGqggEAjlYNP6wAdFY136UM+5UTLHXM0Yj6LCZ5hvmfkxLymJOJ2hZ1so1M
         MD2YlV3x8uTgkWpDO5fONp5tY7ifFVUSiFoR7fZo1nsw6HNTwtsees6QujNtMgGUgLLq
         LKBaGFb6q8ePDSX3dpu9UaBgDiLRHhBpy04NMyj8Ksdsn5Blw1zTuikbvWveLORW6um/
         cswlR53q73Jw6CMypQJmBqUTVJ3FV3MIRlMrm6FNMZBNRq/9suAwiNFJ3HH196LfILoL
         4foA==
X-Gm-Message-State: AB4q+uERicGmWiHtvJXn2qDpgqCJJ0a7AHSdqkqlPEefFZh0QbovDftO
	fxXtUB3c4ZPgBoTrvCcwjGe7V98ZTwVWa0JwefEDE3lKCOQWEwlWJr3y
X-Gm-Gg: AZFdTZdRwiEpFe0vAhmrHaz5UhxQw/ciDnflfKQMoJOVXU/7by9lYOqUbKecy7RZk+I
	Ln/kAikqSSEPXkHW8/zcqs0W5t6FT3DC2h/hWbU/g/0ONN9+kGpxm/QyjYxhv5ba0GHKhGq5HtK
	LH+6aoLV/r6IZvIEIn5V2MHmHIAoM7cZHAdF5NZbPRGAYQAJxytVITy9FP8CQTblOvGw+5aWL/u
	7FJvQ8tLD0BehuNSKKRAr9NYjNVJpEIrFdm2UlJLUC7W/024uBh1E9ufP72MeYx/0REGQ9RUoXv
	NUSVTHjNxfa44QTb+qBkYMfi1PRilaUAL2yLG8X+krN9QULZM48N4gYBM1//x/3m3Rn3YSRf/64
	QSXxx5FSNVlYTwhsNfz+uo94u0SkEyZS7huzc+w6JJ5m2Cy45qqNJGOT6xLQIdtILRxkKhF7LKE
	OOGBi21r1vGVikki2Cvov1rxyafAvCKYhEhxKRh7qZ2/vxpNRu6ugiMNh1E8Ik9pFARVeQ3NsFm
	MAZyzwZYmAOzZ9HIih5E9cj9FWBFXkXbEuYEw5zGXAkmtJERV3B8ZOGMlG2Ic9gwKB8P2DQCSod
	ZvXrpgySWW2Ql8Pzqe0j6xEoLq31OnCCypIg70jSbsuy2arFaV5B8yDd1sFOOGYBsfwzQXmq7HI
	LneQo5SgnZx5PprY/By5qLgDpfiMBHQ==
X-Received: by 2002:a17:90a:da8f:b0:3bb:7cb7:a754 with SMTP id 98e67ed59e1d1-3bbbb454e4bmr6073845a91.33.1798078975357;
        Wed, 23 Dec 2026 18:22:55 -0800 (PST)
Received: from localhost.localdomain ([14.22.11.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm24954315a91.15.2026.12.23.18.22.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:22:55 -0800 (PST)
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
Subject: [PATCH 0/4] fs/ntfs3: protect system files and fix MFT locking
Date: Thu, 24 Dec 2026 10:22:38 +0800
Message-ID: <cover.1798077277.git.zyhengzhang@tencent.com>
X-Mailer: git-send-email 2.43.7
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

This series addresses two related issues in the handling of NTFS system
files and MFT record allocation, followed by a reservation-zone
improvement and a dead-code cleanup:

- On a default mount (without sys_immutable), userspace can modify base
  NTFS system files through ordinary file operations, fileattr changes,
  and O_CREAT alternate data stream lookups.  In particular, mutations
  to /$MFT can enter internal MFT allocation paths without holding the
  locks expected by ntfs_look_free_mft().
- During MFT expansion, nested ntfs_look_free_mft(..., mft=true, ...)
  calls can recursively acquire sbi->mft.ni->file.run_lock when the MFT
  reservation zone is exhausted.

Note on scope: this series addresses recursive acquisition of the MFT
run_lock (sbi->mft.ni->file.run_lock).  The separate MFT bitmap lock
(sbi->mft.bitmap.rw_lock) recursion during $MFT::$BITMAP expansion is
addressed by Sasha Levin's pending patch [3].

Series overview:
- Patch 1 makes non-directory base NTFS system files immutable, blocks
  fileattr changes on them, and rejects LOOKUP_CREATE ADS creation on
  immutable base inodes.
- Patch 2 prevents recursive acquisition of the MFT run_lock in nested
  ntfs_look_free_mft() calls.
- Patch 3 attempts to replenish a depleted MFT reservation zone with
  contiguous free records to reduce allocation failures during
  subsequent MFT extensions.
- Patch 4 removes the now-unreachable reserved_bitmap fallback and its
  unused fields, and updates the stale recursive comment above
  ntfs_extend_mft().

Patches 1 and 2 are intended for stable kernels (Patch 2 depends on the
protection introduced by Patch 1).  Patches 3 and 4 are not intended for
stable backporting.

Relation to pending patches on ntfs3@lists.linux.dev:
- [1] Sasha Levin, "[PATCH 1/2] fs/ntfs3: do not create streams on
  system files"
  https://lore.kernel.org/ntfs3/20261220212349.1731228-1-sashal@kernel.org/
  and [2] "[PATCH 2/2] fs/ntfs3: keep named streams on $MFT out of the
  $MFT::$DATA path"
  https://lore.kernel.org/ntfs3/20261220212349.1731228-2-sashal@kernel.org/:
  [1]'s ntfs_is_meta_file() check covers metadata records identified by
  ntfs_is_meta_file(), including metadata files outside the first 16 MFT
  records.  The IS_IMMUTABLE() check in Patch 1 also covers immutable
  regular files (via chattr +i or sys_immutable).  Both patches modify
  the same location in ntfs_init_ads_node() and require a small conflict
  resolution.
- [3] Sasha Levin, "[PATCH] fs/ntfs3: do not retake the MFT bitmap lock
  while extending $MFT"
  https://lore.kernel.org/ntfs3/20261216155352.896326-1-sashal@kernel.org/:
  [3] fixes recursive acquisition of the MFT bitmap lock and explicitly
  leaves the nested run_lock recursion unresolved.  Patch 2 addresses
  the latter.  Patches 2 and 4 overlap with [3] in ntfs_look_free_mft()
  and struct ntfs_sb_info and require conflict resolution when applied
  together.  I am happy to rebase this series on top of Sasha's patches
  if that is the preferred merge order.
- [4] Hungyu Lin, "[PATCH v2] fs/ntfs3: accept unchanged read-only
  fileattr flags"
  https://lore.kernel.org/ntfs3/20261204082133.58562-1-dennylin0707@gmail.com/:
  Patch 1 applies cleanly in either order with [4].
- [5] Piyus Kedia, "[PATCH] fs/ntfs3: do not free the base inode's
  attribute list with a stream"
  https://lore.kernel.org/all/20261207170045.2895105-1-piyus@iiitd.ac.in/:
  relevant to failed ADS lookups and applies independently of this
  series.

Base tree and applicability:
- Based on Paragon linux-ntfs3 master/devel (6ad211033e3e), which
  includes 3435277b32fa ("fs/ntfs3: check wnd_set_used() in
  ntfs_look_free_mft()").
- All 4 patches apply cleanly to linux-next (742bc5bf1c12).
- Patches 1-3 apply cleanly to torvalds/linux master (204d9a62039b).

Testing:
- Built fs/ntfs3/ with W=1 after each patch on x86_64 with
  CONFIG_PROVE_LOCKING=y, POSIX ACL and LZX/XPRESS support.  Also built
  the final series as a module with CONFIG_NTFS3_64BIT_CLUSTER=y (W=1):
  no build warnings.
- scripts/checkpatch.pl --strict reported no errors, warnings or checks.
- Tested default, sys_immutable, and nocase mounts under QEMU with
  CONFIG_PROVE_LOCKING=y (ADS was enabled in all configurations tested).
  Verified that opening base metadata files for writing, changing their
  file attributes, and creating alternate data streams were rejected
  with -EPERM.  Additional tests on $MFT covered truncate, chmod, chown,
  xattr, link, rename, and unlink.
- On a default mount, verified normal directory (root and $Extend) and
  regular file operations, including ADS access on immutable regular
  files.
- Created 55,000 files on a fragmented 4K-cluster volume using eight
  workers with periodic low-record unlinks, then unmounted and remounted
  the volume and created another 10,000 files.  No operation failures or
  lockdep warnings were observed.

Ziheng Zhang (4):
  fs/ntfs3: make base system files immutable
  fs/ntfs3: avoid recursive MFT run_lock acquisition
  fs/ntfs3: replenish depleted MFT reservation zones
  fs/ntfs3: remove unreachable reserved_bitmap MFT fallback

 Documentation/filesystems/ntfs3.rst |   4 +-
 fs/ntfs3/file.c                     |   4 +
 fs/ntfs3/fsntfs.c                   | 191 ++++++++++++----------------
 fs/ntfs3/inode.c                    |  11 ++
 fs/ntfs3/ntfs_fs.h                  |   8 --
 5 files changed, 100 insertions(+), 118 deletions(-)


base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
-- 
2.43.7
