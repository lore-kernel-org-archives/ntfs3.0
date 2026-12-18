Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588958;
	b=obTjrmvq2zm8rj3dyWFeP72hruFuK4k2VQON5sYUqCFck8luBP2f2+B/ebqhRBJ0UnUN
	 utroPxcT1kTqyYTGVHVbhdX8GvadE3JiEG28wls9mvsXph4XuujgrfaS/BRh4hSrzgmx0
	 fJMHhJymvrm4WTkYkgU+2k+kB2ndaQ8s6zJduvFUm0BmnwH7NAde2gNzMpZi67W1JvXMO
	 40tL8duBXEUb6FdI2hovu/SXS2UhKZtVy7PW59g5oS69dWsZyF3ARAxvjaAFLhxLnxHLW
	 TuNrwNZv1Ql47WlhfoANoQs+vec54g16kgjYmspDd0hFNh69UaDUyd8xZn+utYnoc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
	b=w6WZsx21P/2FyzQAQBc8KvNNMf1schw41l3tbL9z8INdjsKW/Vr7ayCdJMpca//cHqkF
	 iK/qA3pNlvMvRZ51+ibufjV7ZC7j7Bk9uZacBFwGh+d79B1TMFCN251lC2wmjNT1CO3eA
	 NllLmNn3mNENSFvp6y5Dn7etg3p+hK/YzOw20vMVpgYUtmgyKKu+JUkVFiz0g4VtaUOa6
	 YrJAcyqc4Mljmo09qz7wcdQ0vGTB+EKs3mFaC1JP0QQvkjbrZezQWVhfnY6Ja4gcr0omy
	 2YQL6ra5rGMc1AGelFPkGM97VGzAkiMEAIJyIqQZsxNqYKO2d1TGo+iWQKcCRxfM78w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ct1vwYx6;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B269606A32D
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B269606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ct1vwYx6
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b51284667cso110442a91.0
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588958; x=1798193758; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=ct1vwYx6wGy0U0KJKv7EWqbShe8TZG8dx2DQAMWFrQ5ZiifYi6grrYQEdAqyelNHK5
         oCZ42edW9i3H3hZ+a0J/heIjhpGdQc+6T5UFLfASpEQ6d8lfnAoUPmkTn2xnRWkX0Tqc
         poUlUQYUbe35nLhl2FrJa9d0k8KCyLkf3SAM1q06W4Z8b4ze884YpegNNd0Yq9LfDH5q
         ld1QtHywpl58xyOaVzjCP1EGrop57RrUJt1x95Cc5JP6OftdlcswiFfyBm0/1aau3amv
         GM/AUNjDA+tAk+VYWcOGm0xhTK90wIV9YArfJ8y/AjZtfQDRCkrltnrG6C9Ytzz344Sf
         /OdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588958; x=1798193758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=OlDyKV2b6pYuaIFyG79OOXxfaS5gYZmeNWV6r9P4CMeBPy+SzQi3pOWl4ZVZIyuRpJ
         ZK2b5WaFtJqukPcRGu6zJ5f14i4zdKpBFdvQ9Xa20FfkE9ybBbEuqbxtKnvhKX1DeqY+
         yUtOKFlYb5b79y3yeN+GNnSdYKaZcw0VEugHk0RMaLCGEqA+hcSDUm3ncujnAbRqDbOL
         lS5XQ/FLYHtMS3+24mtLeZYn438nQrNTPQUE6a+PTctLtuPpm6pNyXIZtBoJTcT9SxTn
         LlGsts66hYkE3sr7/C/la83RZg7Gkrq10mOLqYF1kyq5kD+NLl9g4EZEdiInKYJFhmTS
         vODA==
X-Forwarded-Encrypted: i=1; AL+hErH3qhdaz0htiYPIVeY9HIrWcmx44usKvIgjAXFxYezR/KGzNGIoEp/MgzUGb/2YT0oPpzn2SA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFekZGUL8WCj/0y1/XGlG80geGNSyCsSXJJtKFoH0kJggXyoxKJ
	fNOPAqEs8VzPybI3kFh7K15419KZ2PkFDm3C+jXr/VhjBprTzZlZaNRS
X-Gm-Gg: AZFdTZdeWy13ysfVWMpu1XdjODQZph9EVf7YoJyOAYenSjIgX8UUGo0s1vo9Tf9O2Ye
	qj4r7Uy0C+TpvSZK5AuTvj481moDgipltN1FVbvdKBuVblJM0NOF41PeYCof/zWVjvuC524DcUE
	In/xYXYNG5NhTTAUqghUQHlkHTvBTC5Nt5/ZKfFy99e9W2WF7rKrhWRDANYkEeSrA6kiG9i5F/I
	TRSWvvVNDsK1fvxD5TpZmIfACWVLPWTNoEYHkhGHlO4z5hhaNnuiEmpj+DOT7ZErgVtWSRFHVq3
	mcxdelVYiiROf62JcWv3O3zfzrQfT6urNloLt9p2nAMewlN7stDODU2QcgqDQO63vvfVDOcWgC5
	HbwE0Vm6+A/U5rgEw+ANNBB4ZkGmYvfOEcZ9pF8tMxy6OT1j/ISqAoBz67TLgDL0B2d2E04JQiG
	k02OM4Be3t9PL6w49ZeGgPR7IZzHsp7nbxhj1CcfoImrf9S3OqhkFnM79QDdQ+aeYCcLJP5u/jf
	Uy6S/+8Rqbw60V5BJewt9tnzUIkHF21FPBAGHYvXlMnkhIcDeFdCdyKcLNRkYUrNttX6SieRbQp
	hmWcif+nMEiZgjCr4ALAB9hMtKIACybz/OdGNUS1igGxg9HLlKoFhrCn959OHxPagKMEMeF1wuh
	S3gZ/w2ssU4y9erLabyce4WmjwpMVHX2sQ8AO
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b970165039mr6161006a91.4.1797588957662;
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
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
Subject: [PATCH 02/11] affs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:53 +0800
Message-ID: <20261218101202.241119-3-zwwe1f@gmail.com>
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

Files on FFS do direct I/O with __blockdev_direct_IO() to the block
device the file system is mounted on.  Files on OFS have no ->direct_IO
and can't do direct I/O.  Add a ->getattr for regular files that reports
the alignment for FFS with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/affs/file.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..0774cf7401f9 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -1012,6 +1012,20 @@ const struct file_operations affs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int affs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+			struct kstat *stat, u32 request_mask,
+			unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	/* OFS has no ->direct_IO, only FFS can do direct I/O */
+	if (!affs_test_opt(AFFS_SB(inode->i_sb)->s_flags, SF_OFS))
+		generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations affs_file_inode_operations = {
 	.setattr	= affs_setattr,
+	.getattr	= affs_getattr,
 };
-- 
2.53.0

