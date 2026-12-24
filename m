Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078985;
	b=L4G7xhS413v1jCgLcjveCQMdhLHhpvPrMgQAET9lmIlBm/3yiv+4WfF2e0rleqwG/iX7
	 06O1qKFUy+gc6CJo5v3vaJGVv8OOP7VcZLPZipJerLV11xLnrg7CqNf9AJfIDyYW700NN
	 oi3DT4xCJNrqML5PO9CuzJaFCx5xnehzBUbgShm9C/XK2igdE4JQ/rI7NJZTMDPDRXS0u
	 Z5A9WVDRvHX9n9BSCpNEOWM9MGOdHYKrDqQmVLGZkPz483snyi/CN/I54iEnn4TMvk+4a
	 hOthWBFq0/Pr5npFr4zewPmPa/AAXpB+ClVBj7VeTViraQ7RuKtJuf6iKsF//rgbr/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=thVddmiXFyMSoU9RIbcO2Yd4YAeKpO9bDnv/aLr/M2M=;
	b=PF0aAnGbWhMG0EoLgkR5fcyAilhcG4BFrlJhln/Em17xu6Egxnmh0OCbCT1eUvX3nOaL
	 DHsUXtIkjF/kKAM+uK6gc61gCgP+XV3BxBL/6pIjITIed4SpIkZqgpJphw/5XUjB/FnF8
	 s1tn65tDVo8ViLbzoWQbDEaDbGkxTVZw1RguN/3SNBzuNLwrF2aLlCJphCgYYRrOkktDZ
	 Wmc6zxxqSmXrndthJZHOSPaQjduII+GPFL298p8sJM4cGOs/fo6yX9NsFl09Ico0SGPX/
	 Az31VQWnFy2uK9zFR1+F63o6hhizN6rsuqCXjnkxTLmBEpmqwAwvLwtpIF+55sMWiHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFx60imx;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB9A606A33D
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 02:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB9A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFx60imx
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1249449a91.1
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 18:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078985; x=1798683785; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thVddmiXFyMSoU9RIbcO2Yd4YAeKpO9bDnv/aLr/M2M=;
        b=FFx60imxpv2VIZc2MEWA+d4Hrr2lb8+O54P9ScQDSpuTIwnEqIhr8HzNJnNAYtQy+H
         80GR6WY3fd6ChfZ2a1Uiz/CVNXOCvsmomi8BDqFPyAm+gA4GUY07uqGXEApaOBsniK/G
         wloTI9cWSzS8+2Y0fahv4rRoyn2FhH4KoOAxV/fr6lInacJVg75FCA3Iu7feeilKG0Xt
         gxXELjMlGB6jyAJuLJbwK35cIPkAY7ZC610I3KoHii4mmbcvwiZb6Ijn+6DKw0dWgdgF
         +FdD1HD715/6U6g6f4+VmxK1QKee3Mls+1hL259kkhx+wX29Zr7zwmt9/7hiM1HlSPVJ
         i+7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078985; x=1798683785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thVddmiXFyMSoU9RIbcO2Yd4YAeKpO9bDnv/aLr/M2M=;
        b=jiZs757UOz7NdhNKuOlBENylVsIAErXNDPGw4pf/Y395JYa3R75jaAEtGrL+cVYmrK
         RE8OBFB6pLJ32TX8MPno1stJShBzLEnh0GA5BMiDYUBaoco3ck4hMWFj9na/VZaunjlo
         CRTPyfuolsPLAXmif1acwA+lF3tz6Y8JJvpuFTjxNG/JW6XAolI47HcVLXe3p7jNESTP
         dgv9+F1vNaiXKVfDWPLRrH96ggBVsItQVJ3usFcOQmgG2Z/i1C2P7YpW48v5R096gulB
         Ul+7ooo7LNIgfUjmZYHwJT92Pk2MyPienO4kHoEL0AmFufftq8qUONoLZFQgYfgz+F2E
         /zRQ==
X-Gm-Message-State: AB4q+uEaJXO+769p1H3bUGDY+d1Ofp0omVkw3yx6EoiSsivVDfQK16mF
	+cx/Yg89uo9uQg+4EoRB7kQKWdfPApRSpy+q7oR6qVrCbPR0UjRSeAAz
X-Gm-Gg: AZFdTZcQszPlJr9BZc7DwFSa/OXgUow5DuB+rugwgLRcm2677pZ0RGhqH56MzBMmWVS
	9p8n5TqM5sWmpBiwmk51qF7JDcirYScvvjXMomZkgRnwAGY9iu3vf7He8ItYPozMBW+70iDh+zc
	K1XGsmM8ejOD+ovGlIMFi1dWGJkDjDjutqubMWk/8lKASqsu+7H23vUujjVQbI+sAKvCpxOEZ2D
	s6/X/4sMGhL2ovJK4ESCIwcsNaIlNCLtsCbPJX+/wM3edseswR8Fv0JeIiH4piEbJ1s85Km0hUO
	XXhpzgq62nNyZJvfgO0q2kwF7HM8J49JIu/IO9S78YPde/sq3JxYBluUFzLdpqT4mSEzKxT7WkN
	yxlYYnbreO0aEmNV9tPNrOSJ9y8wqtBUGuUrPms6KbW3WhgprOkz1iOmmtwLmg7hlIv8qHTktZj
	nmYu7cCocH2rwzOb5Acvglkqmq4qdqRTtQw77Qf/p3fSPH9kkvEnrmomPu1m1+g2LiNyI16jsxm
	ZL4usTACCoLtMryn37KzD8i8NzZvNxy2G1CiWrV/4+g2L+g3dmwfgbSGzuK+qw93T5qxI0qhJcs
	eadw1iW6D5h6+a0gqwMNdJP9CBSwfZ3Vj5L1GQHF09ifILd2/IoeNykODSTUwm47Vy1Sy12zlHf
	F6Ni4VbeQ
