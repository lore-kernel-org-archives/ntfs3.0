Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588986;
	b=CmMtiunivfPVTHK6VpoLDIv+nYEj4dIAwxIy7fRKApHBZlYOn9z9OBKQP6gTqIoCtHhe
	 t0g9Q+vwb9Gdhd7MWyqP8f+tRsEhNu/+5LuoB6RJziClcXUbp2OLpX1FECCFJrcCWl+5Z
	 CJA4JyVeSxcYyv1UYS5WmLor2+X43y9NVV2Do+nSl5/SQ99uDYdI4+Vz+iwgwy65xLOVC
	 kU+RnuiynldyJgEzZnEwOzBeXadW/yWNXRICMAChAOyME0z4XbH1bNL00EwQ0vLVLL5rV
	 2xMcD9I5uoCuwCvC2hLBlKLOj3uyeRpfAkdME/55m/gddiMtn4dx3kQrxE/Y8oMO6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
	b=tkcA0QqQZBtH3L7xJn4RgjMAH48k4GvOtOroI0WJOGGRSiXeIYxvPIdgVPiuwGatmVX0
	 XyqN06DrdiRrL9J8pfITB+opAaK1Qp0+P6xmNWgPSNST/aPFCWYJVh2rwOUIJDGfDjuWu
	 RmbNGEVTFFMBabD5LJ+Q+UHANhenHKy1xcxJKK4LIWZdVnnoS8KbvLZc5ODSpFR+c/rWb
	 q9I7WmYfZGJilWd9LasHxqOhFDvN6l5xvNiaSPfIH8nS70+ZfzkuSj+6AeZ2Q8ENaT3kD
	 pBkb6f9dJHUFMInu84z6teYmSRMeEZAvg/tETGWQ2YZHdJbWihe0Vxlxyx9vtS1+FsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MktEIFKD;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EE4606A332
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10EE4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MktEIFKD
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f22d28f1e2so25497b3a.3
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588985; x=1798193785; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=MktEIFKD2nNsysTiSN/wuSHqv6aVUXSLp8UPZVzNjXQXe6gAt4l3HsMpsmBKvMonTl
         IumLorP+HL/tT0/wBvKjb3gHPf8WuIHSSc7UCQQLmQLbZnandHdTYJc4e2faGCwyxHtl
         sq2bUwxESPYIEdqXLqB8ZAA1A+ArdtiisrAtGGH2R5oJIiZBM1ZYXpys7+8aajprTBjm
         hmLDIOfRdLlUE2CJZUNBwQ5VpuuuLak+xrLz3pL0VwdjxfhcX/5v2Ntqwtyz8onx1ZX7
         EKGwWo3lpHPrt1l/qV+X+JDWTFhIOWgMVCb/CfKTjrP4/xGMRuJEIxrsDPT77mwIfaxc
         oP+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588985; x=1798193785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=F9caQlhPdvyd4RLm7RXT6K67KmWzmLZJ4zy1YMLL7ewZ5S0RA2UGNYM9RmLeAiSRUB
         dgX1LvELXqDq2QUy7fNrlPj3dlfhY0JYhI8TdYL1UrZtmH+87zRrn1AxjPDYL39Ha6zH
         OUor2hvM9x4a/qPVMWz2Z2B5INIbKgGC9jNMHO7JegkrA6EUi/K0WfrRtKdM+rc0pyBC
         53JAhjOEsGY/Vyea5WJqxOmtS3AFQzvrlkLj+lCouNlwTvEqX0+uLLMeOQwl6ZzRLNK3
         mpsY8/0e5+pkqp8pOFsDXlygpxNQSAkMnILhkMZQuI/AQgzPtBl9Ssl283/yBA+kMiMd
         4oMg==
X-Forwarded-Encrypted: i=1; AL+hErFmp5i4GZoGA3hKUVLSi+wueSZettXJzr/RNFt0d1Ku2M+6FUfFI+8TQrzsLQHpsgDzGrYjUg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFJCOfS2wdwf0IdUlfAJpxONmN+yi1GV3/WpLNyoRl+xH22lQOd
	ed14by6KtdjeBWdYs3WlO0uoeIXRkyeMODPDd4Sk/D65tDbboWk2E4Xi
X-Gm-Gg: AZFdTZdJ7esRYKfjPpjb1+ooCBw9ikFELCgMWs3CjGWOd+9yVwzb8QyhqXk9qOovmki
	ru49RKKnBC8cpotQO/dOmG6WRvEifBK3Szm1ZItAsI3mA5PJJiRvz5FGTCaTQJcoWlExoXc8j9e
	FIbfd+qvLm8hIgoXlGQe15/5X162QJwCiW9d04JTOmnSOijbQzOFJyZ8HWFQm2bSul+BN0ih+P5
	ITulcgLD4AEazX8ZW/lFCqAaKA/lv+np7sxL3sSSLX8crTgFYZHUfgbTHxjp62aBduKoAlwur9i
	+TGv38Uck7LKmCvOrhD73vfQQfS3oFkPDr65WlFgZrsg8zx05M6xbcGSS0dXWM5uQBXMEH0iYwC
	24byJsWB5294aqelSk/W7O5uy7dclQ3gg6S+UVijSRVWMwTeVvpO/B+0iRPOjZyoWmispzK2XtE
	9euzsF4a/cddHyuEMH3kpSPJmfXJxUHLMNkfjPrS8X5Ko/uCXewoDX6qu2kdTq797jasxv0565C
	pl93xB6PADAUEDgvcrB4wpW3GwnQHvGkSdpx1XqOeiemvWDmYOZqFjg2+O4kn7wfhEpj0RSRU/w
	bQULEX8WWCuNaqj4j5LRx2yZjOsa8duixee9YpndXSVNVdNkhLbLAtaXf/45579jtk+5nx3ED9t
	b4ErXeTCqYNgAYxUFwRxEAK0RhLu84dilQHjd
X-Received: by 2002:a17:90b:35c7:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b970027898mr5907397a91.6.1797588985346;
        Fri, 18 Dec 2026 02:16:25 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:24 -0800 (PST)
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
Subject: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:57 +0800
Message-ID: <20261218101202.241119-7-zwwe1f@gmail.com>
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

hfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfs/inode.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 40c169d67664..8e3ad35cafe7 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -744,9 +744,21 @@ static const struct file_operations hfs_file_operations = {
 	.release	= hfs_file_release,
 };
 
+static int hfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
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
 static const struct inode_operations hfs_file_inode_operations = {
 	.lookup		= hfs_file_lookup,
 	.setattr	= hfs_inode_setattr,
+	.getattr	= hfs_getattr,
 	.listxattr	= generic_listxattr,
 	.fileattr_get	= hfs_fileattr_get,
 };
-- 
2.53.0

