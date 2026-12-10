Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917076;
	b=Tf7vdv3J9whHvjpXm16gFU0fAbN8y1n3nu0Fppee4Q5McASBjd7YR22MAihqylTISC0R
	 RrtjpS99B6butNXM5VuoTcSFFGxmvyaqLIYap/cOccCExBvD4XZUKLjDnU5CaN2H0F+OP
	 u3U+9fH8AIE9FMEKGjFk4vpBdwXiLqEptnfEDcdGNfIvXM//x6Ed7ldytu/6BZpibBWuQ
	 UgD17TC7fksTe7Sv2gdP4czjD1MdKUJWaLONAfru6h8pvLfKhilLBWAH4Le/L7KMFJVX1
	 ixvXDGrMMG7ADk/vnObtE7r4q7PC8Vju0NBEwMCI2sYIRnFTcEQF9GNhxnqllBh9KGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917076;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gi0enpEYNu4g83j2L3j1ido1bN4KtG+ikPr0OoS2HjQ=;
	b=GtNIhvpt3r2cagUMcOLGkYqkgff7sRiYI6VC5k+R49R8LL8R7lYtyWD7IKdy26ItVKs6
	 whoIyCyFEfGChAzu2qpHUML8BhdsQIdfk+wTOgPO29lnfJvrhz58BE5Y2tDi8EpXQVJ3o
	 nU8xDE5m0J81NYLaJIIW17Jagh0CFHjEqDkyMMCDqbOT69TpCJR6I8bTrhZSETQQPhHQT
	 C+DA9Qsh2U0RepKYdQJ9jLI2AMgv5fwvuzJmDCqbO3SdbU8U0XBWUaLdYSqU8cHPwquKk
	 MA/bHpjVmMXUkRecx+eV3W9kJDJiyHkN5BC6fsn0Dj4KZ+7Vw+gM/+MZzUojhyC6h1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZUy4OmRD;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B18606A335
	for <ntfs3@lists.linux.dev>; Thu, 10 Dec 2026 15:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B18606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZUy4OmRD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=gi
	0enpEYNu4g83j2L3j1ido1bN4KtG+ikPr0OoS2HjQ=; b=ZUy4OmRDbf/OeCSNtP
	pRtCS7Xl86RlNk2VCwL+q61e3tKOf+vMU9W1asnTm62wx+cMCDpCiZBnNzTaKy+5
	MkwAnZB5/G9e4ZoFJRPJuuUb8x/6dJ/VHC7qzOPBsbz8ObUdahW8Le5pfjlBUeAF
	RKivwqVefBAxLXQfyrhABfT24=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgA3_plNxxpryDZTLA--.35421S2;
	Thu, 10 Dec 2026 23:37:49 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev
Subject: [PATCH] fs/ntfs3: validate resident WOF frame offsets
Date: Thu, 10 Dec 2026 15:37:48 +0000
Message-Id: <20261210153748.577922-1-shawnq1@163.com>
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
X-CM-TRANSID:PygvCgA3_plNxxpryDZTLA--.35421S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXr18Cr43Aw15JrW3tw1fJFb_yoW5XFWkpF
	ZIkr97Xrs3Jr17CwsFyF48Za4ayw1kWF1UKFW8Z345Aasxt3WIg34xKr9Y9a48Jws7Xw13
	KFZ0ya13uFyDWaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRXAw-UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0A1mdGsax03HfwAA3M

The resident WOF path derives a compressed-frame source range from offsets
stored in the resident attribute without checking their order or validating
the resulting arithmetic. A crafted pair can make the decompressor read
32 KiB past the allocated MFT record buffer; an ordinary file read then
returns bytes copied from outside that allocation to userspace.

Reject reversed or oversized frame ranges, check both offset additions for
overflow, and require the resulting frame range to fit within the resident
attribute before returning it.

Fixes: be71b5cba2e6 ("fs/ntfs3: Add attrib operations")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested on Linux 7.4.0-rc6 commit 07aa4b02beee4a457f4d96b3a26d1a51faa2538f.
The KASAN run reports a 32 KiB read starting 488 bytes into a 1 KiB
kmalloc object. Two no-KASAN runs returned the full 32 KiB frame to userspace
and contained 8,975/32,232 and 5,120/32,232 nonzero bytes after the object
boundary. A UID 1000 reader on a root-mounted volume mapped to UID 1000 also
received the full frame, with 189 nonzero bytes after that boundary. The
control image was rejected. With the patch, positive and control reads
returned EINVAL without a KASAN report. The patch built on current HEAD;
checkpatch, git apply --check, and git diff --check passed.

 fs/ntfs3/attrib.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)
diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 805acc3ed8693..44e0eed6eaff7 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -9,6 +9,7 @@
 #include <linux/fs.h>
 #include <linux/slab.h>
 #include <linux/kernel.h>
+#include <linux/overflow.h>
 
 #include "debug.h"
 #include "ntfs.h"
@@ -1590,7 +1591,10 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
 	 * Read 4/8 bytes at [vbo] == offset where compressed frame ends.
 	 */
 	if (!attr->non_res) {
-		if (vbo[1] + bytes_per_off > le32_to_cpu(attr->res.data_size)) {
+		u64 frame_offset, frame_size, end;
+		u32 resident_size = le32_to_cpu(attr->res.data_size);
+
+		if (vbo[1] + bytes_per_off > resident_size) {
 			_ntfs_bad_inode(&ni->vfs_inode);
 			return -EINVAL;
 		}
@@ -1606,8 +1610,18 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
 			off[1] = le64_to_cpu(off64[0]);
 		}
 
-		*vbo_data += off[0];
-		*ondisk_size = off[1] - off[0];
+		if (off[1] < off[0])
+			return -EINVAL;
+
+		frame_size = off[1] - off[0];
+		if (frame_size > U32_MAX ||
+		    check_add_overflow(*vbo_data, off[0], &frame_offset) ||
+		    check_add_overflow(frame_offset, frame_size, &end) ||
+		    end > resident_size)
+			return -EINVAL;
+
+		*vbo_data = frame_offset;
+		*ondisk_size = frame_size;
 		return 0;
 	}
 
-- 
2.34.1

