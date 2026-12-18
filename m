Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588979;
	b=l5e3KlFZHaUcCmlyNNiN8mY+90zIynf6NRWmKAXQ50h0/aFhrsy8BQt2UbQeW/uOTCJg
	 XPRHMEiDC3oj3QLTN09bQ3MVQX7EwZsyk32gtwn2znfkF6NVAsvB6lNni+9j6dog3MXZf
	 a8YsNTcdFn6UyivZdsEoOCh+YtKGTFG4Qr4r/ksMCuc06yNoOHP/qNWSChDne5rer/AHa
	 mXirZ60aMs6CWqH8qEzbYf8jqgSq8ckgMssQGbGl4FYz62d5v+KMqdIIlicevnlig8lRd
	 U2Mv5CG/c7FrFNl9VC6OkQiEuXpU7Ex//vqqaEtY2hP5CR4xAuQD64rWsnMRArHu6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
	b=VvEKAr9Q/98VH4BZ9DVXyxqk0ePs1V9KEzPS0nByjuP+TXV2gPCM0594rSkoP8GJ1+Ek
	 8q88SQRJuT36ycBTdbh/ogsc+COHw2832HWrd9aW5vhPTJLxjieVYcdh7n0Fs2sMvuWU0
	 gTA7qmrrOMchIRoQV2OW3TTjC1lkAZJkJaMWNzKab8uyoewePhH3IzuUJlLfUryoTgXLP
	 iZ8SDHZJjm/3ybGvPWadhS7j6XVJxywZUYyF15fPTv895ymFat93Vl82G2Wp46R2dqlVl
	 WoK8C8u3kMHkJ+PAOoR6vBmjs6Z0fb8ZrjpUIkuUsjq2c5sHlQ5Z1MrxogZiePgQpEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAdGsRrV;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9906F606A333
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9906F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAdGsRrV
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so254038a91.2
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588979; x=1798193779; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=PAdGsRrVwuYkqnnGpARZCYJo56eMguZ0qXqG2FiJOhgZP15k7fP0ms8nQA8BB3RrRz
         ZxOt2w+hpU3DhxQmwFYChrafXJKeNQicn/3lTpinoJoo7uKIkN75foOThpVlcQeeY3Cu
         TK7iH/7SS/Y1LgENS8DWSHOkomNjLI1HiqcH7hwpRcdxHyIKqeqGfVfCMFFOtsnZM+wm
         gTVDRp1d9Ep8KOvXI+149FUchZ8kPTYwD53QsDdiW8nxWTgNjWtXMKYiZhQsb1Pq3Cgr
         Kc0+Da2Ox00dlWQbasI40Ys9l+VJxhOCE4xJmOx00nN67NLONcFTSLkKZ34cQbV4MzvA
         R1LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588979; x=1798193779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=Hh/9JeQMDm+eazYMwgjzfB+51UvF9IR1SWMTYAcMhud7IA8FYJpYqOu5XqrX82w/oN
         qtz5IpBSjxhC0nH7G0Z3NA84HbKQzubJbI7jdT1sbDYkPR0yaw2wpimCUmLcGGWT54h5
         jxl62j23etHkPrdnEN3tQ9ByYvwxky/6h+LEUXFUWmDygh6RE8MTCJDxXP9THYatmNKq
         Q7WMl/yQ3I/tbkpgY054oPsj9lDPWeR32C2HrxczQRXNqjpEEcFdnvLfbMLMk1E7MJ5E
         lYdO1sij25d13e1E8bS4QS2J5xHkCNCWvto1qECVW109Jjfo81zJfSq9eMF01plovn0z
         uMDQ==
X-Forwarded-Encrypted: i=1; AL+hErHpGhyf9o2LVRXlmGGs/PcGV6xzuendPZf3oslut4DbFZ/p9YXioyh78nk8mhFfIqB36GWLHQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF86WZ0SsXRIcXS90yIKeuu9sOgVs4n4KLeZclOq4Yr2gVZ8KXw
	hYhmmd6JDnWZpnv2vUeKfc/oSQ+XPEMQfENReVpDo66va0LqZ5lHOowD
X-Gm-Gg: AZFdTZeN/g80tsHeegmBgxrdOOp+LNTy9TCJESJma69Rb2VTBkdw/7QMoz36seE4Ykq
	PVVuBDMTgb001+v1pCfP05nooUPbelXZrXWnn+p20zUM3j9wJOcWbI4kgWJs6/df+l/4ox0pYWR
	4AYy/anq/hJBelGgZ9UvfpLLw9PWHfPH1DZFrVwczjnWbhzFE2Jx8GdS4ZTtvo4CmrSv4RbD4Ja
	oaXtmGHpBp24ppAaEUDKf3iezdbQQGS5ujutoRZyL9qx8TJFBeU/mydOi3h5esVGXYAqM0cju1e
	odXpj4GMqCrjUAjxKEmMvgKilreTQ/Lan5YmZMrjHTpKGVqPQnEsilPOafOUQEYzwk9iG0AAbzB
	itv2Uxcjirp/U8e4w7RIKgQqzFMC60TWQE4eid2H9R7gIVdzxujil6lRixDHJ+SjGGEn0z7iOZe
	tTZU0Sc/YtIPSTl3kkboJuQiDVoZy1ayoIomCg8lfXfeSm+dA1qJuknBCi8ulZvfGLLKeaC0ZbA
	Wxr/nzxhAFrhOLP4zL9wR7vd5Q+mXpdd/Cuyv8Gf/jmH0PFxVb1E5LJpDbKvuOUDOASmyHNEoRX
	SHAzLh5IQFAJ4IHDNccfJ/2hmzpvxXk0U3WDC4A6MM200o+88AIj8zlF24HAzRZ1YOe0qaV5dCo
	oMFimHj0S3PhkB9EgwI1kplEb22Uj0tfqCVer
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr6556722a91.0.1797588978835;
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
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
Subject: [PATCH 05/11] fat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:56 +0800
Message-ID: <20261218101202.241119-6-zwwe1f@gmail.com>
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

fat does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/fat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/fat/file.c b/fs/fat/file.c
index 70583e791bdc..24d49991f04d 100644
--- a/fs/fat/file.c
+++ b/fs/fat/file.c
@@ -470,6 +470,7 @@ int fat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	struct msdos_sb_info *sbi = MSDOS_SB(inode->i_sb);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	stat->blksize = sbi->cluster_size;
 
 	if (sbi->options.nfs == FAT_NFS_NOSTALE_RO) {
-- 
2.53.0

