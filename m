Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611492;
	b=e3m0JuSBz2eBWbHoIOAa6woucBtt/rm7p1I3HBoc74uIDRNN4jgcjEwAt0Rzl/6JnB8v
	 skYjUZwkEp7Ytyy7/VXk/BMKETD1muM8oHftjjCOXaO5iMGobbrbu31DpW+OMd0UxxxBt
	 lB7dOp7GQn0D+Yv2OwSqDKu4BvD+3C28Bntw3KgVN8NH3uMxH1I0Evyc/AruBvjRzJ/IR
	 rEhN1GpW6V6jzTDVLnDu8DAj8+3vtmBIfOHTJELsfRUQ0Qh7JoRhbxWxa2JfAaFd/fcTL
	 VDnlyMt9P+53c5/+ZxykQXpGFconqb1c7FpC5tUYh3rusmVI4CInX6ixo9jy2VXr0cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rJB31BDGotHIbWtfc5MQ7HVyvfaLJxv+A/VJTQg47Xk=;
	b=0zCEF1iLD+WqCr46ol+BlDjqvHRhXiJXL+rNC69mA0R6u+06KkDrCO8EilK6msE7U0Yj
	 gmlD5QkeJuyitP2RYZPQoZQ5nRXag/ZbBnUXVkr8dhFKmiHtCASCUgHHPsB4e/sPLJS8w
	 heXzlc8JqXQomt7ZipdVePm/sHsqYJFSokvMwfRLLSdH75rrAGGygkVUk/BJb6RegFeZR
	 2GV6zRye5j5L8+pohp8tCRbIHyP+LRaaL8oY6x5RyLoB/xbVsJApZ3phWC9nd9JiYCwpJ
	 h3EE5cwIjPd8al8UKRd8yN0+WqpuTOUf91E91pkaItVgE+3hMZkDLs5DMtpjgeL9kCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaJ3F+VH;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE968606A691
	for <ntfs3@lists.linux.dev>; Wed, 30 Dec 2026 06:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE968606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaJ3F+VH
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso2407960a12.3
        for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 22:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798611491; x=1799216291; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJB31BDGotHIbWtfc5MQ7HVyvfaLJxv+A/VJTQg47Xk=;
        b=kaJ3F+VHPsYLF8+BK2uZX0wluxeFbO722bnVZpcYg2uH2lqyMrHiD0ZajuQP2DWL4q
         KqNDve6JfykU5SDRVyrC5atX3oqCrpdMu0oTbhDyRw7ND9r+B7ojKwCZ7JCx0S3AsD8y
         eVBPYJ9kmZQWkYcZtzfFig196+f+hFQ7Y1XfxXJnQgSUlwA6O1HHC0zBfBIt8Vdtjokr
         Tbpk51eQ5FN2sZk191EMLiA9gqJQwdBNl6Zk3VPMtZ6XbiP+gZMsV39Ydtda2InnVmew
         /vg7xjlwEByO6wWPPWI+i/njXUFSjxhatYM4oCGzgry5HIQ99/BWnjVND9gqXJRyntX6
         xjzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611491; x=1799216291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJB31BDGotHIbWtfc5MQ7HVyvfaLJxv+A/VJTQg47Xk=;
        b=2eWV/4Xyib4Mjc8SmSC9V/yWERKUw6RLhJKzhksvY4AHPtEh2HSVKLgGYDOGJqQGwH
         WaiOAVCzqw+WYlZIUnUAruxTWbqirlkj74b5sGOC939GIVj74RYKjZiB5/rPXFQiB5kh
         f8krWzbKEwLsA9ksCJh/kq+xFYP5XPmtyLnAkZl/maEMV1Y/Nho/5DLw1djgS2G2PqH1
         MlTLEfXpQVN6cyslmIj9vPejhKJvYRJUU4OdELlnbkngLyN3uHFrkHb0xDx0LryFgZiN
         GSlzkMiso3ZP+dzXiizOnCnswdXbMHYh8xQQmW+XVbzMgL94tGk+mbBY5AgxqVz1/xZ9
         Tt1A==
