Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198990;
	b=ouotyYmQeXCI9zmmZ/WDv9R0Clucx5qk+jlapK/LpRlMPqA1yMiv1FXc21obW/PbOYcL
	 9s5EK2Ni8BY+1VkpN+SeZ3eSMzCdYhHAVyjGOORQb3Udu/hUZIzutWkcGL58wmDYQaFK6
	 RLlo3g2EZa571mx3749+n2PzHNB9GjHYma5qjP4y6NQCSncDOoV3gWAkysntnX6QUPU9J
	 M6S4fGlMX+HY6BDeW5Mp7dfugjtR1Kl9LM/6RQPmkwAh3Azv1+BP4BsDYBugEgI39UzZB
	 AjJx8BQpobw78En0pxKdnqZtUx7JeRpwMyyEDMAf76C1uD4eDkqi4fTI+1hjdeijEdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ptwMK85uXiz7K9vtZBfBV7XWanh8ne3SGdI4Xc619Cw=;
	b=eagzIaGOvP4Zr/dez9f3GmVyOk9srCGPAWEwUtTXqmvt89ReCk0iF9psJ2/ysoxnyUen
	 oiO3J3JdSmHxGM2SNjzxO3U03piWBWjzvugFxyvKY42s4uAhMGoYlu/5q+z4/OzaH/A3j
	 WG8toUe0HLD/p6+ljk8En5Dg9M3ezw/g7nKujp3QuzcIKRCeIWbjGPDm5wJnp+MWcCmZk
	 5o6heBgqN2LTZ+E2NlLrokJ5Y9kQiwOBiZPjNKH8lKuOHBlWP0JfAeTdLG3q4+LLRXL/7
	 ZWYWBRjJAZSu0whMAX2KGZBaNB0LkAN6tDJTUQAZwRl3cF43yEDZ11yIac0bxv4H+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fx21tWPY;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6036C606A32C
	for <ntfs3@lists.linux.dev>; Sun, 13 Dec 2026 21:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6036C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fx21tWPY
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1556250f8f.2
        for <ntfs3@lists.linux.dev>; Sun, 13 Dec 2026 13:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198988; x=1797803788; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ptwMK85uXiz7K9vtZBfBV7XWanh8ne3SGdI4Xc619Cw=;
        b=Fx21tWPYDa/kZ6p8RtLF8CL5G/S3p5kuPQiju48PFeeFYAdRaI7Gfy4n5agjIkD4x+
         TdsFbxP/NWrdQyoGaNzZtqJHsMU7BWNYanw7U6pP2bd8cXoBFBwnm+8uEwT48Bdc3yTj
         lEREVPDXi73YeAsZuKDf9xoaNNaHQrGThHdCUqX1/Jj9RxTc7kYTp8UB7Yv3ZaV2fjjh
         bCO+CgeaY+4FgmRlPsH3wekVmKaOgBFQbQjbc7DUhR0sTqMKmmJwgvVSSw4X3ncUhW98
         gBXcXu9tv+povnwq3JWnBSLpFygmgbSSr71n3RHX1dc0V9ivwr3/T51S9S+scym9t9GK
         ceog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198988; x=1797803788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptwMK85uXiz7K9vtZBfBV7XWanh8ne3SGdI4Xc619Cw=;
        b=RuuP3JqS7C+vDgYR7N9TYTRGhyEstVMhHMOEqWTpfYve06DPux8VHLIzsTRCy0rNE9
         xziNiTVhFYx1VD+mO+T3zp1eWVScuuNm/ByeZ6DHeuM3Y0Olp1IUlN1GZ4PaQQ6yVlqU
         TR2PmqEet29KodVUVqHVlm41Q4Eirp3u7mYdJ9Q4o3ko5IfbBMPj66KXvDqa0zTUSDY1
         QENbYTFolWpISaxyIXrMBxA1DNWgFG4hNp05rvh5hf/JCBmEvj6ZneQW5S0HBLV423ji
         Xq5NwNffxNP24b/jX3VyRDn1CkJCvpB+/PzNkMdvI4Jf7UiDfOGKGJlDqZ40+s4crhSK
         5qrg==
X-Forwarded-Encrypted: i=1; AL+hErGqZf1m0oGVOGE5y6Gcyl7/VNGhWCWhK+oE68BjDs6m/bHxTKbSXpqwvGr5BeELN2zxrqMEtA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8BpPNwfx2bIopg7dOXPn7eyZqq42qbsQf4fdjfdb6nmJ13T2/d
	JYCQeaGRc8xdRTkSFQ5j3YwSUxZOb7rrEfV4Xm8FlsSTx6WmFLxjxJAgkjnsoA==
