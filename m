Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204014;
	b=g22caAT3rwIzqXQ05eV7dr1oyHMlro6qK4J4cKVn//2kM2sSEDYYDQK5C4lqircdqkxv
	 unZ2oO6UhZKMZ37fairQJ+3C/OYDac6yKHI4GQ1+eoJpN7SzOBsW3ngOdKRZ+4j8Ytn9E
	 3Tqz/xvw8q32d01QAcwt/wQ2dUQkIQsLXSUdIbRwsTfDlp4elQRkdr258GpSrLXJAGmLE
	 7t5s93UktyDK8NWAtybWNBmSZx1EqSmm4RnEfzqpq4S2wrXp4es2G0zslrTE0x4A3mnLj
	 0kDpkkp+D3ZVtv19F/IdHo2q1thXJzueNtqwzmCj/qA3LkBK3gCYGwH49A6mokM2EWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204014;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=GpAwhzEJnuL3k4YR5n8Ba6/dUxIQ6Tqc0UIcRFCg0xk=;
	b=v+WqfCUSgirJGFXdMg9XLGUgcU1M1zBAUqLM7of2OyVu/1iDDewmAiGYjOroBX7WHTa/
	 6WI8loK6AELbf2OsdRqLIcfa4UjnMRW6kZoFIMsiSL4LiuoM8vhQf4zxvSnCsOsb/bIG6
	 CVVE4SZVfaVbfpPKhzys2bmdlLeZHmXUflcKX90nAUt/XjcJrIYBgPYKWN1eqd04RF9a5
	 RcNAup1VkEXGnnTB0Qg4EadoHaE4duhRqBjqQp90fm5m5cuZwAz9mOqZmqoPxeMQgg5H3
	 aHztWzVNSHg2Oe/iOlEk1MNguhxI++oxeI7x33B4fz8MNu2FV4cRXzkl0IATiuxUvLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="bJDHThn/";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF81606A31A
	for <ntfs3@lists.linux.dev>; Wed,  2 Dec 2026 09:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bJDHThn/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Gp
	AwhzEJnuL3k4YR5n8Ba6/dUxIQ6Tqc0UIcRFCg0xk=; b=bJDHThn/wIG6Cdv2Sk
	jpniOCxXpCDOavxC+h64v5BE4U4/N7VjBB7TAK6Ms0MQkzjQh+wK0Cj2rmyRUA6M
	V0zcCryMUjvOBRigjkPjz3md+gMHP7g8RNZgtiGxM3TZsH4l3vwersrux5k7Spbe
	Hu/dRQN76dzbXXFsvzfyw9GhI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3X9Xk5Q9rNgT7Mg--.20961S2;
	Wed, 02 Dec 2026 17:33:26 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] fs/ntfs3: Fix a buffer head reference leak in ntfs_trim_fs()
Date: Wed,  2 Dec 2026 17:33:24 +0800
Message-Id: <20261202093324.19800-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3X9Xk5Q9rNgT7Mg--.20961S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw4UXFW5ZF1UJr4rZw4DCFg_yoW3twb_JF
	y0va4kA34UXFn0yan8Cr909rW3u3WrKw4kJrWIvFy7tFyDXa95ur92yrs3trZ2grWUZF1U
	J34vqryxJw1fKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUYii3UUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gZRv2sP5eaJ4gAA3K

ntfs_trim_fs() obtains a buffer head through wnd_map() while
scanning a bitmap window. If ntfs_discard() fails inside the
window, the error path bypasses the corresponding put_bh(),
leaking the buffer head reference. Call put_bh() on error path.

Fixes: 3f3b442b5ad2 ("fs/ntfs3: Add bitmap")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 fs/ntfs3/bitmap.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/bitmap.c b/fs/ntfs3/bitmap.c
index 52feb3504d5b..fc6a4135c3eb 100644
--- a/fs/ntfs3/bitmap.c
+++ b/fs/ntfs3/bitmap.c
@@ -1471,8 +1471,10 @@ int ntfs_trim_fs(struct ntfs_sb_info *sbi, struct fstrim_range *range)
 			}
 			if (len >= minlen) {
 				err = ntfs_discard(sbi, lcn, len);
-				if (err)
+				if (err) {
+					put_bh(bh);
 					goto out;
+				}
 				done += len;
 			}
 			len = 0;
-- 
2.25.1

