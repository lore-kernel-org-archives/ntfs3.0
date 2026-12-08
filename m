Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692813;
	b=NEb98inuwE7BP2E/zX9vH5Q5FftfKxJJSdND5uWOSwHjWShMCJPPBmLloHUzoVEAWRJE
	 J7EECotRhocJqMZia3HowcpbsTPwn6hLnrFwc2kyrUI/gkPeYEjviox5Q7a2ibZVuLSqg
	 nbuzlJcD8TbnMxQEsMTtG3EfVZfWkv6Ie3RdolAZdLUXIVk44K8ucfIUPB9PYgEa0Qvlx
	 VQK+uYL1lAEU+nLTce7Xv7CGIOTFSvE7NB3n16Yzu3q56FJMayt3yc27IA6nZ9NytWqDp
	 g0GYkju0CEHnN35bWgoAowdR/naa3/J/97uZY/vb2kjG8cEDFf2Hwbqnax61kQOsOqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2MJzIlqDWpmfpD2diRpTCi/ak5as/69t+AhEYii4T/s=;
	b=F6JoD1dyl4NcqP5v40aXDC4QKq7Pp5YAEHOzfJPQBK9TmvenZH1c0YvfQ0oqM9HeXAav
	 JENkKu2K8iWxT1peCQ6bVkJtxA4ZGgFPsxNtd7y27KHtuTywnjacEMdqTyxKOF1gP7dAm
	 Zb/tPIWbEdUfmp8t2iYwDm7g6ywH2n6PMVOW5XSDmOEIy08RgvF8AmiMH32mSJoue7iuM
	 jACYp+1EQAKihM215eaQYJMg3fY9kjhM8/nEeyo9sEkp6Jj4qU+3tnyvrEZEOQFmu/JFU
	 6PlwfAW0p4AgGDCf1F81qSBjhAuzGVMgDdYpSviJnm2iyaR2E0JjR1k4ayv24C/4JRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=JlqYmhRS;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2524606A31D
	for <ntfs3@lists.linux.dev>; Tue,  8 Dec 2026 01:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2524606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=JlqYmhRS
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so422985c88.0
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 17:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796692812; x=1797297612; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2MJzIlqDWpmfpD2diRpTCi/ak5as/69t+AhEYii4T/s=;
        b=JlqYmhRSuC0t982OySCQXTCX3uCo9Wag5o/xrnRpyuIrdgaSY94stehHSQzPoYOzNJ
         PyK5RqOOA3SfHPvdjzl0qQGm8i5V8mjTR6HP9Sb8W+d8MFalEiXX6tSV151kg5BW1JKo
         TTpEcrU/UfqX4QWYmkCJwqhXTtLasCRUIf7Ck=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692812; x=1797297612;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2MJzIlqDWpmfpD2diRpTCi/ak5as/69t+AhEYii4T/s=;
        b=MLlcei/rXntq4hqH8cF6sMLS+bF91UYVI0yLzBX8++3ihb6Av648Uc96xl5vY3lGRQ
         UHKXHedGlemVSKGpNZ+7pJtyreBY5duz1ztXGYNcAj9Ki8v1e5foUnVZii4f09IVQeXs
         xGkjkZb9hMX/P3zcpeVpGrFdV6ilb3StC807GOQ/nCHPN6Z/BJXqlxCCo/IzNtUi5G/A
         sFQ3cTnFpRC9hZSttukI97q31TNMMFKx1LgxX38T+XaUxO3zMLV6q8Qx75rl3u9JnHed
         qezg0BKdDAw/86ApHmeFgKH0tYOWxi1URnbvuBtr/WZ9JWUniaLRTPfmT3KYjvTNOhtg
         3pLg==
X-Forwarded-Encrypted: i=1; AL+hErHJFu+Y4d2jTtv0K+dks0t9FP+ku+Q0DPLhOMmwGH7Ko1KVPAM3jM8Wynxls3qaDCyZqF24YQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8gKiJzPr0p4O5GE9c/JnMkZBCPV9fUIy9UBVmjCRwg5ZhQ9vnK
	Djxkqa62XORICmMax8alZvbb+1QEO+whpYedKwfz1QPaDduvWPOTNadI9hlLOs/U7So=
