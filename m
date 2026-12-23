Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022451;
	b=Y39eKKsmKFp+37wNmv/MqXFJDsrLroKCT/Rj9Q/JhE7lQDx5Bjk75En1iWhmXMCcjwyS
	 Dnbx80M+4kfm4WQ8EEsCvu8TTPI/WgOkjWRp9HjXuVWGBzhsh3VDJunWtOeoHTm4/z2O0
	 E9br1/VRsFaL7ckiESfv3Vo0yKk/3t8UO+h2pYS4xoOnLzaAqp9gCy70r+xQ2Y3lrgb25
	 JBjaCn9S39gdOxpoS9xTyrTiWEHtptR/v7luLnShjJ29aFFSj5gQyyA1t1oD0XMBMt+yI
	 G3eRvdbx6wRTcx/krjPz6e4V6pOekk1/8QAJHCPXyQY3UyOhymHF8Rm14a4Hr9laVmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5+og+TnoXb7sBa1qlSPaJvx5xTy/VGtrevPMqabqrcI=;
	b=xPrgLCmfB4vhusbAd9uDnIGYxzcdGiwO88HYEq4Kn8FsEVfTa9dFZGPR9qy5odoJQqaJ
	 T+eRD9Wyvvcnd9UILk1qFvNeXGVCbAzj/fd5mz9MMlQSsSlDYJcDDup75U+a2q+RW8ckP
	 gEgXIpXpIVMYebn+GxTX7QEhDF8vK3ae+cuA0H7Vq0OUKcUpts5MJaGFM/0dIGMh5vVB1
	 1EfN1XqopFIILIGrki0Etxau7J6Jotf8X6F6ACfvbNtAOh8oL+2rjPlhiCDLKgG69CmCx
	 4CG6EJODhFAXrDJDhbyJqYrPSEMaAFKVu7yN/ZZjPTRP3UchK0IBuPMvsmApNN1R38w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NOi6n+Dt;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DF6606A31A
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 10:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71DF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NOi6n+Dt
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5602618c178so16034731cf.1
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 02:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022450; x=1798627250; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+og+TnoXb7sBa1qlSPaJvx5xTy/VGtrevPMqabqrcI=;
        b=NOi6n+DtYrUMHahymtF0SgYrKbtSbIWzjv4sXtsiDd0WZfFByttSGeNHW+25H/EDpw
         suWSX7Oaf2EQjQSQo5Nq1nfV68nBbZKkhlzgjgd7zgCYK+K2DpQkt+AoBZmty/dI9FNl
         JpZBuZYrXjmdrsLptKtzql7QaIwPKlwVfYY7BRtMv+p2W8lg0CcoLDkUIqpVkZoUdh3E
         vb6TFV0Snj+S5UCxk5Bp5jMzDprwJY2jCiLNNLvFlLI11K5Bn22KT02nRKlMgYZBuKZV
         FetSbayRIZkAaAG+Tof1wSAnx5RRbieJbeYARNKOE1ibIvdngGPu8ccbJg8QKMOzD6LD
         syvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022450; x=1798627250;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+og+TnoXb7sBa1qlSPaJvx5xTy/VGtrevPMqabqrcI=;
        b=yFOP8NgEB6yFXvQ0C2c/ezPsBu63ZOvTxb+ZqtqkaBFx5HLVx7EF4Ju0pmoEb4N9dv
         oF9CS3+CLtIYaRVOYHOkM1xVGBOyFS/n+VKoLpDQYoN6LJ9z0NZatwVgKeX38GA7YZHf
         a+rYjj4yjCwsOwV9YaXTT7CrffHAAeDxvG+xPEuS1d/i9iEbpUYuZSYzaZt5BR4SSVeB
         Ry6TnxMta+eEvHy13gaG44gcIToC8rUhNemk8TTGUF2g7+eTgRu6b6XH4F+FT6ASR67L
         2vFpwB5CWIyxotdobDxPLQCQlcFvd2JmN4R0R3nFpccPwiAXa9K1EOnrQCvwCmTRrsqZ
         zG2w==
X-Gm-Message-State: AB4q+uFxbHthszzrfhmrDagjuYQOqk9KKL/P5UmRVmWhqlN5KQOEsfCz
	VvIABOh8gNt9FvhimF9CSZpUyx8b6WRucp12m0VwTR06EmSmwnscTl06Ly/EADGD
X-Gm-Gg: AZFdTZfEztc4/e8+8o81ULtCbtDp/vE+s0aThJs/sDxGSgXedxm3ZQdJpYRDs6DtaHD
	oUrFVMnvK2hVTc1uBJI9BOairkrv+F5GSV1mdvZw+eA+IC5rzEFsnIj8/EF3e3SrtGBJXpidokw
	NtsmlbD2fREKpHGQJfTAm3NjkytTPN0f6nBcXmRCZn8sWq+vOMnfmaNCeA7Sps8TUAILWZ04B4z
	NSphDp3BHqo2JlXGT6eEEcSso8sXC4yOYCPWPVApBoDMaeCMA4emPAfxKiDGh/jPbTMaDWTgskG
	RMCQ5DHHW9mwqYGFdDVpc/H+VxPoGm8CvcXU2HqGJuu2s07TYklECXwC7Z+VA1vbhp5q/mlsPT6
	fAbx3ZS/dvBd6QoBH0xiaopsnHEYRQoSfRby1KXC6jST1lfsIiMGroUgdN105lLoludFGowP5LI
	pVIHvK7eAxRBmXks95yfDZS7pLvwG+066NZAGQDQ0AE0JTTrWyfCExo2JbehT6vzD8hhG75PSPb
	iYYCQZJax5bshmkm4ASb9Q4YWi6JQawrRnBTpYT9L5N/W4OZkVLzF7UIa3ON0PYLUlAIwsSQQW8
	LycWoqgq+A4kp8l9jbd3vZpL4VYd6mWrAsz3r93o2iCipIPNgLTMcuotfzMbH3kDcL9B4jT9aF4
	3PS2VC9D/J88ut0LhzFinREUQsYJ0qSmn0QwIbg2dNhcw9sp7UtQ3
