Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588752;
	b=uYyHrjMfPAcNCp9cd6B54/SbX1eB0AUhmx5BTrZAR2GBpK3GNBVM/m28W5vH8szRtvZw
	 g98eG1DI47YteckSxDaCxIwWKgHYT8btzviDX5CcbOlCN2CO4ghUHEjSJ1BXq1eOtLAiW
	 sA6AVOUaH2zietj95XAar4vChJZKCwR5zCHuswidaAA+qdPFu24jlOt3D+r9wUtbWd+R5
	 8gueCgvD8KqfRzdVzhkQfswowXzWpAIbHx1YiYyzNIzg3qJrtwSNJ7nb5oA2ct669FR/5
	 Euw7Tkhfuxioz7E3LM9z273rBcjb0EaQKeMIrGGI6wS8nBcg73dv5EB+t7QLnCFRuKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
	b=imsoTaQgReBiEzVi804gq7lcUJjUnxynYL4w8fVmjgxW0JDrYBeHTT+/CeYVYB2O79hR
	 Kq0AEmN4V0TKWzQOSpXLrg3SuiIyWdPIQdAz7w+K1ANZcLt/K9da+O4cCIGhy1floMeot
	 z+NkeiPpIBMZQn02/afljiQrEgF8oFST915Bi9uN+OE1w2oXm3XL9z+CFmYavjqwbE1lh
	 Ug6K62BtSbWSKgA4CaAnRoiNRDFTbjgN2kwJk7SXrFvV6Rs+cpnCbwInEAhcwVxoXn9cq
	 of7XLo3lE3VKwI5FOsR2evbdX9DmjpJ9OAssePbDh5RgnM4JseHD6l3y2FkbQ+Ui6hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4QG23xX;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6036D606A336
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6036D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4QG23xX
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce3c73bb1c3so170205a12.2
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588752; x=1798193552; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
        b=T4QG23xXegjFZrccA/gRu79aXPY9h6csMS9CHJLBa7/xBVLaMTcdLyezHaHzngPAc7
         0nFBwBCROY28mTMmIwONn6d4pkoR0YL4iOtRxrW9R0Rs2f4hlLh7nV7aSCBiVauvFen2
         VbHNtlrLGCut11bHossa4YgzYiszqiC5mlVRP7vyD7xlJ5OblAm24yvPzunsGKAIXugq
         F4dt09cnHyr3hf91l9nYvaPWynGPS/m9jWFoASCfzG1jxI8gpUPiU41dfhgQJmMriJmT
         K9/uQbRVkplFJJ0VCIZBUC4ubDQjFBmwz+WcQC3vhjEzb3zTOC+rIXFkfAXfBMC5hYGr
         2pEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588752; x=1798193552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
        b=HlEaQ7hOaoGK0lCwhEulaM5WNOSCQoAmcx8+CQkRi6c7YfwRpiTActS/DRJzFUY0RM
         qhL/pqENz8bCR7ki3yQZ8ekM6qICLb8ueuw36Au8uTyEqg4QyfwE5J0S3KYac7qOl7mr
         lJpqny31dIb3jyGq8XgKwTMYzoiVbfvi6rB/odhck/jvV55Weg5jGtu3kQIiUQPOjsw7
         uQ+7BgNR3jwz5MsZsaWKCvtg36PChXV/IwjRoyBhb4O66NZMc/HYWySmVr4geIGS0puJ
         uvI2S2l/yjGOpgfobeFMEi/BiRQeUfTjAX9RJNeHHjCj46ptqM+TAfxyDi8h+A7h6Neh
         ChrQ==
X-Forwarded-Encrypted: i=1; AL+hErHRUV7k4kaujhxDLpysFqFrChovWnSr8BsAFwvOdUt22rtDoLuYR8Ny4weZCDJVINXewVgD2Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGOGu9wtYYdjvGxzB4zHeuXXZwj2x9oyMIXsW1B13hZ0USbCw7X
	ISPbLhQFdvkhYhUz/s3lzgjobn7gJeWAwl3nW3PHrczVzyM/dSouCPNN