X-Gm-Message-State: AB4q+uGgE01e0dua/z8pDfWLXoLgd2c3959Ax55GgTL6tOh3dPxfTG/0
	/nI+EU2ZgxdrsnrsCeKBCzOTxLOlQ3m8PuV4jPNaZpNare/1sfbRNZo=
X-Gm-Gg: AZFdTZcwl8szb3mq6z5Xoazwt90yFguj8hcsVkU3yoR3Ppv9ZNvntUJ3kLtc7qTAwBo
	Np2ARbwMaDrLAbB+ndj8rc6qmHMbY6w2aCu3z/YAdBHbUPJkGcerOzdGmNRnfkWkOOAzqcVzEI6
	zdgnN0jxMdvXTN/DRwatMqZDbAtn4/8FmyVd9J9i5BTNH+s0XyS7o2MWBLPKobZR40LVT6WNHnJ
	hhLCd4Qn58a5GakQrWhEUUya8FBj/VdPmoB/p0Ybm1ZCYfkgpXb8m+soCQvJ4PZpkYsc9tMhHpX
	QtB2/+KisPDaBLjc7p1OZdz4SR8bKx2Lf2tqgfZGcHZsaLmnPQ6cLh7f1yiIkkPDSt1F9rxMrY9
	8zaL4VtZ/M5JEnKlpbNRMpSpT9gmumtr6uuS6RpdxzRvVz4Tqv8PZ8ArVpt6yWOJUjiBX/ygEM6
	khTwfUebobLgfvWNUOjXsvBRseG/DVPd2K9cR06Ff1c34dSVHEnGGp7pEG0ahB0oGImnxFkuiVD
	iyZn3702Z1OiqCuJqvU5RqRcQktCJvr1VWezcIxFDRpSaDFI9h1gktOrWR7FSpzC+5ZO4bOTaJy
	sYKmFo6g20qhQKnhBPKsQEHpSPirQ/1abZ/7krEhfVSxEDAiox1zBY/fxBtxV80E5FbpveHW2XE
	Rd73GPie7ScKCAhoS
X-Received: by 2002:a05:6a21:2c03:b0:42f:cdd0:a002 with SMTP id adf61e73a8af0-430dd31ee2fmr20897818637.18.1798611490883;
        Tue, 29 Dec 2026 22:18:10 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm13719727a12.25.2026.12.29.22.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:18:10 -0800 (PST)
From: Yuyan Dang <dangyuyan0427@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [BUG] fs/ntfs3: NULL pointer dereference in run_len() and missing ni_lock() in ntfs_fallocate()
Date: Wed, 30 Dec 2026 14:17:55 +0800
Message-Id: <20261230061755.438-1-dangyuyan0427@gmail.com>
X-Mailer: git-send-email 2.39.2.windows.1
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

Hi Konstantin and ntfs3 maintainers,

While testing and auditing linux-next (next-20261229, 7.4.0-next-20261229)
containing commit 45ebf3c460d9 ("fs/ntfs3: account for delayed reservations
in the cluster allocator"), we found two related bugs in the delalloc path:

1. Deterministic NULL pointer dereference in run_len() from attr_set_size_ex()
==============================================================================

In fs/ntfs3/attrib.c:410-414, attr_set_size_ex() initializes run_da based on
sbi->options->delalloc and ni->disable_delalloc:

  struct runs_tree *run_da = !is_mft && sbi->options->delalloc &&
                             !ni->disable_delalloc &&
                             run == &ni->file.run ?
                             &ni->file.run_da :
                             NULL;

Then at lines 466-468, when use_da == true, it unconditionally passes run_da
to run_len():

  if (use_da) {
          /* Request to allocate all delayed clusters. */
          vcn = run_len(run_da);

However, run_len() in fs/ntfs3/run.c:1483-1493 dereferences run->runs and
run->count directly without checking for NULL.

This can be triggered deterministically in a single thread:

  1) Mount an ntfs3 volume with -o delalloc.
  2) Create/open a normal (non-sparse) file and extend it with
     ftruncate(fd, 65536), which populates ni->file.run_da with delayed
     clusters without dirtying page cache pages.
  3) Remount with -o remount,delalloc=0 while fd is still open.
     ntfs_fs_reconfigure() calls sync_filesystem(sb), which does not flush
     ni->file.run_da when there are no dirty pages, and switches
     sbi->options->delalloc to 0.
  4) close(fd) -> ntfs_file_release() -> ni_allocate_da_blocks() ->
     ni_allocate_da_blocks_locked() sees ni->file.run_da.count != 0 and
     calls attr_set_size_ex(..., use_da = true). Because
     sbi->options->delalloc is now 0, run_da evaluates to NULL and
     run_len(NULL) immediately oopses.

