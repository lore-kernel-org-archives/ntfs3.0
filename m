Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134704;
	b=sCaiHstG00wBlU/k8JFYte2BJylN5wZgeMxmBNhh02O4P9weKxRNB/pGSu1wThETItjb
	 u+SpcetLoJ5iLDdRD+C+MM2WAHfvHyDFPiqhyj8KJcJtcsn6938h7avHv28Z38GwfrduX
	 JwsG/P4yvCbPFIaTpw64COiYjOA5/hmHtFjoC8dAuPjd5jVgn+huc1oe8X52ncTQT5fWE
	 e/XSpdiqnK6LesiFHxSb0ic2lNb3Ws7AGKfs5+ki91bLq09CK7ZZKJ2+otcmsX31WAQSe
	 tSOAHaHW3iKIzjcLl9eRNSOxgRYqQHxQ9xhtSL4rrFrstiRrfjmawAnWCrGHDvAZIsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134704;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=llMg/XER0gN/NaXgMqHd8erxvHiN3hKlRlaxiaEzx0M=;
	b=0OQMWV/R0J1eOOVSMWCovWwbETMWhAVZb5MVGjjHlumX/8jEGWXYHfrWDSgJvtp3ic8j
	 74J4gASotBOgTDgAPZL916oZiTyR1RBWbHcWs6iqpvoXacX3fneJO36kEZpioVnjk0+oV
	 2cWekqiQgX+DbET1OMhFRXfazEUwsCfEcgjXDkyS4lzlfIjBa/MM3Uxp70Xow8PvWskPI
	 /bZgBXtKBDfRtMadsXUxCQ3LjN7jsGZo4ev1EEgbuNFgdAu6XHNT/+64gfS5K7i/it2K3
	 HPE2YfemRB0WTl3Eak3XMr5/22qjWCMLIt+WDpSYYvQTnuutcr8TChOB9QX/nnN2Hpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eVHWJzs+;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73109606A320
	for <ntfs3@lists.linux.dev>; Tue,  1 Dec 2026 14:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73109606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eVHWJzs+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID; bh=llMg/XER0gN/NaX
	gMqHd8erxvHiN3hKlRlaxiaEzx0M=; b=eVHWJzs+AZWQp2cLDXghIWCqwUztrLb
	gsFzs7ALPD5yDgr8z1aRTAyblsR6zF4tYwHc3lcH0H7O7Z9WuhIvhYl09ZtbzC82
	RL1o4KEKqtYH6i4QAdH/6TErYSmXxUkOs77igRo49odspiFZS8OkTJlZ5yZRJEwt
	sOeqN99D4JxI=
From: Shawn Shao <shawnq1@163.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH] fs/ntfs3: reject undersized log replay buffers
Date: Tue, 01 Dec 2026 14:18:15 -0000
Message-ID:
 <179613469562.187341.13042886466841481819.1796134695.2-1-shawnq1@163.com>
X-CM-TRANSID:PigvCgB3nS4n1w5rXnmRJQ--.9687S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw4fuFykCr1ruF1DJr18Xwb_yoWrWryUp3
	yvyF45tFWYkw13J393ta1Yg3ySg397Ar15KF18Jw1Iva15twn7Aa4Ik3s0v3WrXrs5WayY
	qrWYy3W7Xws0vaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jU73gUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8glebGsO1ymIZQAA3-
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list

Hello,

During $LogFile replay, do_action() derives the read buffer length for an
ATTR_ALLOC operation from the redo payload or the logged cluster range.  A
crafted UpdateNonresidentValue record can make both the redo length and
bytes_per_index zero while the cluster range equals the cluster offset.  The
computed length is then zero; kmalloc(0) returns ZERO_SIZE_PTR, which passes
the NULL check, and the following four-byte probe of buffer_le faults at
address 0x10 during a read-write mount.

The patch rejects underflowing or unrepresentable fallback lengths and
addition/alignment overflow.  It also rejects an ATTR_ALLOC buffer smaller
than the four-byte value read by the existing probe, marking the volume
dirty and skipping that replay action through the existing dirty_vol path.

The reproducer uses a crafted NTFS image and mounts it with the in-tree
ntfs3 driver.  Two independent non-KASAN baseline runs fault at the
ZERO_SIZE_PTR load.  A redo_len=8 control and an unmodified image
mount without fault.  The fixed-kernel positive image is also included in
the verification; the malformed action is rejected and the kernel does not
fault.

The issue requires a crafted filesystem image and a read-write mount.  The
mount operation requires CAP_SYS_ADMIN; I do not claim an unprivileged
user-namespace trigger, information disclosure, memory corruption, or
privilege escalation.  The demonstrated impact is a kernel denial of
service when a privileged service mounts an attacker-controlled NTFS image.

HEAD commit:    7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
git tree:       194227446ae61b4971eea1b7bed06856fe3cc477
source version: v7.3-23903-g7cd8495c0f162 (Linux 7.4.0-rc4)
compiler:       gcc 11.4.0, GNU ld 2.38

The Gist contains the image-log builder and verifier, mount PoC, kernel
configuration, baseline/control/fixed console output, patch, and full build
and QEMU instructions:

    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/poc.c
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/craft_log.py
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/verify_log.py
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/kernel-config.txt
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/console-output.txt
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/fix.patch
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/repro.md

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Signed-off-by: Shawn Shao <shawnq1@163.com>

Thanks,
Shawn Shao

---
fs/ntfs3/fslog.c | 16 +++++++++++++---
1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb58696..69ad03b40ade8 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -3262,12 +3262,22 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 				bytes = t32;
 		}
 
-		if (!bytes)
+		if (!bytes) {
+			if (lco < cbo || lco - cbo > U32_MAX)
+				goto dirty_vol;
 			bytes = lco - cbo;
+		}
 
+		if (bytes > U32_MAX - roff)
+			goto dirty_vol;
 		bytes += roff;
-		if (attr->type == ATTR_ALLOC)
-			bytes = (bytes + 511) & ~511; // align
+		if (attr->type == ATTR_ALLOC) {
+			if (bytes > U32_MAX - 511)
+				goto dirty_vol;
+			bytes = (bytes + 511) & ~511;
+			if (bytes < sizeof(u32))
+				goto dirty_vol;
+		}
 
 		buffer_le = kmalloc(bytes, GFP_NOFS);
 		if (!buffer_le)
-- 
2.43.0

