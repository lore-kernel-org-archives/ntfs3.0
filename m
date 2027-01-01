Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813725;
	b=S6zZTe+VXga2sWfHJzek1cdxO93FYeaMxRwcbFdcv61AagGbKp+8P3aTZAugsisoamxl
	 ognz9ZWGGJc+v6u3JqIbfBWWe8CDMrstzCU2j5bckPnuD6vvyPvua6DYUASEUyZC63nzQ
	 odcHBZj01XRAV7z5xTbZHbgDjoJkDgJHTs+mqh2/5D4Y93gqcRnh9vrJGhY3blrGTrzsy
	 H9anzNdjj9xDvU7PV5Eu77PaQcR6Rc9OuoE7y1/Z3aUZQIEzxrc4znRvEnHnUPUtYeCYY
	 5EQpjn/DPVB06bRqdLx9484paC+CN8PiTbn/UEYGr12NvhFf2qRwVE5mEr1TaNZy0bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eZrwnTgXN7bOJ9Ws7+txkF3364NfypymtR4U6slvk7I=;
	b=LN5dmQcpRnVTqZmcVbJzZNlpKGNpTFUxYrW7zNyDXofSv1kHLHZb5ALBQP0lrrpyivar
	 GTVDeu+LVLoOSgkOFmDY+ZMA9hvbtZzKZlTlZQrM/HYfSmHuqLtkfdUU7hp7DNbdhSdo4
	 KzRe09xpEZbPKTPTCE/kTzV5a+mTuTdOkh7RAJNmgKeD1rLJ+/0Ixi1HipWfBX+oirNxi
	 8R7QEI6ChNHRfAEOR1SE2t5hgZPtXrw6ZLuqbFfdc/kiIH0z161p0QvdD4mevJI+T/QWw
	 dy5glbXqkhCqdP5aa5aJkPa38zshOIJHP7FEPA1SQQMrAcwPI56fVWL51kjnWohlxEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhxcMiQl;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740F6606A687
	for <ntfs3@lists.linux.dev>; Fri,  1 Jan 2027 14:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740F6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhxcMiQl
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7656669f6so51152285ad.3
        for <ntfs3@lists.linux.dev>; Fri, 01 Jan 2027 06:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813724; x=1799418524; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZrwnTgXN7bOJ9Ws7+txkF3364NfypymtR4U6slvk7I=;
        b=dhxcMiQlEwOrIHGKHbFqx2Nn4vSCWx+E+4dWBbDzcyr9eW/5teHAYWsF9O3HRvqbEC
         6aSE4LTySEoj+h90Ls8mf/1KuR3yaAMdzAa3jbaCpwAk1eiPO5csISfmTBOE1fGH02XP
         9hRSGf12YkhAwkzd4rXLpoqk7ne9G3sWB0+BHHikeo5RmH50i5iEf8tXllx6pahbT7TH
         VoQCYx4udhfquSiVQeWJDyAWpPvBMApuRavLQCS3Og+aLECkWDy2TbhUAQTQj1Zh73Ji
         eWksXOoEixlhpn73sbRrkkpbek+jXFFCbZfDxL2kw18Rt56bsxu3bOm6XlfhdQ0F9aV+
         vlRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813724; x=1799418524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZrwnTgXN7bOJ9Ws7+txkF3364NfypymtR4U6slvk7I=;
        b=xj6eH99UzToDPuI+vjDFrRcR72DdRWg6gVf+AMkONXbV0ERbjsS05Ix5OSWcUnVjq/
         RrIUpOSO3NJMyd6oDRK/8wlu1ZnoO1SGGK3lDenNEP6tehkS7lAr5ZmyIH1sPEj+8wJO
         VIBItDN9kAzzWRk5gOrhgQxjCccjsVZAFD+LDYrvjQbqIQlo3ZsBkAYaS1mWeIcoA/po
         pmZFSKotcoeQTyzD2wtf483Di9NRKvMnvNTadYU5vE7aIXgexxdGKMzQQOR6OOqYadQk
         k91SWMxthaMxVFQrme+qf7izhyVb8keYh4OmckcIdG0AvdbrdA7Mazk2v6dxiYP9nMWD
         rDSQ==
X-Gm-Message-State: AB4q+uF9Jzi6sPCbbrTG5UwtQwZ9afoTUrkgR60TtErBTGl5pAMEUcQ9
	WW/cYwvXbOdVCJn3I+6OBDIcknww1mZzG2MM2dD+K9LV4AvbzVws8D0NxV19Lw==
