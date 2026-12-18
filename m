Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588744;
	b=ieQBLngiZmHOZMRcOvW0kcBPtin7rIknI1bFVm8iKWr7/QzY83Kt5UiDoUb+K9cQeB3W
	 18H4xE2/JgDp8ibMf0O5jl32MNmfh4eIvVCbVD83uBEtfLKdFdN1AxmGx7KDEHj28LuqA
	 IVi9k2SFUY7X7a3TJEyGIZ2Ik0qsqlwswLXay08j50/hgVadn6Xm3yQhrc7p5PAWGbr5d
	 6K0u1TO1egnWtm82KIiWBslvblz4aC4pWjClKm6cIl6WRsGaTbGTU2qsGUlpxHXFU/mWc
	 Bn0IIh/lube1cU2K9Pg5Go0t+FJkOXlffQc4CvkLgpCZk1pUvCKLOeOjmeVsGZ5ap/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
	b=B8M2MQfsEN3z5IQTdDH2giWbKYyqlJwqzgJW3MDSl3P7y+vZtZuI0wxmsPXh9aakUDD8
	 iCWkMV+WksCNCm+fcUIFwYERa4ttylQeSGHkjIw2rLlixqfmIjc8S+t5szBuqGBKaREqt
	 EA9NAKT1wjvlyHskZeCuyI/0Wp0wUpWzdoegCk8PgPjJyXs0bhsuz6g3DyvRrvsIlFjMq
	 +XSzNtYRHVRsx8POhbCSBgFj92J9ojnc/jc9F9srECiZdm1LwzKs7KTzSoix1d9skdHeM
	 CiYKO0aAtTv/BYTUV0DEHbnD187KgGtO3gmmpyJkzF8m1eJVdo0dozIHBmqjjOHQQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WV1p2IDi;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18661606A331
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18661606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WV1p2IDi
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so253622a91.2
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588742; x=1798193542; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
        b=WV1p2IDikW3nexZBxSupclHm/WZZdKz7m5YsLzQVebreHHWIwci3ds7tfbflr+FzP9
         Ml5TbLmI458piPsmkz3h3rypHgSAOfjiYs7ilszP/R+CcMFUOcOyCjOFbZqHnzcPavJl
         bpSfuHr9XsWV9Vw27H+HJ+CKPsXL38/+xcj6bFR+RPIB43gHxUzb5/3CyjOVy0o5/hfe
         kTWihlnrnHd2q+ZfiUvoLsOlbrjOJhMZDcwMbAiztv94IrTM0TcT/MRuK9GbbF9vyG4z
         EPbGJBgeyD1FcUKxmOm0QxoUP1g0J3B2xGIs5pfTscHMp21kv45eO9hq7u5LYfI1IU/J
         vaIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588742; x=1798193542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
        b=UCa03obi8fDamQko64v6lW/0eiJjtADsJ12a2OdAovWmhsCYWuBnFqJeAJ9hIX9Ta/
         pT/xxNrEK/qZ4YUwSp1dMsYG8Xa+K2lLNv7vV69b7MyZGKQZd5d/DSPbj91w89I130qT
         VbVdoap6EGbujfQoPJx+pjCRRFMl4S6crptRAy9xTI+JqjXqVf2P0CjCD4D0hnI4+mk1
         Cdw5nj/9e+qAdlBeqKOZQ36hL8YEBw6YTwLZHuMu3j1/FEWlGho55b5/fc0zUJXbrXoi
         8U+ugHEzvBOzwFuXusHaRcjhmz0pgUrNN31eYoaF+VEkDamZNgLD1nZKINMM5p2pH6Wf
         AOoQ==
X-Forwarded-Encrypted: i=1; AL+hErGe7ddr/vjcDZ1rCFnCU+N2GpIk42F61Pvs0zt9gg3TouhQnML4yLg0tmylHLJLr397iFz4Sg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH6p4Ygo15lf7GkLe50JcYBC2Y2Z5oxZ/SaBg5wF7jns74DH9ju
	ZZCO+0SwaUxIbr6ELYPbCRT/HG/+yWYS0uCm879SMVSpU33m2c246GEE
X-Gm-Gg: AZFdTZcolkg/pJzsT77cVJQDFCnARKaQMFBvyy/jqCaFdKryhzR01P0JzMWPeLevD17
	T8g+bplhnPeR3TnN2kWisgcJoJqTY+M/JGcUniFuxigHjBLVsjXRTPlpuFXaPtBPR/Hs5prykDu
	nPhpRetT19VjVHS03/SivmI6Qd2kP5db3m/3O8ciBeWHLZBeqvfp5xkxFnAkHS+JqqB6fTi7By1
	OLTAAZ3jKg5tcZ5SD1PybfSIuAPd6oUd3lKMOmh2JxejhOVf9I/dhkQNGebH0XKIBvEF1stO9rE
	RqHyvdn3+392byFqmNza5F/FY/DRz8fnC2OD97bXPnV+hxwColHRW3WdlCzrsM1hzPD9Xifhp2Z
	xlcv03k8j4hvRKLtsg2d/1ASmxU7TPQOXaKZjOOtLyV9y/ubLX2MFJ5D0nGnEKMkHHg8n2/liAk
	LtJzkqsltJUjPgqoQbdoDnC9Xm0gpxxkODNqKeIKtox+7Q3oxD4vzFs4O+mc3Z6p51OqsDmEDx0
	s9KXTcmDN60DXREwAv3NMuYNFAqikaZe1hual8L8+XOUyRoSav7haNtsM/yngZ5jEhPvr/0iAG6
	uvd6cZ6cpruqcwGzesMWqrEJMKG338MUqhnEEqYTxMEV9bp1/K3ZmPyHcohfRvnGrq0UN2UWUDy
	xulZGkXn2AWYIpr8cijXfUHb/ZRGODtebQKp2
