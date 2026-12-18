Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588964;
	b=BmLiDUuDTRj6L/fZT10bLXkGJ/jPm0Y94y8pXMEG+JwrvTVSqiQq6wHQacNccTo3bQnZ
	 abRNWyimKBZugwUG9KLVWsP+CPJxu/NH7H7J1rRAk9xU+GfQ7vKGKEVLC2bczzsieuvqj
	 nht/j/gMPsGH8kakYNQ2k2VrhGVnEq2IBtuf0RoeZ3VW60god1ewsxTTuZDA9ubkh0tTo
	 /h6GKpbVF5KVyVCC6C327g82tua//LWJZJVXJ/GGy94e22CqbPWVadq446xYT33JYGOzG
	 PunRnrJD0JH4yh9olCSMX/kQ7sxtgzbd9apZlG6T4gCHj37Z4JJhx2V4WJmHxrX6hNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
	b=2nSf505vAYGXvtUZCHT8M0HKNXBFrtU9IW9rOhzdCaOfpK0HmblYVZZREGyTVfSb0X5Q
	 wPaWPs+lsnwUhnzB9k3GGLivRaJkwsZF0BE3KdT8+FsUpfDftbVqDhxGYQ5sZZuGsutoP
	 xYAGMwtH7e+A420d/wQARwAT0zCRCCxtVCDx/URipElOnlPH9GpasRgi7FbX1k+K16BTc
	 46NwkA9drFHyvhC5SH7Gq2g1w6WgOUF07yXe2fZJ//QeEtMuvnr6k4vB1WghzU6UDQ7wc
	 Dcg/cP1NYYQ3EwAruneXP+DIyZRKonFQ5SxX6OYO7KqpEgAx8rMgk8H/017oE6Gy7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3wMlVLQ;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B63B606A32E
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B63B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3wMlVLQ
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f11b4d6484so2405335ad.3
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588963; x=1798193763; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=p3wMlVLQ7tPU9lDK5v0nP1LjVTBsINfr5ThBAu1pgjIUDzVsQYTul37qGhzakyHoKQ
         LrrBbvvHk3A+1UAAmFt2aCkSX15u97fWxnjN/8vV2O0aIfwmOt9U61YOaAmfLIG1Rgg9
         vb4yuv3fcZgLAusI4CSjHirVwO5j/+WSfWzBB3nBfpiv4pJm4T2ejMtJL7iysvnYjwuW
         041AfGCIMgWSuxhe442rzDNlJk0Rt5dNVsl6H/tP9jbADHxBEh8iTBpccoD1Hb9p2Z3n
         SWCxoZ+ZavRBN2oxEVALAJJwFw2gEqAHC76o0nSSJMhA3EBNw+bbXk17T7hOgNbzCauo
         m/tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588963; x=1798193763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=l+mVzbRS04Xc8KylxU0PWJkMk1UyPA+3A0CuHBhgfLLH3TDkYd1cEU5JBuv4AD5RqX
         rodpeFt8PR+a97JNhkpnmg4d1BFiXOEBU5oKyriHwr7manJ/P3O3g6gqwdKPu9fccYyK
         XqZolxavR9z3C87OJM1K+klzdgIBVJGj05s/mGtCeLmDEIUqZlah+UKFLj/PWIBKKH6L
         uf58SUNyunGy2B/jeZZHrcMyHCXZzFsGy9viznupGKlWayHdmIzmqWiHjrFqPtkU5ZZq
         TXNineXVs//DZImNobir1Po9t2o5ZRAVihC71SsY5eE8bkoYXw9zOcl/pGuLKngTBM4m
         dh+g==
X-Forwarded-Encrypted: i=1; AL+hErGrTBv0kkwhIzJB/tQhg0uXLm2vWyqHvm09U3tmzt8KMQcZ4ca8eRQWgqWf0akj4qOoFPTJ+Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uERokeyoPCjPnDtVcE6JvovbI6v5oNDstgWjJFPJP3QVfKSC0ZS
	qxn8ZPRtuciJpjpTSRkRw9NV9txjxpdX7wPniKNy7pvmRBOlRa9k+Zag
X-Gm-Gg: AZFdTZd78A/VqgkUhNzpMtLwdOhOm0useacNHQbYus3I4RobpUG6d8gkRmdHzwiEe5r
	ry30DNh8Zz+ztAOW217SUM8SwqqkkqneuW2iUKEHDPXfEPhRPGpRtpm9eLAoPifiwD7zuVnCJgP
	2oh/bAshEYEQzYfzmL27OEB5r4xx+ZT7uzAwn7oDhkKBSRZXyUyEb7xyuRlHg/XAdUsovlnMv14
	2U5NWSrl6Uzk4dgLcXdU9NeJLEVl1RTLrAyxSLqNLbb6LtdhUyrsTEJmhV5kiDZ0jfEgqwfVqa1
	fvgtZivexj2mlJWGBlifbSjZ1YqC/HKgtk+utRtyqhzmKARjnSY7w1GMcCq0tpjSlvR+fx4AIAj
	/fpPfMGlN1Tf0CVgcSFrB/Ifz6BuQkDkHaEVcNwwnSglwM5GhpndSfgV0GMWBzOnja/kL/OKRtN
	EqMdETYona9g6TQVNCkjVUg8jo9+uoyC5bjzCh4RDFBTaGO0dKNGZEG0bwv7co0jUwQb9moi1qz
	AqX2Va7XwU3tD5va7K+pN4mLrduiwRLEvSGMcDd1qJeFTg2qNH3yFn9XyuAw4Pq6KhP1FUcpLVG
	K9bsnWfXVdhDkC4v40yE7lj0DuMBalu4iVj5HIxerARi/sByt6Wp/WHaZesb2KMTjBeOY2G3oe9
	w+SDbcllDDQfmmJrMQmrtBPDvfDS3lOUs4dnk
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr6806287a91.2.1797588962879;
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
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
Subject: [PATCH 03/11] exfat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:54 +0800
Message-ID: <20261218101202.241119-4-zwwe1f@gmail.com>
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

exfat does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/exfat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 435bbef288b8..cc6baba4fc2f 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -388,6 +388,7 @@ int exfat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->btime.tv_sec = ei->i_crtime.tv_sec;
 	stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	stat->blksize = EXFAT_SB(inode->i_sb)->cluster_size;
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

