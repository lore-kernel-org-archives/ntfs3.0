Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677734;
	b=RDZ/fHeBiKTXmOm/tbxJCS7/CgGi2IiOpj3xpNs7HHZAiCBZ6nrxf5DWm90xP6810pMF
	 LxuXC6NCTXi4s3LRh00omwBogsJ0T3AodSrVqmoIhonA/UYkr0iaiZDWTO11hRWViLQf7
	 uLcdxp7Xh27P/RQWD5mlnHZOUXA5IP8jPpqXaybKBXexvyy14A7eHs3jkiA4XxMVGsilN
	 9L9K98tlvOxwkj4KG/MU53NUIJSr4/XO3wFiVPQZ6j/LKlWdWgAQRTHMgBCy1H/pHbjJ0
	 Xmm8TztFnDafzIZ+2Im4ww3gd5zDUvwgzN8dzBsNwkbxNj6RxclbIuAfaYMh7UMRAig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2DBN1N1foo5F7X+4DR10/FpKZOu9k6oRn/amglqjHbc=;
	b=4Xkupr/Mi34y2Ul9LxCHsStcfK6fpsU8M2A/YdXme9DcnzGw/MyBTLly5T54/QMEPV6M
	 8+bCuTpyp26K+TNWnpv33Kmiz2ot3to+1cOWmCcsWaEh41vKM7eHKX1kkVbAnOpBc6nla
	 W5DvAN0f0xXKrL16qzb9UpipLPF4yVMbFyQWmP+GezPvqtw8fQg7xXsfgB6ugJECKgRUi
	 TgeeJaU8fJTBaUxTQJ+bEHuSv4EkH1teC7Vg7CsiaTD2l0kcRKpbsuaRdRops9zL7Uvkp
	 sfBjIHTitB1n/ndYjNMF2tKgT+aozG0dxC1c3Qh9MM54chjvLqVXoW/hjTrJlp/DQFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4Bh0btk;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD29C606A31F
	for <ntfs3@lists.linux.dev>; Thu, 31 Dec 2026 00:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD29C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4Bh0btk
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-926505c05cbso62281056d6.3
        for <ntfs3@lists.linux.dev>; Wed, 30 Dec 2026 16:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677733; x=1799282533; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2DBN1N1foo5F7X+4DR10/FpKZOu9k6oRn/amglqjHbc=;
        b=r4Bh0btkjTGpyW4bgdEMBO+j6AtHOO+aIXsBHk/aiFgnaoTOq2RFAnlogiLhNjJvCJ
         xyUVGUU0wcHzf+8H+7eqMdcLkjHbdC0Z2OcXPyaHlbvE170dPGcoRc9WIOhNkWopH02s
         4CyMJwNEbKfyC+IwHe7GEDvfp+3y1iewZDJz8xGlSs29znqjEHQBsQEAQ/HvD7nAMGcz
         FHEcGll/N86D+lP7LAzV/BWJnDB3mHA/Co5EO6kURysT5nMmPwz7bRpuIQuPq4m7TVWg
         fL0bK+ehf2gg6xOoTZ1B96BI7++mxyMJ4wEU6bx1fir5zf2r/yyjjJz/SrgzIKBN67Bk
         P/Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677733; x=1799282533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2DBN1N1foo5F7X+4DR10/FpKZOu9k6oRn/amglqjHbc=;
        b=D/poZ3RHIsqFRyJF+JeHevJ3dqrp4hj+yv7JNMEmZ5k9/+qLx2kC+pV+P7ij5Jxv96
         x+jCiJh+/OMuhe9LZ/ErlrJQ7QvroF4ktwiHHM504w/iJsKOMecew1B22JwWckDLtWXm
         eN91FlMHDEYhdvk+8qFRSrPlltc+HBRDSAC85h1ejDAunCC/m3j/16swgMEWNqkK6C47
         NMdMRwCWa0dPcjl/JTGRKeJILZijysZyrWgHh0+nLLBGN5GUnZu0GsAP62EFZ4ZEA/1y
         A9YSj5CLiALcIPLMQkl9mWqvDLusXR/WGvjlhfE+JiIzlsK+ZEr/sf+4yWn4bvNeyapR
         e/hw==
X-Gm-Message-State: AB4q+uGeIP0GOZYIHfeQ1e+b6DtneixPZssTir7gPHaP6q/b64DA23D0
	kqRwQFpc0TOyJNMYbx6OxpK7YXGY3VXlsocB128JYC2mreDjFZDAK50L
X-Gm-Gg: AZFdTZexDO6kYojwQ1K3x2Q2c89HIgmte6FHjdLhswkjvOrZkoQTqKPpQH398R/bI4D
	JmAHdxxgSNcYv3+ISvoLh50TN3s5+4uAy36uLLpKYWomvKOisP7+c5b0xmg6Rf+TQvqbMqbgvCd
	59+OY73mgl3ISOTnsOidloqezgBTLhD2RrLFwdEgCLgGtBIzcDd/NaukqC0stqYFPzaNyeRYChn
	D6A4PsQ19QuAYlN0DgSNuJYSmcd9o5syoiRLwmCS5zCt0iU6G2ApGk9A/+OK8sz3ffh8KiLy9UJ
	uSIIcK2YRRhW1ad2X1pB2/uy4hxyT3YbjKSfRJNpj8J+wYO9qrEqAdMl/8kmZtqwnDVRMiIvdVP
	N3ByQTuaT3NeGDJMILe36aqTnezWRk57uL72Ncldqb+zeVOxtEKJm8ONBdADYAPFPjdopzIno5I
	Ckl0XsTZQv8LDEvDoNCEONc2ctI8hK4H1wA9bh/SXxM60bZMDUHote2CcEUXo7ZDGJAtbTnWmLx
	nUvOmCTLqwlltXJcz7H09U5pnVW9uMVJtRmVmtQV5I0Muh1Q5+hXHPrJMAelvwypsvx09o/Mo/s
	/LBUutQNHYCsYF5JvdfVAeffordLcU7hkN12WPRwIZsLCYAPXsbO+i9o55TjXbLxafF2CV22DVI
	inisFqfCq8AX8mfDoYIkGNAaWL9hibc5Zf0MZDzlKSxBYyDVAMNtp2y6YnivT1To/46K7Djt05o
	UiEzYaGng1fOTPDqlddNmhjk55R2V4zWo=
