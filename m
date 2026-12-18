Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589015;
	b=CfwLWG/Nbxjdggjwaa/hOdc839XfkvIimZggff1CQYCVxMXuWWMZK+ZouVajn/4vyK79
	 a7DuvDuX4SKXhExZS0O8W+zOELR4OcOTjTwY7dJIkTJmsbpefZIXeZ3GeNenw7gdvZxTW
	 JBo9fro+ek4qBcT4K+tDh0HRrWwai27AokrPKZPFN87bWVQCfs5P3gBu5bMvRPW+XBKyn
	 c+I30JOpcWzYZ/TPLaG8m4f9mQJFpWjKKYaTxO+ghtBWonNQie+oK5fqvr4DeVcsaPOxu
	 nROs9LnJ/pdpkNRalKjWOdcs3mJQZmPB7WOGWH7pxN041tUipkpJgGWGIYIwlta0zXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
	b=14m5si5NzvPTRFkdEJi9FbhkSIT/AFE6+Bd7Ig+v1Sd/6mJwk1cLxcF8OTbUtRmeR6dn
	 X52BvJjL4RyV+CsVWfJssD0lZ4QWJwiFUs1kTiZvU3tJsmjmv6tZACcGe35WjWH+7YuhM
	 i4ml2x1YV9M0iVegiBYOdw8qnyC92JSVTTdh3n6jrVgNJM7bozl1KC2UB4CDz4pWFIXdY
	 A99XQssgQK5QbWIR/5+WF51eTZ91wVpePxQFnVUFNSDqJONs9HQPJwHwHCU3mDipbR01F
	 IQ2lMrhXs522vaqcxs6LYokwKl9fQuI0wwEnHf+l8KnKn4ffaPDxvDwTxwGKEsaMyTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+hVJ+te;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C77606A691
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C77606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+hVJ+te
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f45de3b78eso3720725ad.2
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589015; x=1798193815; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=f+hVJ+teVHZHqTvunrw7ttZWUBn48kPRbHTrL5NKPZIUWMVPdfEkch1TUjydYNoogX
         TugSuPK9YxCaVPZHE6BygHwx7WTK9mGY9UcfBI6mlOsigvhxnEwPHEwItGzEYAEoLnp8
         wf8SrVyIVZ05xdSO84hUgt3LWEvZPR3PHLC1SomQahcYSD+/C0g2HI6OnQkmL3D4bT2e
         VKnUAjDcu61HHhzGqRm+UeAT5Vc3Q7ACf8Q2lmffO7VA/pj+wHXyHw8HpzgpiPpMymdD
         7a14TZcukQMG+HvlBzms+40cW2J/x2ahNR990cnXUQIerPw527H1y8btZXhVyOcUlYXJ
         pHBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589015; x=1798193815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=AZ4uYQgWshLsgk06V2stPBF5Vt11Heg1XiP0bkh0Q5I6V/hn5LC6FAc+joG37SqDnm
         rPkD7yUw7NOInhyUcNk5pHwc4u24VCdTcZiROxlXEROu4ymLUYkPRUKYV2azd+ZtXYkE
         qzRBJRI0i9HMuLdWgPfh3XeG0G6u+iF5fbC5tMAL73M8qCenlC8UKLLEEyBPQWxITu47
         MvrNfwKgeS4gbZo7gepOh3nTnRP25DmG96DE/qiWbwHKHKuN3VnTnhpoj5PJHguwcLK9
         652psFwjj3Vg2iNIs62q/VvAdLZaZlVcGCnkTa4JlUiOoJ46S3HsDVDWXeBzi1Dcmjcd
         mPZw==
X-Forwarded-Encrypted: i=1; AL+hErGZLn5qjioDODoVyn+RYeuMhC4ffJSOgcKcN4tEY5PS/BAk920LUKhWSvZunSqrbO5AQuZeRA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHA7bezKkA2sxi0aVWgUBUvM5h0vbSgdt++DbGoJg7BzRvWoza9
	nX6wq4p80odRLsF104+xmt4g0pgoKTEvVqoRiy/c8XAc/9PKs2sYyVNbmqyxIGP8
X-Gm-Gg: AZFdTZeCveZH8xBSSnta+C6vRwJfU7JFLg/RC2quzgvlel8rr2ZHd57h2jQOfeJ4iu+
	jW4Bt2o47IFNY81MyXIUm5F79/6WKrZ3vgNDSZI7lwgJjfH5dwgQdZ7OaztEV57y++arX5vq+r4
	Lw3ozbynWwR+K31D+9MnxGk9+OjFH8bWb5Q385n/s3gHcdqKh2Ir+t9PvoNTdOzPB4vgXHiX3Dn
	8Ev16BJ2EqMFBh1cCFwmUi2ArHzmIvIRJsefy5K+aKQp3GHTgtm97JSWdEVApb7wuodDyXUFvv0
	hTqvYPEjoJVz3D97mkW0NVCUbwqXkF4dO+M0ui2X9rUMgGlRgYy3Q1H3C+ocYgUGn228cbqU5/L
	NFkzaVK3BOlRWAuj+UJpUrOv6DGyhCMK1UmSC32+dnwlPM45Zxy8lHsNtcU4r72s5O8K7iWscV7
	gS6YFn/84xKC5dtgmbWPKve/rErf09YNvARkRjAlzmwVBslWQo720sdJoq4CKN+2z9nZNugoF7g
	COjeL0mlUfK5vMCq2AUrh2E06hqePxdmW5t8CIrk7GSrNbFfOhK4HBK4+U2rXkuiYEpspB+0JBt
	2wR5Ti4gUESVIwrEJXzlcaDE2QpRESavXWvoRFz/4HZ+yYpNJcrXXbl+wMFFC2UjKr6n9rJKZ6W
	Gr9U5AF9HWcpgnJdv4ONebZci5PpH/i8eN/Uo
X-Received: by 2002:a17:90b:5291:b0:3b4:22d:e072 with SMTP id 98e67ed59e1d1-3b96ffe6a65mr7021625a91.5.1797589014890;
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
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
Subject: [PATCH 10/11] ntfs3: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:01 +0800
Message-ID: <20261218101202.241119-11-zwwe1f@gmail.com>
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

ntfs3 does direct I/O only when the file offset, the memory and the
lengths are aligned to ntfs_dio_alignment(), and turns other direct I/O
into buffered I/O.  ntfs_dio_alignment() is the larger of the sector
size in the boot sector and the logical block size of the device, or 0
for a resident file without delayed allocation.  Report it in
ntfs_getattr(), for memory at least the DMA alignment of the device,
which iomap_dio_rw() checks as well.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ntfs3/file.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index f72e8483a833..5e6200b10baf 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -297,6 +297,23 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
 				 STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
 
+	/*
+	 * Direct I/O that ntfs_should_use_dio() turns down goes through the
+	 * page cache, so report the alignment it checks, 0 if it turns down all.
+	 */
+	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
+		u32 align = ntfs_dio_alignment(inode);
+
+		stat->result_mask |= STATX_DIOALIGN;
+		if (align) {
+			struct block_device *bdev = inode->i_sb->s_bdev;
+
+			stat->dio_mem_align = max(align,
+						  bdev_dma_alignment(bdev) + 1);
+			stat->dio_offset_align = align;
+		}
+	}
+
 	generic_fillattr(idmap, request_mask, inode, stat);
 
 	return 0;
-- 
2.53.0

