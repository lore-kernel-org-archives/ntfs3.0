Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588971;
	b=gFsUHQ/ruGqX7sVbhV4QGHNyx1Oqhs3qPB5Dlc4WhE6RYxAemu+r3RacjfZqbYNU+A8Z
	 k0vntuvCV+xWmTIiFrcTrjky354DM+Uo7RdqTs/rGOEmFu55LdXEyXR2BCgomh8InpARL
	 D6hryjbN8inPHj5WEZTjRrU+ZRNn/POqx2mrrF/l+jjJK14s4RtBpsI37oUTXTvZEiUQQ
	 A2h68sHMjS93rhNILt3O1JVsMhBTfzwd4P+rr0VnInIBt/vqwyfFUIzeQbSHcjGXP0sDc
	 bQYFq0DlKMq5V8hFgzVtFB1i6fQ7lWQhrTBqZEp9/i4ibq4iIIVf2YZ9a+o5x+Vc0VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
	b=alMndH/YkKoTUT1yWG0KdFJr5Q/ELqRtcT5sDDGlP/7RoyfFendheTqlWvELpIlfIJzp
	 7t5tl+BiuYMhBKO27Xo+WLFftLGRO/bbN2OYiuRSXMoPaXQpVED5CgOCReMlN/JMmArse
	 3hWFlUTy+vgVI42aiHXRvOk26vfa7Hq3Da9zAG2hi0Q/c6DkIg4hHTacqiV4GEy9zuHq7
	 uQ7SCNw29ZJvdy9uhy86iFbYsIb5D91AC0lyTZ0rpJ1YteLG2uVicNDSTZs7O86+KTFs5
	 8m5O9WO16vmwQSLkw9dWOqJDBtKD1YTEYh1eLzACwPApp3WMcrv7cJLPIs0UoHKt0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rc2dq6nu;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8629606A32E
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8629606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rc2dq6nu
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b959916493so219049a91.1
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588970; x=1798193770; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=Rc2dq6nujIee5EvlWMHWAPkBxkxfF8DnxShGwkZveJZuq5MztkyjegVIfa+N3+ZziX
         dothJPGslF17YQRbQnMr8be9XnxIr0JqZP6ppYQaPTK5maAPvkhtYA0D79qv3m0e3NJt
         tP4NOlu/1lxbieFfhQQcTbn7xLrX49Y1lYhkCIJrynmFvs/R3w0CvYLDbwNVkvPeNvo4
         a1GbJP7d2t3amZULQ7/0c4GqIVrl20ynA2cYnBvL9uQQZjQRaH4yZiixsk8haFFpmg/Y
         Bs1+A/1KNRTrq1S493OdiCbgMdWotbZbHDSDMgSLd64FSA4vV/gMeDsOE7zZU8dKlKyO
         xsfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588970; x=1798193770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=LJhHGJTGhPLrJ7+ZwoyZJmJUbVTyDGsE2rE6DZdn+jVEyNjYQwx7HzvSAX7Wh1kTsq
         StY2XwVuRQEwaHTqq6S5LJUSv/SreuxULT39F5CrLrRFtX4J5OHXfXpvu2lN+cwZPtBV
         uCNdg4/aynI84MmhFNr91UVeQ3aSxRaH2uZdgfeRe2V6d8lBsQd474eQdzl1sopQPh+Z
         ECoPwRxe9c33eMScMDewSh4SZ60aJVWKeFgrWwvMzfcHpYtsF991H4A5gHac5bqfS7G5
         83hpDhgAbRP4US2zaeZAepccPabvJbrETlgQSR+5pd3JCHmYc3PUSU8V16SJJ+6MtYWs
         2nVQ==
X-Forwarded-Encrypted: i=1; AL+hErHsCwGE+HJdr5HNWHglFmEndPyl6Jg5veSZnpQfHUqmUZ4ylV6crtfva/QV7ZY/daGNOQSPUA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEQkhiYdjCPm/lb46pYvBgN7gQZhtpMD1ZO8phEYVASCXaahSEv
	NnPagIQXfCTQxE4Sqo7Mx16Zr0Y3coqtOvTWSMMJxDU+an5rnJdyBqeJ
X-Gm-Gg: AZFdTZe1oPHNdqw7nEJwhi7aY6Gp1UZ1MtPcrQOM2dhVJBA0RdkbxhJ9VCHF5K9JPDU
	Zhh65qjpMXGeY2mmTPm2Z9kW+WLcOsG8wtriPWXGOhD3zIfVvQisacrRGqPXugbNhwLeLsG3E5+
	4owR/5bqoA6B/6Y+qx2rjlnrPZDD0JwzDMUz/H+RODzSxLdSprE7h3TeZMcKoy8Rzkmz0slY9AO
	6cb3EJF3UP5w2+f2dZlmrcqO4F+QMTA0YvZ2vSmdBUYw5mHRAtRfS8nOgGjuti2Gi2aTfe3Dpfa
	45w1N1IqQBQZHzUcUBZLcZs5oN4rto4zVxXfRvGwg8Zg7DH7T9vrSuhIo6+q5xfdF/hO8QOg3xl
	XE33slh2qjCGMOisxVvzhKVdiG1zjogdJ4slAhPbjKjI9b9mEifrjVJYqL1lsPCiu70G0KnTe1K
	GAyEYI3JQor+EU3wdBvAXVBt3VqcALB8jC6DFAsj3mrpUfUBRvPs3tItIMcnM5Po3EVL5Tz0SG9
	1S4qIOUqADKULBsueokaa75GKyzVPeJSKtTm5ZO68o7lT9kfDzsZRH4oy/roj11vORKArf87rs1
	c7d35Jf4yJ5Hr0PU/lWewudSQkyk3aW1rl/in6Jx0t+GgUIfx3kpKsaJQ10hJO2gxC9uiv+ChGa
	WE9ngMKtCHUwxPnClbl0mp/f1KzbZHpXhSjAX3EmiTqm/7JMjk/VJ6M5pGA==
X-Received: by 2002:a17:90b:4a50:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b96ffe48e7mr5939307a91.5.1797588970036;
        Fri, 18 Dec 2026 02:16:10 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:09 -0800 (PST)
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
Subject: [PATCH 04/11] ext2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:55 +0800
Message-ID: <20261218101202.241119-5-zwwe1f@gmail.com>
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

ext2 does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ext2/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ext2/inode.c b/fs/ext2/inode.c
index 9a5416fcd8ab..7db0d4f90837 100644
--- a/fs/ext2/inode.c
+++ b/fs/ext2/inode.c
@@ -1628,6 +1628,7 @@ int ext2_getattr(const struct mnt_idmap *idmap, const struct path *path,
 			STATX_ATTR_NODUMP);
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