X-Received: by 2002:a05:622a:452:b0:560:8740:3987 with SMTP id d75a77b69052e-5608f4fc78dmr89800741cf.40.1798022450352;
        Wed, 23 Dec 2026 02:40:50 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560a48b5af2sm9415221cf.28.2026.12.23.02.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:40:50 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	piyus@iiitd.ac.in
Subject: [PATCH] fs/ntfs3: take ni_lock to store a small write in the MFT record
Date: Wed, 23 Dec 2026 05:40:47 -0500
Message-ID: <20261223104047.88902-1-rich.varone271@gmail.com>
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

The contents of a small file or named stream are stored in the MFT
record. ntfs_iomap_end() looks up the attribute there and copies the new
bytes into it without ni_lock. If another task that holds the lock changes
the record meanwhile, the attribute can move and the copy uses a stale
position. The bytes can then land in another part of the record or outside
its buffer. A damaged record makes later calls on the file fail with EINVAL
or ENOENT. KASAN reports slab-out-of-bounds and use-after-free writes in
this copy, which is inlined in ntfs_iomap_next():

  BUG: KASAN: slab-out-of-bounds in ntfs_iomap_next+0x8b2/0xd30 [ntfs3]
  Call Trace:
   __asan_memcpy
   ntfs_iomap_next [ntfs3]
   iomap_iter
   iomap_file_buffered_write
   ntfs_file_write_iter [ntfs3]
   vfs_write

mi_write() also clears the dirty flag of the record after it has written
the record. If the copy happens in between, the new bytes stay in memory
until the record changes again.

Take the lock for the lookup and the copy, as the code before the
conversion to iomap did. The callers do not hold it, or they would
deadlock in ntfs_iomap_begin(), which takes and releases the same lock.

Also mark the inode dirty after the copy, as the old code did. iomap marks
it before it calls ntfs_iomap_end(). If the inode is written in between,
it is clean afterwards although the record with the new bytes is not
written. For a named stream the mark does not get the record written:
ni_write_inode() does nothing for the inode of a stream, and this patch
does not change that.

Claude, an AI assistant, found the problem while it tested another change,
and wrote the fix and this message.

Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
The patch applies to 204d9a62039b and to v7.3.10.

Tested on 204d9a62039b in QEMU on x86_64 with KASAN and lockdep. In a test
of 60 seconds KASAN reported this copy in 3 of 3 runs without the patch,
and there was no KASAN or lockdep report in 3 of 3 runs with it. The part
that writes to a small named stream ended in an error 232 times without
the patch and never with it.

The patch fixes only the unlocked copy in ntfs_iomap_end(). As without it,
some rename() and fsync() calls fail with EINVAL when the file itself is
written, large or small, and fsync() can return before a small write is on
the disk. A series for both, which also makes ni_write_inode() write the
record for a named stream, will follow on top of this patch.

Another test, which creates and deletes streams while others write to the
file, still fails: in 10 of 24 rounds with the patch and in 9 of 24
without it. In all of these but one, ntfs3 or ntfsck reported a damaged
MFT record or attribute. In that one round, with the patch, ntfs3 reported
an error in attr_set_size_ex(), which also came without the patch, marked
the volume dirty and refused the next mount.

KASAN, which reports once per boot of 8 rounds, reported a use-after-free
in 2 rounds with the patch and in none without it: one in mi_pack_runs()
and one in al_find_ex(). The patch does not change these functions. The
report in mi_pack_runs() also came without the patch in another test; the
one in al_find_ex() was seen only once.

With four posted patches by Piyus Kedia on top, all for stream inodes, 3
of 24 rounds failed. There was no damaged record or attribute and no KASAN
report, but a stream had wrong contents after a new mount, or clusters in
use were marked free in $Bitmap, or both. The four patches are:
<20261208011904.3084222-1-piyus@iiitd.ac.in>
<20261207170007.2894137-1-piyus@iiitd.ac.in>
<20261207143105.2695891-1-piyus@iiitd.ac.in>
<20261207170045.2895105-1-piyus@iiitd.ac.in>

A reproducer is available to the maintainers in private.

 fs/ntfs3/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d182dd..ba9fc0d9f0e0 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1101,16 +1101,19 @@ static int ntfs_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 			struct ATTRIB *attr;
 			struct mft_inode *mi;
 
+			ni_lock(ni);
 			attr = ni_find_attr(ni, NULL, NULL, ATTR_DATA,
 					    ni->file.ads.name, ni->file.ads.len,
 					    NULL, &mi);
 			if (!attr || attr->non_res) {
+				ni_unlock(ni);
 				err = -EINVAL;
 				goto out;
 			}
 
 			data_size = le32_to_cpu(attr->res.data_size);
 			if (!(pos < data_size && endbyte <= data_size)) {
+				ni_unlock(ni);
 				err = -EINVAL;
 				goto out;
 			}
@@ -1120,6 +1123,9 @@ static int ntfs_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 			       iomap_inline_data(iomap, pos), written);
 			mi->dirty = true;
 			ni->i_valid = data_size;
+			ni_unlock(ni);
+			/* iomap did it before the copy, fsync() may have cleared it. */
+			mark_inode_dirty(inode);
 		} else if (ni->i_valid < endbyte) {
 			ni->i_valid = endbyte;
 			mark_inode_dirty(inode);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