It can also be reached concurrently when ntfs_fallocate() sets
ni->disable_delalloc = true while another thread enters ntfs_file_release()
(which does not hold inode_lock) and calls ni_allocate_da_blocks().

Kernel log (7.4.0-next-20261229, KASAN):
----------------------------------------

[  181.375600][ T9438] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
[  181.378332][ T9438] KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
[  181.379984][ T9438] CPU: 1 UID: 0 PID: 9438 Comm: test_bug2_remou Not tainted 7.4.0-next-20261229 #1 PREEMPT(full)
[  181.381922][ T9438] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[  181.383619][ T9438] RIP: 0010:run_len+0x23/0xd0
[  181.395140][ T9438] Call Trace:
[  181.395140][ T9438]  <TASK>
[  181.395140][ T9438]  attr_set_size_ex+0x14ff/0x3250
[  181.395140][ T9438]  ni_allocate_da_blocks_locked.part.0+0x25f/0x2d0
[  181.395140][ T9438]  ni_allocate_da_blocks+0xa5/0x110
[  181.395140][ T9438]  ntfs_file_release+0xfd/0x130
[  181.395140][ T9438]  __fput+0x3fe/0xb50
[  181.395140][ T9438]  fput_close_sync+0x10f/0x210
[  181.425210][ T9438]  filp_close_sync+0x76/0xa0
[  181.425210][ T9438]  __x64_sys_close+0x84/0x110
[  181.425210][ T9438]  do_syscall_64+0x112/0x740
[  181.425210][ T9438]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[  181.449119][ T9438]  </TASK>
[  181.462719][ T9438] Kernel panic - not syncing: Fatal exception

2. Missing ni_lock(ni) and unsynchronized ni->disable_delalloc in ntfs_fallocate()
==================================================================================

In fs/ntfs3/file.c:693-711, on the -ENOSPC fallback path under delalloc:

  if (err == -ENOSPC && sbi->options->delalloc) {
          down_write(&ni->file.run_lock);
          err = ni_allocate_da_blocks_locked(ni);
          up_write(&ni->file.run_lock);
          if (!err) {
                  ni->disable_delalloc = true;
                  err = attr_data_get_block(ni, vcn, cend - vcn,
                                            &lcn, &clen, &new, true,
                                            NULL, false);
                  ni->disable_delalloc = false;
          }
  }

ni_allocate_da_blocks() (fs/ntfs3/frecord.c:3299-3310) requires holding both
ni_lock(ni) and down_write(&ni->file.run_lock) before calling
ni_allocate_da_blocks_locked(), since the latter invokes
attr_data_get_block_locked() / attr_set_size_ex() to modify MFT records and
attribute lists. In ntfs_fallocate(), ni_lock(ni) is not held here, which
can race with paths that rely on ni_lock(ni) without inode_lock (such as
ntfs3_write_inode() or ntfs_file_release()). In addition, mutating the shared
ni->disable_delalloc field without locking can race with concurrent callers
and trigger issue #1 above.

Suggested fix direction
=======================

- In attr_set_size_ex(), ensure run_da points to &ni->file.run_da whenever
  use_da is true (regardless of sbi->options->delalloc / ni->disable_delalloc),
  and guard against NULL in run_len() or before calling it.
- In ntfs_fallocate(), call ni_allocate_da_blocks(ni) instead of taking only
  run_lock around ni_allocate_da_blocks_locked(ni), and consider passing
  disable_delalloc as a parameter rather than mutating a shared field on ni.

Best regards,
Yuyan Dang