X-Gm-Gg: AZFdTZeQEeb6LyWaCf69GD1qIQndtJIRiKawfqwpWP3xmOiJ6dnp9OxazvZgZ34oL0r
	PTQBmOsAih7LLpV7bGp4mYtWKsZXb6b0x84CzgwZr+0soGr5aQf+BXMqoSPVXXDaCZSmRNyURGh
	m9GLCYSdDW6B90TMVMyDmatfe/qzcPSCVm2OlW682rkcdl/LgLNm3kIhsPK6oqHbCCd2ZT63E+U
	C0C5wyx7hHSvnKTcD7rcaYbU2J5Ua/hMBprYHlmZDVkm/XEsJ4uKLwmMDKMlW6Nz6aXoBnv81Rv
	ztYwEsRwnMJcM/+kfc5bb9gVpK5Y84LIj8Y+Hu9SZ7ggDOCFovq8UYU2Xuiwlyt/HCXPDxLrkn9
	gyLAOzvvUkArv0Cv8EnCkzrLIm1/s8w6tVj48kpfn1AB/qDHLlC6Hy4g+zJ5EbQy9UxP9DyvSZ+
	O9j+gL3E5EZ9WC+W0iWkdyVwV97DOHOL3XRVaso6oQ9uCemVFCNSdswPU8Jz2DWT7Fnb9c5wKgW
	pCfAVGyhmdrqcJS38J6Dt9wpz0X40r7qCyQ3veGocr0JaF2gZIqkmmdassEJJPnvjuQn4fnL5k0
	Ubp+V13hV3si/5XOV9uTgay8aiAlokv0MCI0G9pAvVLIgawSFgSaJE7IcUkdCTrzlmr4G8bRcVN
	Pcrzw73bomojk96rpWPYYxQ2mL55IwFe0pkUW6PCpviGtRMTxH6bqFShNLqxLYWfx
X-Received: by 2002:a05:7022:b150:20b0:143:3c9f:10a6 with SMTP id a92af1059eb24-1b5d705e4aamr10613222c88.4.1796692811685;
        Mon, 07 Dec 2026 17:20:11 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm36467456c88.10.2026.12.07.17.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:20:11 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: walk the attribute list under ni_lock in ni_query_ads()
Date: Tue,  8 Dec 2026 06:50:07 +0530
Message-Id: <20261208012007.3085505-1-piyus@iiitd.ac.in>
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

Reading "file:query_streams" lists the named $DATA attributes through
ni_query_ads(), which walks the base inode's attribute list with
ni_enum_attr_ex() and keeps the list entry pointer across
ntfs_utf16_to_nls() and copy_to_iter(), but takes no lock.  Adding an
attribute to the file, e.g. creating a stream, can reallocate the list
in al_add_le(), and the walk goes on in freed memory.  One thread reading
file:query_streams in a loop while another created streams of the file
hit this in 5 of 5 runs on a plain volume; with the reader held in
copy_to_iter() by userfaultfd, every time:

  BUG: KASAN: slab-use-after-free in al_enumerate+0x2f/0x150
  Read of size 2 at addr ffff888049e53884 by task u6/9534
   al_enumerate (fs/ntfs3/attrlist.c:147)
   ni_enum_attr_ex (fs/ntfs3/frecord.c:281)
   ni_query_ads (fs/ntfs3/frecord.c:3404)
   ntfs_file_read_iter (fs/ntfs3/file.c:851)
  Freed by task 9531:
   al_add_le (fs/ntfs3/attrlist.c:336)
   ni_insert_resident (fs/ntfs3/frecord.c:1514)
   ntfs_iget5_flags (fs/ntfs3/inode.c:569)

Hold ni_lock for the walk.  Drop it around copy_to_iter(), which may
fault (as ntfs_readdir() does), and after a copy walk the list again
from the start: *pos tells how far the listing got.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to c3500c5ef648;
applies to next-20261204) with our other stream fixes applied: the race
above in 5 of 5 runs before, 0 of 5 after; the userfaultfd case 3 of 3
before, 0 of 3 after.  Applies on top of the pending ni_query_ads()
short-copy patch ("if (*pos < vbo) break;") and was tested there too.
It does not apply on top of our own short-copy fix for the same function,
<20261207143019.2691260-1-piyus@iiitd.ac.in>; if that one is taken instead, I will rebase.
Reproducer available on request.

 fs/ntfs3/frecord.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 16ac847de48d..95395fc52a08 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -3400,6 +3400,9 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 	 * Enumerate ADS.
 	 */
 	ni = ni->base;
+	ni_lock(ni);
+restart:
+	vbo = 0;
 	attr = NULL;
 	while ((attr = ni_enum_attr_ex(ni, attr, &le, NULL))) {
 		if (attr->type != ATTR_DATA || !attr->name_len)
@@ -3407,8 +3410,10 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 
 		if (!buf) {
 			buf = kmalloc(PAGE_SIZE, GFP_NOFS);
-			if (!buf)
-				return -ENOMEM;
+			if (!buf) {
+				ret = -ENOMEM;
+				break;
+			}
 		}
 
 		/* attr - named DATA attribute (ADS). */
@@ -3435,8 +3440,20 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 		if (vbo + err > *pos) {
 			size_t off = *pos - vbo;
 			used = err - off;
+			/*
+			 * Do not hold ni_lock across a copy that may fault.
+			 * The list may change meanwhile: walk it again after.
+			 */
+			ni_unlock(ni);
 			done = copy_to_iter(Add2Ptr(buf, off), min(used, bytes),
 					    iter);
+			ni_lock(ni);
+			if (done && done < bytes) {
+				ret += done;
+				*pos += done;
+				bytes -= done;
+				goto restart;
+			}
 		} else {
 			done = 0;
 		}
@@ -3448,6 +3465,7 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 		bytes -= done;
 		vbo += err;
 	}
+	ni_unlock(ni);
 	kfree(buf);
 	return ret;
 }
-- 
2.34.1

