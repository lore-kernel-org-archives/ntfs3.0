Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589009;
	b=JtIB6qmW/PbQcKqosM9ebaenzq82zKg/m8nJQFq5HTURQX2UCVpgzvoXG78zSnm876lU
	 2OHF8QBjgAHBBNSSe3pZ8ob84neNrJZ+EtDH6c2HgXEmutfC2MlVoAachnom5UX/kLRu8
	 1lIv8wT2aEYPnd93sYegmmjDYopoZOQcdrZ9uSAr2z33bSiWJJZ16SEOYimNEEbxG2ObS
	 cqa0VyrZVQc68go66PXFodl17hRZKCYMIGbyGlscvg45DCt8aEaeQ5eVkagt+96xk8rA1
	 +ViaqFbDyDsWx11REHN7/KHpYprLiMalIPNi4t2uWUkpjJGqlqfaynSB+1arOAgBhfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
	b=i4j+RQgdHUIsXt8uocW2aGkC+Mj8UO4Oi8/M+DkUqgDrudiXoyhiUfcM8msUA2yFtkuD
	 qdsFlF9ENvwkJWedXMomKca3lkV7Fnw0DzVrEoUt85ym0mxShJRzX9GAsm47CerLxEKLv
	 ai8ZWNz1K15RYFyWjiKcQihJxgTRq6hkX82Ofh3Zrwjfi1bGMoeyCgGTzzQP3x6MLDhBa
	 I2RXFqnX6R2ds6UbBtFlpY+xMW8VVSh8TMa4dvFfM8dr7GQdvqbNqMyvlWREr8JseJEQW
	 Cg+RWCCGjzZgIcZmaa4KgKXAYncu2E3tQXfkD2Mo76nKTrNSkyeTaxz0ppAwY3UBnEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8RNIdqg;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038C0606A338
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 038C0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8RNIdqg
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3dcc8d9f3so68019a12.3
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589008; x=1798193808; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=D8RNIdqge+c958+Wx5j1LxKM+bsFyNxLtLNnrzvTkAd2C3dOE2/oGHc36pkh2ReXc1
         6WoVWVRANyu0v9zutvJ4A5ipBjUU9d3+/3JGqSgIR6u3s6fJa3bZf8rBUx2O7319LKNE
         a1eT9U4DVk9VW6SLuSWo6yhyd3bCADie512FIB4Xke1e0BPTwjj/JjmSpZFZDr8POmGu
         ld1MwQOtCnHEcpPMfo4gXtZFK9CIHolzitrjz9MIatpZEN7wrZKNLk7iSnO2QkkGtlBJ
         UB9LzhhM9/3KaJcThjOOyHBGadGdb9gcMTFyPggaXG60sAKHkMGMNT2zvqQBvv5JU5yz
         7+Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589008; x=1798193808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=oJlScss3IUvVYulNpJtgBBWrr3HdG8nGHKCjgHt7io4Fef7LTu1+IrqCr9h/eFLUyd
         YtzdNA285JLBvo8GKt3xNu8jWbPAqFEOaDMlf94TP1IXxtipx1/OfSV0tFNC++Swaf/I
         LozInFzMo5pqtIdpkKuMdyokHtaPPpzmqmlX28BxPN/7JLlPjjJfPJerNAvW/T8sb5Sm
         W8gqg0/6NtJrQwdvWulgyqAiA9R1PxAyBmrnyg1jK7kN2hDrewhqPbQnxIhqMR6BFZxC
         KUPRikiFIJLbvQR3GF1Zm3yAWKgVNo3CK/fNcn7a429pZNg5KuawzgG0LVN4GJpnleWA
         MMNA==
X-Forwarded-Encrypted: i=1; AL+hErH8ZO6KjNWQPq01FpORwzcwGtaolZEaMhoBuZ7rTNbBa8gGBaUN9E23OF1HuDoPVuW84VdA9Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEzBURvkQD6JkBC9yHL+eh4hPi1MP57PuBKQgEGtFacAI75CE2J
	F1zGrTPN9Esy8o4FUodqg32cF2FbX0FYWdUP1SAiJSjpyBUvvswtntj1
X-Gm-Gg: AZFdTZfJ5uZkh1eMMmnbwZjdGHRgoCJuIQf19GpPFjJTa8hPJkRCyXnha3hHMOL4Rfp
	5/nGQbjVkKxy6aW2NPNxyrd3Bg0Is8x80DX5H1VgGbed/9hMKaQB9D1bKdMhzDr9uA3ultRioJK
	XD4bUZPi8BzgYQtQeDM6QpU82JEG/hEsCSpNmSHCOV6WaSIRr07wxUM+PiU3jUH5y0lcOEKRJ0s
	v1+yRR3nhIxmEytaNHFM+oiyk/CzXxmf6nmWTJfjaTonVpZDGcS1luwQBA+rIMJam5fvFvJbrmq
	eDIQ2sBp+GPkZb3ru4QuX/llTp5D9Wa+Wrplm11kj+h2N7DwZocHHOE+BwIrkoV8RlIwat7aImO
	UvX2McadIfBMO+ETT7jEwpQ4flRNFQCc1HarEujoerXEeOaATh/SvCD/iDzH+Kb6YGSdY9lJYmG
	mxds9PHi/Rjs6G1AZVjj5YX85gd/N5ZZTSRG2Zg2uLwrIYhPHGuBpWC6wkM8Kl20WVvuRChqTbj
	YJpWD7DYE+rLSpcA2nkh6FwEwvKQLY5QtyLiMv8qih5e1uHmXbnLRmYOSEJhiPdM/b9f3mEtXay
	QECggFZpvjXWq6fysWUL1uUHq9nBzEy2UXXgcVFcymAs9UB5V1x0NVpkMjfDR4u8M7kiQBEbDNc
	qnpx/e71/o6FSY0w4q6Yf1D+3osLyJ7E/k6laIzA=
X-Received: by 2002:a17:90b:2d8e:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b96f5b7220mr6649371a91.2.1797589008261;
        Fri, 18 Dec 2026 02:16:48 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:47 -0800 (PST)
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
Subject: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:00 +0800
Message-ID: <20261218101202.241119-10-zwwe1f@gmail.com>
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

nilfs2 does direct reads with iomap to the block device it is mounted
on, and turns direct writes into buffered writes.  Add a ->getattr for
regular files that reports the alignment of the reads with
generic_fill_statx_dioalign(): the DMA alignment of the device for
memory, and its logical block size for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/nilfs2/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
index d1bf52b00349..9baad1b8654f 100644
--- a/fs/nilfs2/file.c
+++ b/fs/nilfs2/file.c
@@ -190,8 +190,20 @@ const struct file_operations nilfs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int nilfs_getattr(const struct mnt_idmap *idmap,
+			 const struct path *path, struct kstat *stat,
+			 u32 request_mask, unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations nilfs_file_inode_operations = {
 	.setattr	= nilfs_setattr,
+	.getattr	= nilfs_getattr,
 	.permission     = nilfs_permission,
 	.fiemap		= nilfs_fiemap,
 	.fileattr_get	= nilfs_fileattr_get,
-- 
2.53.0