X-Gm-Gg: AZFdTZfaLrmQVtTGWF4v0upM61XiuGFJwgFv984sJeXZ4XO+EqsmJlkDFEy8aqriNAp
	KBAP/eFH5P/tSC3BnGnL6baGvcazlKOWVrStbY5p3VnEctvqddHyXlrdjXSQIErGoIhHMtuKW2M
	WfcpDgsSp70gZp6jXxiN2YC6SFSAIS1ZLSLWQ2eBkRykL9W7abE7qY9sz230xA2CMRa5w89CWIt
	cfNsfQrBHuon5505Pyhywf0i7SVkDJV5PRrPB7rTJ1UAGAXMpdjUOnC6OzhOH5mJsAFGC1pHB5H
	I+CVwrT0QZQhDV+pxBsoXU+2V954J9c6PJzcfZUau55H2y3ShMJ40STrJtER1+oLW5eHCrX2eLj
	/qdmkbAzVViJZ+ovu+nmXW7sGyWJlJxUTB1wSOBHY1/zku7skGlQikFCdBPjIfyqKPy3lw189tl
	P7fsSnQO8Xpvcm5/oyjK36fsVYtT4HrjyPyW5txfS/Au1QCy23bwIGREDTF9El1GKD7k/RT793R
	SvwYdLraQgcI3hUSsNja9i1f5mKwNiKroTk78K9oHGet4GDP85sSYMJBTxVkLeW4L8QNWQ1Rey6
	sqvtWxh6L7T6yUjDNUnqqPlutPQgfCCHcD/VCDr0JXIetQZfMzvun1gNZuODhzGPw1r5QtRdNS8
	duvdooVYSY/tqjuLM37li6X4hkt6BH+WH7CoHTQs=
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr6794320a91.2.1797588751647;
        Fri, 18 Dec 2026 02:12:31 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:12:31 -0800 (PST)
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
Subject: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Date: Fri, 18 Dec 2026 18:11:52 +0800
Message-ID: <20261218101202.241119-2-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

Kernel users that do direct I/O to a file need its alignment: loop and
zloop set their dma_alignment from it, and the NVMe target needs it to
use direct I/O only for commands that meet it.  Only a few file systems
report STATX_DIOALIGN, so loop and zloop fall back to the limits of
sb->s_bdev for the others.

Add a helper that reports the alignment for a file system that does
direct I/O straight to the block device it is mounted on.
iomap_dio_rw() needs memory aligned to the DMA alignment of the device,
and file offsets and lengths aligned to its logical block size.
__blockdev_direct_IO(), which file systems call from ->direct_IO, also
checks memory against the logical block size, so report that for files
with ->direct_IO.

Suggested-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/stat.c          | 30 ++++++++++++++++++++++++++++++
 include/linux/fs.h |  2 ++
 2 files changed, 32 insertions(+)

diff --git a/fs/stat.c b/fs/stat.c
index 8662eac8375e..4427b3967ace 100644
--- a/fs/stat.c
+++ b/fs/stat.c
@@ -165,6 +165,36 @@ void generic_fill_statx_atomic_writes(struct kstat *stat,
 }
 EXPORT_SYMBOL_GPL(generic_fill_statx_atomic_writes);
 
+/**
+ * generic_fill_statx_dioalign - Fill in the direct I/O alignment of a file
+ * @inode:		Inode of the file
+ * @stat:		Where to fill in the alignment
+ * @request_mask:	STATX_xxx flags requested
+ *
+ * Fill in STATX_DIOALIGN for a regular file on a file system that does direct
+ * I/O straight to the block device it is mounted on, with no constraints of
+ * its own.  iomap_dio_rw() needs memory aligned to the DMA alignment of the
+ * device, and file offsets and lengths aligned to its logical block size.
+ * File systems that do direct I/O through ->direct_IO use
+ * __blockdev_direct_IO(), which needs the logical block size for memory too.
+ */
+void generic_fill_statx_dioalign(struct inode *inode, struct kstat *stat,
+				 u32 request_mask)
+{
+	struct block_device *bdev = inode->i_sb->s_bdev;
+
+	if (!(request_mask & STATX_DIOALIGN) || !S_ISREG(inode->i_mode))
+		return;
+
+	stat->result_mask |= STATX_DIOALIGN;
+	stat->dio_offset_align = bdev_logical_block_size(bdev);
+	stat->dio_mem_align = bdev_dma_alignment(bdev) + 1;
+	if (inode->i_mapping->a_ops->direct_IO)
+		stat->dio_mem_align = max(stat->dio_mem_align,
+					  stat->dio_offset_align);
+}
+EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
+
 /**
  * vfs_getattr_nosec - getattr without security checks
  * @path: file to get attributes from
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..7dbffcabc963 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -3224,6 +3224,8 @@ void generic_fill_statx_atomic_writes(struct kstat *stat,
 				      unsigned int unit_min,
 				      unsigned int unit_max,
 				      unsigned int unit_max_opt);
+void generic_fill_statx_dioalign(struct inode *inode, struct kstat *stat,
+				 u32 request_mask);
 extern int vfs_getattr_nosec(const struct path *, struct kstat *, u32, unsigned int);
 extern int vfs_getattr(const struct path *, struct kstat *, u32, unsigned int);
 void __inode_add_bytes(struct inode *inode, loff_t bytes);
-- 
2.53.0