X-Gm-Gg: AZFdTZctfwo91xoFBrXU73eVAbKJHGPTVpIXmrjQYPNXrVXssTDQmQNZdZWeFa4PqXA
	Vdz9axSfzYs88mP0b51EzVDe1tzNWHNwajDY2dZdnQTpx0cL6aByN9zIKf17yatizosv2e5sBM6
	gLv/fP1sXuBWsBTj1ybOQisuiJLL2J5y8o+jTeIalBRsSbaP5xmXuPY7UBqu8kZf4Y7NXk06kv9
	em5YMdgE8T9c7So4qY9DkcjkFH0BhVutubO/t5fTd6WA9s7YViyaX7In3VvYk9g613fbff6vD5J
	FLUPJ2XOQqyi7G4U+OpFJqkBLVYFglpN9UhAPxhqkF+MuNecxaDEy8s8W3BOWk/whD/fAMCYVwt
	AFtu1Al/utCAPcuVnaMEnWBaGlaibURYYQeOpPgtUUjhBqyZGFJocb4TjNQY1BV8qjDa3fnr08T
	nw74k6x5sXcxRH+g7N1t8wn9QCyBZAp08bt2Anjd2xGY4DHKb5b1z+8QE6y0voW+dFPvMEegvf8
	3hs60ZPiyhVaLOyYtu+gu9QQHLXU8wkBDvsgnjMTWliCWAR6TEEubSdeLmNJdIJoQe8klLV7C0J
	p0tDHj+6H7k1GVyBvLxL0nP5BB+jQrp5BPuaFB6o4cyD3oHmaq7ANJ8R7P9/S+ztVCs=
X-Received: by 2002:a17:903:37ce:b0:2f8:8b37:5191 with SMTP id d9443c01a7336-2f88b375212mr52646515ad.42.1798813723571;
        Fri, 01 Jan 2027 06:28:43 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm191307705ad.47.2027.01.01.06.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:28:43 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH] fs/ntfs3: refuse to read compression frames smaller than a page
Date: Fri,  1 Jan 2027 22:28:38 +0800
Message-ID: <20270101142838.3534143-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

ni_read_folio_cmpr() and ni_decompress_file() allocate frame_size >>
PAGE_SHIFT page pointers, which is none when a compression frame is
smaller than a page, e.g. LZNT1 with 512-byte clusters on 16K pages.
kzalloc() then returns ZERO_SIZE_PTR, and reading such a file oopses
when the folio is stored in the array:

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000010

ntfs_compress_write() already refuses these files with -EOPNOTSUPP; do
the same for reads and for decompressing a WOF file.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
Tested in QEMU on arm64 with 16K pages, on the Paragon tree at
6ad211033e3e.  Compressed files written by ntfs3 on 4K pages:

  clusters  before           after
  512       oops on read     -EOPNOTSUPP, warning
  2K, 4K    contents match   contents match

The WOF path (ni_decompress_file(), and XPRESS/LZX frames smaller than
a page in ni_read_folio_cmpr()) follows from the same computation but
is not tested.

 fs/ntfs3/frecord.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index e0a1aa6b6d20..07c85b365ab0 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1957,6 +1957,13 @@ int ni_read_folio_cmpr(struct ntfs_inode *ni, struct folio *folio)
 		frame_bits = NTFS_LZNT_CUNIT + sbi->cluster_bits;
 	}
 	frame_size = 1u << frame_bits;
+	if (frame_size < PAGE_SIZE) {
+		/* As in ntfs_compress_write(): a frame must cover whole pages. */
+		ntfs_inode_warn(&ni->vfs_inode,
+				"page size is bigger than frame size");
+		err = -EOPNOTSUPP;
+		goto out;
+	}
 	frame = vbo >> frame_bits;
 	frame_vbo = (u64)frame << frame_bits;
 	idx = (vbo - frame_vbo) >> PAGE_SHIFT;
@@ -2045,6 +2052,12 @@ int ni_decompress_file(struct ntfs_inode *ni)
 
 	frame_bits = ni_ext_compress_bits(ni);
 	frame_size = 1u << frame_bits;
+	if (frame_size < PAGE_SIZE) {
+		/* Not via out: that would mark the inode bad. */
+		ntfs_inode_warn(&ni->vfs_inode,
+				"page size is bigger than frame size");
+		return -EOPNOTSUPP;
+	}
 	pages_per_frame = frame_size >> PAGE_SHIFT;
 	pages = kzalloc_objs(struct page *, pages_per_frame, GFP_NOFS);
 	if (!pages) {

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
-- 
2.43.0