X-Gm-Gg: AZFdTZcBVXP4TfuKJGXMxOB6lyhnb7aCIMDgwQoNMPSMEjrfsjRCg45tOIRcMLrz/ez
	4/o4PNsSpMMJWaoxY1Kha5Rxsr4WXuwPyVhd+oUL9uw4Fp5CoOKO36YLwE/9JXddQGMpxWPbyzI
	odKkJ8vTNclFyhZFeJzaljFjKSnh2ifzYZAd9dgGtA81pFdUhKZxUjbRhJ7HfGkijPPW9VffOcV
	RVBYEnOw+kDdoRQGepxaXeFgEMDIQp7Z04Hm+slCSQh4jwQAvaSUZgMzXUdpOClyfbRD9wihzkj
	ME04z+JfLYvrY1VdZt/3keHvi4/o/40m6uNsru3GJt4WPBxqVIX1YVRZPBr4cp/ChwdgVcU2mk6
	RLk30MrmWpIm39OQ0x/HeXImtX+hX3mxgRZFMg5OtpQEdrKmiAfnUGdzyIeP4yEuRnGlGi9iiMw
	Vdm5L/OLg6L3J98ggU0sSEZr3fqbL77rz+BNUqOmv1ixMdXlu08YcKIX4YA+bv6xeA5/tTBWGft
	TSYctEyUY9DyFinldWaL8OaI5avCEk2j2IR0alBpMIeBi2nhoLFyFQUqEyjwLNkuBd8lwDPvM7M
	xtdpldv/Sy4P2AGYedgyQJnHNpZFG/xDQQY8dqA5hh8Tx6z+Xc4eWCjad8Z0yBczsvZKR1WeFi5
	tp16Kg4koT9PTEQFmF6cuoQ022L0j8YCl4QgzyGA=
X-Received: by 2002:a05:600c:4e54:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bcc059a49bmr45621535e9.7.1797198987642;
        Sun, 13 Dec 2026 13:56:27 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net ([2001:16a4:13:60fb:7c67:245b:c05a:2df7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7f355eeesm58497415e9.2.2026.12.13.13.56.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 13:56:27 -0800 (PST)
From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
Subject: [PATCH] fs/ntfs3: validate MFT record geometry on load in mi_read()
Date: Mon, 14 Dec 2026 00:55:55 +0300
Message-ID: <20261213215555.91837-1-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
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

mi_read() checks only rec->total, not rec->used or rec->attr_off, but
later code relies on those fields. mi_insert_attr() bounds an insert
with "used + asize > record_size" and, when appending, derives the
write offset from used (Add2Ptr(rec, used - 8)). A record with an
out-of-range used makes that u32 comparison wrap, so the bound passes
and the append writes outside the record buffer.

Such a record can reach mi_insert_attr() as an extension record
referenced from a file's $AttrList, which ni_load_all_mi() loads
without validating its geometry.

Validate the geometry in mi_read(), the single point where every record
is loaded, mirroring the header checks check_file_record() already
applies: attr_off must lie past the fixup array and inside the record,
and attr_off <= used <= record_size. With used bounded at load, the
mi_insert_attr() comparison can no longer wrap.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
---
 fs/ntfs3/record.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index d7785f9e8e09..f40776f0b57c 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -118,6 +118,7 @@ int mi_read(struct mft_inode *mi, bool is_mft)
 	struct MFT_REC *rec = mi->mrec;
 	struct ntfs_sb_info *sbi = mi->sbi;
 	u32 bpr = sbi->record_size;
+	u32 used, ao;
 	u64 vbo = (u64)mi->rno << sbi->record_bits;
 	struct ntfs_inode *mft_ni = sbi->mft.ni;
 	struct runs_tree *run = mft_ni ? &mft_ni->file.run : NULL;
@@ -171,8 +172,11 @@ int mi_read(struct mft_inode *mi, bool is_mft)
 		goto out;
 
 ok:
-	/* Check field 'total' only here. */
-	if (le32_to_cpu(rec->total) != bpr) {
+	/* Validate record geometry; callers trust used and attr_off. */
+	used = le32_to_cpu(rec->used);
+	ao = le16_to_cpu(rec->attr_off);
+	if (le32_to_cpu(rec->total) != bpr || used > bpr || used < ao ||
+	    ao < MFTRECORD_FIXUP_OFFSET_1 || ao > bpr - SIZEOF_RESIDENT) {
 		err = -EINVAL;
 		goto out;
 	}
-- 
2.43.0