X-Received: by 2002:a17:90b:4a50:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b96ffe48e7mr5927731a91.5.1797588742298;
        Fri, 18 Dec 2026 02:12:22 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:12:21 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/11] fs: report the direct I/O alignment of simple block based file systems
Date: Fri, 18 Dec 2026 18:11:51 +0800
Message-ID: <20261218101202.241119-1-zwwe1f@gmail.com>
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

Only a few file systems report STATX_DIOALIGN. Kernel users that do
direct I/O to a file need it: loop and zloop fall back to the limits of
sb->s_bdev when a file system doesn't report it, and the NVMe target
needs it to use direct I/O only for commands that meet it [1].
Christoph asked for a generic STATX_DIOALIGN, wired up to the simple
block based file systems, instead of another copy of that fallback [2].

Patch 1 adds generic_fill_statx_dioalign(). It reports the limits of
sb->s_bdev: the logical block size for file offsets, and for memory the
DMA alignment of the device, as iomap_dio_rw() checks. Files with
->direct_IO go through __blockdev_direct_IO(), which checks memory
against the logical block size, so they get that for memory too.

Patches 2-11 use it in ten block based file systems that do direct I/O
and don't report STATX_DIOALIGN yet: affs, exfat, ext2, fat, hfs,
hfsplus, jfs, nilfs2 and udf. ntfs3 reports its own alignment instead,
which can be larger than the logical block size. affs, hfs, jfs, nilfs2
and udf get a ->getattr for regular files.

loop and zloop keep their fallback for now: btrfs, gfs2, ocfs2 and
zonefs have rules of their own and don't report STATX_DIOALIGN either.

Tested on arm64 in a virtme-ng guest with KASAN and lockdep, on Linus'
master 93204efc930b with and without the series. Each file system on
two memory backed null_blk devices with a dma_alignment of 1, one with
512-byte and one with 4096-byte logical blocks; hfs doesn't mount on
the second. On a 1 MiB file: statx, then an O_DIRECT write and read of
8 KiB, each compared with a buffered read, with

  A: buffer and file offset aligned to what the series reports
  B: buffer aligned to half of dio_mem_align
  C: file offset aligned to half of dio_offset_align

Without the series no file reports STATX_DIOALIGN. With it, all 17
report what they should:

  exfat, ext2, nilfs2: 2 for memory, the logical block size for offsets
  fat, hfs, hfsplus, jfs, ntfs3, udf: the logical block size for both

Directories don't report it. A works, apart from one read below. B and
C fail with EINVAL, except where the file system turns direct I/O into
buffered I/O: all of B and C on ntfs3, their writes on ext2, and every
write on nilfs2. With the page cache dropped before each I/O, fincore
after it shows no page of the file cached for A, except the nilfs2
writes, and cached pages for what ntfs3 and nilfs2 turned into buffered
I/O. Each O_DIRECT result is the same with and without the series, and
dmesg has no warnings.

The read in A on nilfs2 on the 4096-byte device returns zeros in the
last 2 bytes of each 4 KiB, with and without the series. That comes
from null_blk: with 4096-byte blocks it marks only the first sector of
each block it writes, and returns zeros for a read that starts at
another sector. The same read straight from the device does the same.
I'll look into null_blk separately.

affs is only built: Ubuntu has no mkfs for it, so the OFS check in
patch 2 is not tested.

W=1 builds of the changed objects have no warnings with gcc 15.2 for
arm64 and clang 21.1 for x86_64. The series also applies to
next-20261217, where the arm64 W=1 build has no warnings either.

Claude Code (Claude Opus 5.5, an AI coding assistant) wrote these
patches and this cover letter, and ran the tests above, after I asked
it to do what Christoph asked for in [2]. I reviewed them.

[1] https://lore.kernel.org/r/20261217143505.401025-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/20261218075851.GA12127@lst.de

Chung-Wei Lan (11):
  fs: add generic_fill_statx_dioalign()
  affs: report the direct I/O alignment
  exfat: report the direct I/O alignment
  ext2: report the direct I/O alignment
  fat: report the direct I/O alignment
  hfs: report the direct I/O alignment
  hfsplus: report the direct I/O alignment
  jfs: report the direct I/O alignment
  nilfs2: report the direct I/O alignment
  ntfs3: report the direct I/O alignment
  udf: report the direct I/O alignment

 fs/affs/file.c     | 14 ++++++++++++++
 fs/exfat/file.c    |  1 +
 fs/ext2/inode.c    |  1 +
 fs/fat/file.c      |  1 +
 fs/hfs/inode.c     | 12 ++++++++++++
 fs/hfsplus/inode.c |  1 +
 fs/jfs/file.c      | 12 ++++++++++++
 fs/nilfs2/file.c   | 12 ++++++++++++
 fs/ntfs3/file.c    | 17 +++++++++++++++++
 fs/stat.c          | 30 ++++++++++++++++++++++++++++++
 fs/udf/file.c      | 12 ++++++++++++
 include/linux/fs.h |  2 ++
 12 files changed, 115 insertions(+)


base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.53.0