X-Received: by 2002:a17:90b:1847:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3bbbb5bf959mr6143015a91.51.1798078984919;
        Wed, 23 Dec 2026 18:23:04 -0800 (PST)
Received: from localhost.localdomain ([14.22.11.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm24954315a91.15.2026.12.23.18.23.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:23:04 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	Pavel Zun <pavel.zun@gmail.com>,
	Hungyu Lin <dennylin0707@gmail.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 3/4] fs/ntfs3: replenish depleted MFT reservation zones
Date: Thu, 24 Dec 2026 10:22:41 +0800
Message-ID: <b11b4c8b3e35bad544f247addc7a547d70027c39.1798077277.git.zyhengzhang@tencent.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <cover.1798077277.git.zyhengzhang@tencent.com>
References: <cover.1798077277.git.zyhengzhang@tencent.com>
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

From: Ziheng Zhang <zyhengzhang@tencent.com>

Building on the preceding patch, nested ntfs_look_free_mft(...,
mft=true, ...) calls now return -ENOSPC instead of deadlocking when the
MFT reservation zone is exhausted and no other free MFT record exists.
Keeping the reservation zone stocked before the MFT bitmap fills up
helps avoid spurious -ENOSPC failures during ntfs_extend_mft().

A single ntfs_extend_mft() can allocate multiple MFT subrecords (e.g.
$MFT::$DATA, $MFT::$BITMAP, and an attribute list expansion).  However,
deleting any lower-numbered file shrinks the reservation zone to a
single record via ntfs_mark_rec_free() -> wnd_zone_set(wnd, rno, 1), and
a prior ntfs_extend_mft() can also leave the zone with 0 or 1 records.

Attempt to replenish a depleted MFT reservation zone in two places on
the ordinary (!mft) allocation path:

1. On entry to ntfs_look_free_mft(), when zlen == 1, search for 4
   contiguous free records via wnd_find(wnd, 4, MFT_REC_FREE,
   BITMAP_FIND_FULL, &zbit) and jump to reserve_mft:.
   - The target of 4 matches the existing reserve_mft: policy (which
     continues to reserve MFT_REC_USER - MFT_REC_FREE = 8 records when
     zbit == MFT_REC_FREE).
   - Replenishment is restricted to zlen <= 1 so larger low-numbered
     zones (2 or 3 records) are not unnecessarily relocated toward the
     tail of the MFT when wnd_find() falls back to the largest free
     extent.  Relocating a depleted 1-record zone to a higher free
     extent within the current bitmap remains safe for $MFT::$DATA
     bootstrapping (vbo > (u64)rno << sbi->record_bits in
     ni_ins_attr_ext()), because any record rno < wnd->nbits reserved
     before the next ntfs_extend_mft() satisfies
     ((u64)rno << sbi->record_bits) < old_alloc <= vbo for the new
     $MFT::$DATA extent.
   - If 4 contiguous free records are not available (e.g. on a heavily
     fragmented bitmap), the existing 1-record reservation zone is left
     untouched and allocation proceeds normally.

2. Right after ntfs_extend_mft() succeeds in the found: loop, if
   wnd_zone_len(wnd) <= 1 and the extension added at least 2 records
   (wnd->nbits > mft_total + 1), reserve up to 4 newly added MFT records
   starting at mft_total, leaving at least one new record outside the
   zone so the enclosing loop can satisfy the caller's allocation
   without extending again.

Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
 fs/ntfs3/fsntfs.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index 827f0ad517bd..b1d4e18f5f9c 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -613,8 +613,19 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 			zbit = wnd_zone_bit(wnd);
 			*rno = zbit;
 			wnd_zone_set(wnd, zbit + 1, zlen - 1);
+			goto found;
 		}
-		goto found;
+		if (zlen > 1)
+			goto found;
+		/*
+		 * A single-record zone (e.g. after ntfs_mark_rec_free() or a
+		 * previous ntfs_extend_mft()) cannot satisfy a multi-subrecord
+		 * MFT expansion.  Try to replenish to 4 contiguous records
+		 * without relocating larger low-numbered zones.
+		 */
+		if (!wnd_find(wnd, 4, MFT_REC_FREE, BITMAP_FIND_FULL, &zbit))
+			goto found;
+		goto reserve_mft;
 	}
 
 	/* No MFT zone. Find the nearest to '0' free MFT. */
@@ -753,9 +764,19 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 				break;
 			}
 
+			mft_total = wnd->nbits;
 			err = ntfs_extend_mft(sbi);
 			if (err)
 				goto out;
+
+			if (wnd_zone_len(wnd) <= 1 &&
+			    wnd->nbits > mft_total + 1) {
+				size_t n = min_t(size_t, 4,
+						 wnd->nbits - mft_total - 1);
+
+				if (n > wnd_zone_len(wnd))
+					wnd_zone_set(wnd, mft_total, n);
+			}
 		}
 	}
 
-- 
2.43.7

