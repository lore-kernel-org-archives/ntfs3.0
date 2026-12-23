Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024312;
	b=g6jOuyC7+ZyELRNZ2e4jDxr3SYyhAKhuLke0Iiptt02lng4ooKZRaAxEbRtLvaHh3nWG
	 0NndaYr5UsNS48oGbtVVQtVs2g0gyz8CDUR8NGaMwoOzfJahQP+WpuJhV/9cfwxgSPvPz
	 ZMvFXHXfMXReKe2ufmWDHYT4MwEaZDkO0toYeJ9sKQXX8iyAZhZy9rb3aPEFaPB/Be2Tk
	 bwOWf54NFEbchkgh88289pmOAx9amQT4ErvmtlQiJyCnPGcNh5iAMmagrc90uw/gXw1U6
	 eDm+3Vdvclnu52fqYtu6qeVv9/Gpphbmw2MatgInn5Aa8/jFIRRjzeR2ltzHD6BQwrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6NTsxpoiTzPGI4G/++xAIpfLp7mLWBi4JyQ7+ci3390=;
	b=uXShiDW7m8FtQUCEkCaduNVdGGhWB5lTAYRz3PgXspsMDnNLyM8wtayr5z1nOgHqZXqq
	 UGLi0MC+uUvB0a8if5Vt5N45TiaqiJgj9eksxBDy6RdON85TXk3vMYg/sCpjN1Rdzt3Q/
	 aK4l87+qzztErQaX2rhfVP5A5Nhu3iNV7v6HZnaT8xkT6NC1TZXimxuR8cG2aThm5M6zb
	 AvZpw0acERM992pZ04pe/iPAIe2EUIchm/dsiwUs1yBbzWVb860bUR+5duLMhlc6diRVu
	 69OHAehl372LFauMfcZHU76u++kcrMKwGKZ7uAcdu8YMWFIW/fq/BE4OZvHigmnHTqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffjNyvYP;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB33606A33D
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 11:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB33606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffjNyvYP
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56073d44e65so13364991cf.3
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 03:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024311; x=1798629111; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6NTsxpoiTzPGI4G/++xAIpfLp7mLWBi4JyQ7+ci3390=;
        b=ffjNyvYPIaiCbEAE7xUCXawBPjwqg6AjJmBECcOAsC/dM0A9moRGhcKINM3x9V/YEf
         U5VmgiR4ArZmfS2ULGP0xugMcbk7LbefeyXsAbCtP0R4VD4WdrYrBCTFZs1uoWYqaUn3
         PJswD1cIclAHDdpGqne+j8yI2PYHjK28zY/jwQBV51CdPGUTS+ABlkSRFjEyxyJ3k2lN
         6QXI7QcwIhHCh9NB6GDDViTLiYAfeacQOr+pZGWISU3/lxUob6BrNqt+onHK9KJv+Jv0
         WBbxTcfxWmXXDrBE+rvAkauaaMnPuqm+3gITTeWj6UmSobazupABaLdTXW0XfhIuMUDO
         GIWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024311; x=1798629111;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6NTsxpoiTzPGI4G/++xAIpfLp7mLWBi4JyQ7+ci3390=;
        b=aHQ1L0ww2nRPNAHl1KoCUc/YKMPUlveC9pH/XPL610oSovTvXeeUuZwkLI7ijjeAzx
         ovQ2i5NF1Rz+xOery85MnzbIAOcy+lKYM4rp+NXj1aftq7UizoGeHEO0gwQkWIcZBWvb
         IOeyew8sKcX47eJrKWorxqc3yIEvG9B1Sj5UW5z71TI+oVwyL2Nb39c7elMHTLwYY3v5
         umZYFu3zNU3Ly8APjzvvnUpv5MnSkdq/EDCn5KUfeT8IKMg5gu+4xlfvrucjzq9o6M9n
         p64waYsC3M32zI/lezhWGYFI9yrhRh5DfmQPstJkySBD3KjYl25R1zMPYjcgQiSmNCYp
         dUoA==
X-Gm-Message-State: AB4q+uHgLg/2tHNh0WA1dt7POJtqEpyGrxmn5CqM+fWsEChADrYSD6Zj
	vsBCtAE2OzqrqgO0Ce0c1d90V284d4G/7Z2YERIGqWhHf27C84zmPkRY