X-Received: by 2002:a05:6214:4585:b0:924:8d59:29e2 with SMTP id 6a1803df08f44-9249fdaca70mr406138976d6.35.1798677732697;
        Wed, 30 Dec 2026 16:42:12 -0800 (PST)
Received: from battlestation (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm250241706d6.23.2026.12.30.16.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:42:12 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Haru Yang <haru@ten.jp>
Subject: [PATCH v2 0/4] fs/ntfs3: fix small writes, attribute list order and fsync()
Date: Wed, 30 Dec 2026 19:42:05 -0500
Message-ID: <20261231004209.2537616-1-rich.varone271@gmail.com>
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

Please apply these four patches to ntfs3 master (1d02cfd37283), in this
order. No other patch is needed first. They fix:
1. A small write is copied into the MFT record without ni_lock. Beside a
   rename it can land outside the record. I sent this patch alone before.
2. With a very fragmented named stream, adding or using another stream can
   damage the list of its parts, or make the file and the next mount fail.
3. fsync() returns 0 without writing when another task holds ni_lock.
4. fsync() reads the parents of a file without ni_lock. Beside a rename
   this can end in EINVAL and a dirty volume.
1, 3 and 4 concern ordinary files. 2 was seen with named streams, which
programs can open only since 7.3, and on master only with -o ads.

Changes since version 1 [1], none in the code: 1 is added, because fsync()
can still miss a small write without it. 2 joins the old patches 1 and 2,
because each alone does harm. The old patch 5 is left out: Showta Ishizaki
found that it can show data of a deleted file after a crash. A corrected
one is not ready, so changes of a stream can still be lost, even after
fsync(), as before. Thanks to Showta for testing version 1 and for
offering to test this one.

Kamil Chojnowski's patch [2] was posted first and fixes what 4 fixes. Take
only one; Kamil's also applies after 1 to 3. From reading the code, 4 also
covers a directory that is removed just then. Haru Yang's patch [3] fixes
another fault and is needed too. This series applies unchanged after it;
the reverse needs a 3-way merge. Shawn Shao's patch and Piyus Kedia's four
from version 1's letter are still wanted. The other faults listed in that
letter are not fixed.

Tested in an x86-64 VM, -o ads, KASAN, lockdep; master -> all four patches:
1. KASAN reports in 3 of 12 runs -> 0. Errors of rename() or fsync() beside
   100-byte stream writes in 30 s: 167 in 362742 renames -> 0 in 190862.
2. 26 checks fail -> pass. 31 others fail with all four, because changes of
   a stream are lost: 29 of them fail on master too, 2 cannot run there.
3. fsync() and fdatasync() of a file, beside writes and fsync() of its
   stream, returned too early: 197 of 273429 calls -> 0 of 253528. For the
   stream itself they still do in almost every call, as before.
4. As 1, but 60 s, and 100-byte and 8 KiB writes to the file: 507 in
   406768 -> 0 in 464861, with 35 % fewer fsync() calls. In 1 there were
   47 % fewer renames, because on master the KASAN report turns lockdep
   off, which makes it faster (debug kernels, no speed test).
Not tested: a real power failure, failed allocations, linux-next, NFS
export, compressed streams, other architectures (i386 only built).
In crash tests where only the old patch 5 showed data of a deleted file,
these four show none. But a crash during writes can still leave old data
in a file. That is a separate fault, which this series does not address:
Haru saw it with and without Haru's patches. As 3 writes the MFT record
more often, it may be more likely (not measured).

Reproducers are available to the maintainers in private. Claude, an AI
assistant, found the problems, wrote the patches, the tests and this text,
and ran the tests.

[1] https://lore.kernel.org/r/20261223111144.998658-1-rich.varone271@gmail.com
[2] https://lore.kernel.org/r/20261030-ntfs3-resident-fixes-v1-5-7b6c857d4330@diath.net
[3] https://lore.kernel.org/r/20261228045304.36608-2-haru@ten.jp

Richard Varone (4):
  fs/ntfs3: take ni_lock to store a small write in the MFT record
  fs/ntfs3: compare the names of all attribute list entries
  fs/ntfs3: wait for ni_lock when fsync() writes an inode
  fs/ntfs3: take ni_lock to read the parents of a file in fsync()

 fs/ntfs3/attrlist.c | 59 +++++++++++++++++++++-----------------------
 fs/ntfs3/file.c     |  3 ++-
 fs/ntfs3/frecord.c  | 60 +++++++++++++++++++++++++++++++++++++--------
 fs/ntfs3/fsntfs.c   |  2 +-
 fs/ntfs3/inode.c    |  9 ++++++-
 fs/ntfs3/ntfs_fs.h  |  6 +++--
 fs/ntfs3/super.c    |  1 -
 7 files changed, 93 insertions(+), 47 deletions(-)


base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
-- 
2.56.1

