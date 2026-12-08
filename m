Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719531;
	b=JF8NAX1N2t1rplY28n6gyLMtW1GTblNkqxpDgQIU6qkQeVKxrvnt4AQSiQh0rR+9/9ev
	 9QTLQejCT+AY08R69oxDCxZE0jvsvJ/M0tpFawPXIb16RuCH64ayZ6saj5YQmuv+51ru5
	 Wj3Y7hXcVZCt/dTt1H3g7PLJqFfNtMSIe3BB08Y4IJl83ySpF/nJ88vdyKwQEuDZ4PfsH
	 krKeNlcXrpbwLln80y+7tH47TQPFdJodnnLH1bss1FiXwQDjhULP5moikT4tHHlVw1qH6
	 yq/qE0hIu09aWZO7axGlgrXYaFp8sEnuUUr9GQW1c92recwrPLTU3Sx0N/jvRr9JR7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mno3BkotpxLK9RANpqW6DvNayiUOPsirqO0w+a8FHzo=;
	b=GOumWdPN+MP4IhwacgsKgukFeo0/CU3rwLDFfQj/nOF4GnlZka0cDI+LmYvB5OgoTJ+A
	 +USCtlMgvKLy5m+iVM2sct0sNWPhA8Fl9atPRtSo4f9h6PermA88XEkIR4yZLVdgctURZ
	 0smau1NcSbe0XzABFLe5opOs/DTlcGbKmlgskr1L9omWhbDjp4Zh/9OLpy7IQD7Vd56uu
	 YuOtHuDypemx80wc8UkagFOyXrw/T0Z0gMMpgmXNugpSLoOOtkAL/X1F3dffznMsny83G
	 zcUrrRkZWSUL0FedgvrGI796yFvjHRhbiczzGZy380VCYbVqXmXdrM9OKaT/z3hdUdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=exZTTKlF;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8605D606A330
	for <ntfs3@lists.linux.dev>; Tue,  8 Dec 2026 08:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8605D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=exZTTKlF
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso1253960b3a.3
        for <ntfs3@lists.linux.dev>; Tue, 08 Dec 2026 00:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796719530; x=1797324330; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mno3BkotpxLK9RANpqW6DvNayiUOPsirqO0w+a8FHzo=;
        b=exZTTKlFVHKCojLZAyePfY6NC4B1fM8CcXIZ5SDl6z/4tj2HFgi6Kwt+F8EmVGIE5S
         ZDjvLlzis2c8QA/GPhDGFAmWRokFSrs5i4HZvTSlm/mv5G7TJSh/lC46Wjhexvm3L8pr
         XOUCpiB/sMX/7NC3mkmgQa1sgMDLME30CI6Ns=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719530; x=1797324330;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mno3BkotpxLK9RANpqW6DvNayiUOPsirqO0w+a8FHzo=;
        b=bJcHfwHYoRD01koa5usScxeemmuUAccEs1Zyszzwm0ztaiLe8bt759qYv6UfLdIbXj
         M7nQhZNdd/HrBcpczn2Ix8Ttg8ryg1U8L440TOA53byEi3ey+ipdAtwv+Yv5npTFbBFq
         dx2oht4CvXo5ClgHGyXMBxXmaCXtEbqZWeXZ/5MQ6OXYjY6b/raAzcGGXX450YaMAUHi
         5SSpyC5Kz+izJv5JrAyi/EM+g3KrXgBXy5D07A54ASvsXUeMPTYlYgiyuJVnk27z0a3O
         sdFFyQNKNYZCE5hYdR+nULj9GsWsYE+3RYvAWbtorjuHRvMCk5YNtIHdwHuybZ9I98kP
         w3Gw==
X-Forwarded-Encrypted: i=1; AL+hErFpPjqwjwCl3AFRyj4gP7qSDFI1uNAdX2DpvA2jDmhSnuwXlFCsK69oV1Yi3WawDYFTRCwOAw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9kISxcOKUNAORqY+kvzz7wHVPysmNE4pJDK7iq6Q2wAxd1aE/H
	L7CCXMbQEcfPE7d00w3g5WHsyCN8PGz2J/8qBYbGG+3Xbsz8X50Iy2RqLHhTRV4Wu50=