X-Gm-Gg: AZFdTZc9qC5W+11dp3YoO4p92pZ9nqZRBTRoGxlOmmh20KtFvLztULIc+c2KIzo6KcC
	/Abdv0TcvtF6/QJsSPCc+etEX0dtE8NsAZhYCqOyGB5w/brW2EZGBYiDpzj0yz48RlyfOTn4Y6A
	jZ1mAnX/toRWMkcSD1SQiv0gQoIs1or4EMwtqMWH/tLfFigM0CEPELKCBizKAvqU2VI7yPfY697
	fnw7I1bjNJfN74PFbZeMNYKOTq/2AmQADG9pSGxlwliMDn2WOS24N/JLOlbX++0YTSmVM8M0qz1
	5QnAJ6WhtNL+GzDVWR/5KN2RDPUglL8DPPBAGJZaabDuhAQfu4vWWODmmneOW61MxJSzdnafm2t
	hUKW78I49LOF5k7LAZjHe+6mSX9y20BDAereZw5/uuT/+cVNZxxL/JWX8lFy+WsEY97WYZ55RN1
	6XqR3axIuKIcFSorePb/SUJkL6ABXzt3w9DFzPnbeNP8MdEj4i472ImxU2HnevaP5/a9SpzIgI5
	UJshThA8AeWn13s2DixXiF6P3GyV2bHIsUhZrchjEWEXj12NPXcf1uVV6WiLeTn7xySNAIstEUp
	IxfeC8ROInuQAXRuNoi7nNMzGLCUwcxfdXpdjZB/Ko5fcFnsVHRHkhfJekD1OPhEUlUgrVgwmet
	DjewvUAoiti6ZIO67lgiAKx+soR/cyvigDdMGlDmuiQ2O3QSy67IC
X-Received: by 2002:a05:622a:38a:b0:55d:846e:5bf5 with SMTP id d75a77b69052e-5608f478b00mr91020571cf.38.1798024310905;
        Wed, 23 Dec 2026 03:11:50 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm113461121cf.24.2026.12.23.03.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:11:50 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>
Subject: [PATCH 0/5] fs/ntfs3: keep the changes of named streams, fix fsync()
Date: Wed, 23 Dec 2026 06:11:38 -0500
Message-ID: <20261223111144.998658-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A named stream (file:stream) can lose changes on ntfs3, also after
fsync(). Patch 5 fixes that. The other four fix faults that stand in its
way or that the tests showed. Patches 3 and 4 also fix fsync() and
rename() for ordinary files.

1. Compare the name of every attribute list entry. When a stream has so
   many fragments that it is spread over several MFT records, ntfs3 can
   take a part of it for another stream with a name of the same length.
   The file and all its streams can then not be written any more.
2. Keep the entries of an attribute list in order. A new stream could be
   put between two parts of such a spread stream, and later changes of
   the spread stream failed.
3. Wait for ni_lock when fsync() writes an inode. Until now fsync()
   reported success without writing when another task held the lock.
4. Take ni_lock to read the parents of a file in fsync(). Without it a
   rename at the same time can end in EINVAL and a dirty volume.
5. Write the MFT record when a named stream changes. A new size, a new
   cluster map or the contents of a small stream stayed in memory only,
   unless something else wrote the record of the file.

Please keep patch 3 before patches 4 and 5. These two make fsync() take
the lock more often, so without patch 3 it would skip the write more
often, also for ordinary files.

Claude, an AI assistant, found the problems, wrote the patches and the
tests, ran the tests and wrote this text.

Needed with this series
The series applies to mainline 204d9a62039b and to the ntfs3 master
branch (6ad211033e3e), in both cases on top of two patches that are not
merged yet. It was built and tested on the first one only, and only
together with the two patches, so please apply them first:
- "ntfs3: mark the base inode dirty after ADS unlink" from Shawn Shao:
  https://lore.kernel.org/r/20261208123016.2067982-1-shawnq1@163.com
  Without it a deleted stream is back after the next mount. It has no
  "Cc: stable", but stable kernels that take this series need it too.
- "fs/ntfs3: take ni_lock to store a small write in the MFT record", sent
  on its own before this series:
  https://lore.kernel.org/r/20261223104047.88902-1-rich.varone271@gmail.com
  Without it a small write can damage the MFT record or be missing after
  fsync().

Other patches on the list
- Kamil Chojnowski posted a fix for the fault of patch 4 first:
  "fs/ntfs3: walk $FILE_NAME under ni_lock in ni_write_parents()"
  https://lore.kernel.org/r/20261030-ntfs3-resident-fixes-v1-5-7b6c857d4330@diath.net
  Only one of the two is needed, and the tests in the table pass with
  either one. Patch 4 also opens the parent directories while it holds the
  lock. If the lock is dropped first and the file is moved and its old
  directory removed just then, ntfs_iget5() can fail and mark a healthy
  volume as dirty. This is from reading the code, not from a test.
- Piyus Kedia posted four fixes for several processes that use one file
  and its streams at the same time. The series does not depend on them,
  but they should go in as well:
  "fs/ntfs3: hold the base inode's lock while setting up a stream inode"
  https://lore.kernel.org/r/20261208011904.3084222-1-piyus@iiitd.ac.in
  "fs/ntfs3: do not free the base inode's attribute list with a stream"
  https://lore.kernel.org/r/20261207170045.2895105-1-piyus@iiitd.ac.in
  "fs/ntfs3: do not return a stream inode from a base inode lookup"
  https://lore.kernel.org/r/20261207170007.2894137-1-piyus@iiitd.ac.in
  "fs/ntfs3: free the stream name only in ntfs_free_inode()"
  https://lore.kernel.org/r/20261207143105.2695891-1-piyus@iiitd.ac.in
  The second one matters for a single process too: without it, looking up
  a stream that does not exist frees the attribute list of the file in
  memory, and according to their mail its other streams can be lost.
  Henry Martin posted another fix for that fault earlier, and only one of
  the two is needed:
  "fs/ntfs3: fix UAF in al_destroy() on stream inode eviction"
  https://lore.kernel.org/r/20261027151615.971171-1-bsdhenrymartin@gmail.com

