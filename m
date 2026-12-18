Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589022;
	b=VIzXW/XTIetzO8PjxJEY23RMbThRVpGSUcrn5p1+i9ndjWRxQTM/aaIqgh6RmKkr4gnj
	 JSUjmT6Lwf26NisU3akdxI1CD/li1809PvxQX1PZwrweLaaA2FVu0RIhl8AbjMjWNET6m
	 8+bQVZwEVqXaeCRBDsAfGEeo9DKtvbUFev3r7ceoDkMK57uCQ1FCa1qiBfb3gM2ou8Xja
	 W/9tnWpvKX8zlaGggV11AJjs7gHT4Dul4Agfd2vfD9XGkugcXfr/5pC4nK/2shq+rxoLW
	 jJY1GgVAsYfebcW6ig3FbKeTZTmZVhMP5bWSRmrtpQfxYfkVFRIe28dnl+rrSeyJLsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
	b=NL5O24XizLFGVjJIen12upEwEg4HZfVikqrNNGc3GjxBidl3VQ+bUUUlnBHndX33GVAt
	 QemoNdUTejtUieFchoM8KIMlqNidl2ImYVoSya0yQHJae1k3219McneROxVTEkUWOztRF
	 i0DZftQhLIkpNlm8bNn4/lhfVKwAvzXwWTVMqVaw3LLYa4P8Tya4+0WnS5tVi8ch78IbP
	 Nu/oZbl5XvM9YP5lNOAi2BN33ArAgoEE+SWcImad7nRFVBDZ9zImovTHC06Vy/lBlYBDS
	 He2I+KPsglEjEqfNRx2XDRiLGTKwT/MwhAqas8z4d8Stp6O9GmqmanOSrEMfXKlbKQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQt9hKjT;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78B4606A336
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C78B4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQt9hKjT
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b955bb851aso234562a91.3
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589021; x=1798193821; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=QQt9hKjTOT9lJg+sIMWUbW261r8TW4ApLV8kT6N78cqURX64JcJUmwWnZdSLzsZjfL
         2x4j/2bwBXQlVXiJs/oCT0yPHizircy4+xfVhOgi6iwoyI4cneJX7bv+0fvBWgy/SQ4/
         7KxqS6Xgn/AfbuyV5apLkMKYbJDFUavclYtqGiSY+E4sZuM6O0RXuBKXKmoauJvhI7k9
         6ydNAdcZgI2ACA9Cq5t32bn10g09JBMgM75MNt3VpDmjEEGryjnT/F6v6Ig+8WJ9ECxu
         ox6rDMwXybK3bJo2Zgbf+Wlu6npVz8dV+8h0nP5awhQ4K+ZZLQW8Zqt180NCFa4mEGxx
         4i/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589021; x=1798193821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=BGMl8qQ4D/GWSq7Sy35NVsYEXiBm/n/sicru/gj+7L9jpAqofBFv/tvOXCjPWpzWKR
         2bqxJdLX2ilBY7DsyB0lxAqI1dmQgPGGelYBlGmZbBzfRob4pD0w8Gi6q8YlgvyVAOYd
         cqAxnq0VpCAdYpeCVkSlsSLMgpr7MLfriG+J0S2/Fy8H7ymsdN+4CDQH/mFgUtyxMC5h
         SmJh+s6H8stLNA2HTxwK84i4k1lsautkBq2IOUH3VgQcMrXu5nA6RLYohm9sFgkobQHc
         yPRLHt4dFZ1A/mVbTmjLviNl/Dmp8MaYPRZ+M1/vfwuHK/K9aCZsdkJoFsjD4aZCbv+z
         FYfw==
X-Forwarded-Encrypted: i=1; AL+hErGeDkNbll2vGj3qjmxOulRg7t7i1f9s7eH5BnrcAI+Fx2FPktA9qCB/L1CsNNnI98O1NZK1dw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHNTyVIAoVP2a+x8pa7J2mf4Zc9hPLHagByM4CfJkST3dwI/NwG
	kHTxNeSg9mIUOrcFlA/8fnQgGQI3VOp1AgRnTaAw9Hx+MZgGpGoSKf16
X-Gm-Gg: AZFdTZfb4yp4lHbFMTtDtymMTI3Xs5GRkLH9HuRbGY1AFVtusd7U5Csm0w7baP8h9tm
	jcsL6HVmLmlcdWb+NerpixcQZZ7xsZ6iqlTQDTiBSOjIp2QEOXHRUCqOqtOgZvlnRsl1gn259I6
	WEDV3EYM12yGKCtkCcgjyvJinVyCppQfHa3HFjuNO02Dk8kEFDJBxYfX68s3XW+PJEH2lo2TEf9
	tKXCZVKNVlYsv2oo3DJS3u2jmbkg/w1K1dACEYaDitHuc8szebNnzYxYPAnECrHK4VKz9RMRIuz
	FrufBE2l4/TIT4+sjFjmfHt9LAKxWRDXvH5fTLiX2YHP6m8RA1BLIZNz4mhWTaJE8qwMVfVagOt
	F/yVCbQcvjn2KNugDNIRsyD1xrPaaqbEDu6bNxbKgd3CYsrK2YxzUBF+Kks8BZ+TEAheIheD3Ra
	WH9qusZqW+id5HbztmQz78ko6jIRR5lxvJR9r2ZqI3jNxQcy9VagL2Ldmg9p4Ty4pwgOJvGB5Yg
	NDPlF1ZNNWb723JgNpfu41S8H488MCRqiZX7y/g8lhM7/g7VjmzhJ8w4e1XIQFe+HSVIu/68FDy
	d8a9AJQkqjBdT5rqDfKGF3Bte/4MBpIvccBvVFC053M2lbvjS8CFme76qQ7ApDASLAO9Uvh5Gr7
	7x+zZ/HhPqPTcxn/viGPpg8BY1p1LyPdqFgWa
X-Received: by 2002:a17:90b:4fc3:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3b96ffb54e5mr7336146a91.4.1797589021116;
        Fri, 18 Dec 2026 02:17:01 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:17:00 -0800 (PST)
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
Subject: [PATCH 11/11] udf: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:02 +0800
Message-ID: <20261218101202.241119-12-zwwe1f@gmail.com>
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

udf does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/udf/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/udf/file.c b/fs/udf/file.c
index 02e9314818dc..a55569997f8d 100644
--- a/fs/udf/file.c
+++ b/fs/udf/file.c
@@ -251,6 +251,18 @@ static int udf_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return 0;
 }
 
+static int udf_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations udf_file_inode_operations = {
 	.setattr		= udf_setattr,
+	.getattr		= udf_getattr,
 };
-- 
2.53.0