X-Gm-Gg: AZFdTZeOk9sz4vzVOJMushH1Whu69ChqEbvjlbm2HCxHPL+A1CvzIMe0IThqTQbX26d
	y8+gDPja3vZ2ke12VqtP0tro/DMrfTp84GmAPQgOO5ih7JW3fk5JU2SOf4pcwScc0x6eEGK+O0J
	MO/p61dBOefK4GrhVZwP8sV8Kra0IA7wEbaJK6HNBiDkrGZ2XszPQvD2fy0/GongBdcYUdKYAad
	KxS/+ndPXO1myVkVjja37Pxabl2jG32l0cs065hc/k66Awvg0Fx+GLft4dm6nk5qRwTMqcDexKu
	Rm3EvXQp5xt22lh4eE8yENhgmuXaPcyLiYUIG7c6AMxpR96rjHT4+H8XauUOflv7xmi0Xp++GPn
	UajLq/D8bMRm2hj+D9sUmGvCcz38UcnkThiGSVoDvg4q9kwTRFgsMpv6u73Zd5ZuT+cGh03Bqz6
	CWvxDwguCDTxnIxOrwP+gY5ZDcBySXhEALFc5Wcc/XEsXgyXWgLBurnBr64op6vJ0b1zXceeuc6
	YGI73LqQoP54YS697pr6D/Q8ZjxLeoWXPZQgs1DWenzaQVTHD4jrtzrxTBKhuzT3bgXOZmWsdFN
	v/G97PfUSstq0KW/hm+DqJUTFa6x9KUxazscRejH6yU/Du92pr2wsXNQhHZTaJG8CbY8cYegh8v
	HGoebxKmq5Y1RizAZWB1igmiiLFZAJtBlDrSFfyWjGVIvSnYf2W5s8tTaoqLCPgKPOYnaw/Huc2
	69EZ5IMRaxNA==
X-Received: by 2002:a05:6a00:158c:b0:8e2:4cfb:d156 with SMTP id d2e1a72fcca58-8e24cfbd66dmr4076115b3a.31.1796719529868;
        Tue, 08 Dec 2026 00:45:29 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13882c8asm7350190b3a.52.2026.12.08.00.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:45:29 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: clear an open attribute's name_len when it has no name
Date: Tue,  8 Dec 2026 14:15:25 +0530
Message-Id: <20261208084525.3879597-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

log_replay() keeps the name of an open attribute in oe->ptr and its
length in oe->name_len.  For a version 1 log it takes the entries as
they are in the log, name_len included, and sets ptr to NULL: for the
open attribute table and for an OpenNonresidentAttribute record without
undo data.  Only the version 0 conversion clears name_len as well.
Unless the attribute names dump gives the entry a name, the loop that
reopens the attributes then passes the NULL name and the name_len from
the log to ni_find_attr() and attr_create_nonres_log().  Mounting a
crafted image whose OpenNonresidentAttribute record has name_len 4 and
no undo data:

  BUG: KASAN: null-ptr-deref in log_replay+0x779e/0x8c30
  Read of size 8 at addr 0000000000000000 by task hunt/9470
   __asan_memcpy (mm/kasan/shadow.c:105)
   attr_create_nonres_log (fs/ntfs3/fslog.c:3091)
   log_replay (fs/ntfs3/fslog.c:4926)
   ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
   ntfs_fill_super (fs/ntfs3/super.c:1470)

If the file has an attribute of that type and name length,
mi_find_attr() calls memcmp() on the NULL name first and the mount
oopses.

Clear name_len together with ptr.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Needs a crafted image.  Tested with KASAN on d70570cf8003 (fs/ntfs3 as in
mainline c3500c5ef648) and with next-20261204's fslog.c on it.  Before,
on each: this report from the image above (3 of 3, 2 of 2) and from one
with name_len 4 in the open attribute table (1 of 1), and the memcmp()
oops from one that opens the root directory's $INDEX_ALLOCATION (1 of 1).
After: 0 of 14 and 0 of 7, all mounts succeed.  With name_len 0 the image
mounts on every kernel.  Reproducer available on request.

 fs/ntfs3/fslog.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb5869..0136f3d5a05b 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4492,6 +4492,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 		}
 
 		oe->is_attr_name = 0;
+		oe->name_len = 0;
 		oe->ptr = NULL;
 	}
 
@@ -4809,6 +4810,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 		} else {
 			oe->ptr = NULL;
 			oe->is_attr_name = 0;
+			oe->name_len = 0;
 		}
 
 		goto next_log_record_analyze;
-- 
2.34.1