Tests
x86-64 virtual machine with KASAN and lockdep, on 204d9a62039b. "Before"
is the tree with the two patches named first, "after" has this series on
top, "+ Kedia" also has the four patches from Piyus Kedia. The numbers are
failed checks in one run: calls or mounts that failed, wrong contents
after a new mount, fsync() calls that returned too early, and errors from
ntfsck or in the kernel log. "Power cut" is a copy of the virtual disk,
taken right after fsync().

                                               before  after  + Kedia
  change, delete, fsync(), sync, unmount,
  power cut                                        61      0        0
  the same for a stream in several MFT records     24      0        0
  a stream beside other data in several records    47      0        0
  append; write and fsync() by two processes       39      0        0
  fsync() beside rename or other fsync() calls      6      0        0
  mmap, truncate and write by one process          26      0        0

Not in the table: the test with several writers, which can still fail,
and two faults that ntfsck reports with and without the series. They are
in the list below.

Sums of 4 runs each: fsync() of an ordinary file beside renames returned
too early in 17341 of 39557 calls, with the series in 0 of 48873. fsync()
of a stream, beside renames or other fsync() calls, did so in all 392186
calls, with the series in 0 of 251629.
Sums of 3 runs each: rename() beside writes failed with EINVAL in 352 of
344275 calls, on a tree without the patch from Shawn Shao, and with the
series in 0 of 197669. The load was not the same, so the numbers of calls
do not show the speed.

Patch 3 makes fsync() wait for a lock. To look for a deadlock, renames ran
for 20 seconds beside writes, fsync(), fdatasync() and sync on a mount
with dirsync. No process hung, and lockdep had no report.

Reproducers are available to the maintainers in private.

Not fixed by this series
- When a stream is made and deleted again and again while other processes
  write to the file, a write can still fail with EINVAL, the MFT record of
  the file can be damaged, clusters in use can be marked free in $Bitmap,
  or the volume is marked dirty and the next mount can be refused. The
  test for this failed in 4 of 13 runs before the series, in 2 of 13 with
  it, and in 6 of 13 with an earlier form of it that differs only by a
  limit in patch 4. These are too few runs to say whether the series
  changes how often it happens. The likely cause: opening a stream works
  on the MFT record without the lock of the file. With the patches from
  Piyus Kedia on top it was 0 of 9. They may not cure all of it: with them,
  but without this series, 3 of the 24 short rounds in the small-write mail
  still failed, with wrong contents after a new mount or clusters in use
  marked free.
- With several writers and no stream deleted, writes failed with EINVAL in
  2 of 13 runs before the series, both with a use-after-free in
  mi_pack_runs(), and in 1 of 26 runs with it, counting the earlier form
  as well, without a KASAN report. ntfs3 reported a damaged MFT record in
  all three. The cause is not proven.
- The clusters of a deleted stream are not freed.
- A file or stream that is cut to 0 bytes keeps its old cluster map. Two
  patches from Showta Ishizaki fix that:
  https://lore.kernel.org/r/20261223-ntfs3-03-0-v2@snowrabbit.org
- With dirsync, rename() returns before the directory is written, because
  ntfs_sync_inode() only tries to take the lock that ntfs_rename() holds.
  This is from reading the code, not from a test.
- An attribute list that an older version left out of order is not sorted
  again. Making a stream in it shorter can still fail, and a stream whose
  parts are in the wrong order still cannot be read.

Not tested: a real power failure, compressed streams, export over NFS, and
other architectures (32-bit x86 was only built). Patches 1 to 4 were built
one by one, but the tests ran on the whole series.

Richard Varone (5):
  fs/ntfs3: compare the name of every attribute list entry
  fs/ntfs3: keep the entries of an attribute list in order
  fs/ntfs3: wait for ni_lock when fsync() writes an inode
  fs/ntfs3: take ni_lock to read the parents of a file in fsync()
  fs/ntfs3: write the MFT record when a named stream changes

 fs/ntfs3/attrlist.c |  59 ++++++++++++--------------
 fs/ntfs3/file.c     |   5 ++-
 fs/ntfs3/frecord.c  | 101 ++++++++++++++++++++++++++++++++++++++------
 fs/ntfs3/fsntfs.c   |   2 +-
 fs/ntfs3/inode.c    |   7 ++-
 fs/ntfs3/ntfs_fs.h  |   6 ++-
 fs/ntfs3/super.c    |   1 -
 7 files changed, 129 insertions(+), 52 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
prerequisite-patch-id: c46e1d65d160cb5e27010b597317e60f12430096
prerequisite-patch-id: 9cb636fac1bffbc18e3312d2dd4e08bb16b929fc
-- 
2.56.1

