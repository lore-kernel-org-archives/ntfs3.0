Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661176;
	b=P0CA0/6Wx7FutjRc/LiE5e3x3+kEp8Rnr3wL2EYGgK7PItiLagbqpyud6JZCGYLMcrc0
	 0j9q8J1F896hXjhPrGFRhZAw1auhwNqGldtslaaIo14meGZrxIKt8cXdZRpyWA5/5obqN
	 oPmyR4AuxG8brDB7Pz8ZcafncQcx1siYBdJvc6OlfMmrPWYmjXaLyAOl4/UPakCDdARqs
	 c97KnxJULKRfXI2xqsC6A/HsvmgTJIkeQQgh+PlwgsIHZsGY0R1Nb+ErF+WqUlZFVjcI+
	 qISjgPGLDV/gVI5ZQDKJOvbzLwDnoKosm0UreZOCBvOPi9b0M2WCmO14JZkiCpeWsmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RB96TPa6wIuqipzbG57rZMqVqRTTSgNyef9tO6sbQf8=;
	b=y2pLG5qlm0APNo+qIupABUFlM4uh6XHjBkYmKggB9tcTJ43aV+v/X1D68HRWpBbr9lfA
	 sqnLfYgE+J7dTF+/Y4ttLbxgdCKktes87zOIqfgRht/slEH8k08by9Oe7T4pUwjZeOv7x
	 4176G32s3uJu+QpTm/PogVK9fQsSls5b9XnHOmxH5igqmuDuLkqKHwYrmoMmhU4Kvl9S5
	 oMgrkPmJF5VwVyShs/lUz2wVu5d/RaFD/rmLzR2/2bhmvR8vnP5n2Nxfsbvi8f9ZgYRSz
	 +W/4HfNHpXD0o7Q+xHj5jyU8UXkmrasZIxK8GqXN88cQsjvj6NA9ZIku0ClMhdVf8yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="W/nj+8o4";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC3C606A31D
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 16:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=W/nj+8o4
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3893098c88.1
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 08:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796661175; x=1797265975; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RB96TPa6wIuqipzbG57rZMqVqRTTSgNyef9tO6sbQf8=;
        b=W/nj+8o4XXQyqr7RnkZ1shS9XloOuahkBY9wD1hJQWpJcNuTa3rFsrwSLjaOAtC6qK
         o9LNdR3HcwZkOJ2Q5fqqqn7Hr2rixnvaArVjueBvBjST8Pi5qJI+U8PW/gyQfQnD3s2j
         0ZqxQAtRzoAicOIddXHJv/MqmRSnTIpsOzm7Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661175; x=1797265975;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RB96TPa6wIuqipzbG57rZMqVqRTTSgNyef9tO6sbQf8=;
        b=PJULFwuBdc3rzAQa2JgqXOHCR6CAdOPqoUufnaZfIzZ+7bX6AHRgbhMXa1UfHe9F9f
         nIgsE+lzFUcwRqdoo+tlqik5WcFaTYyhch6CqaDUWnJMSFvSFVbYyLVQaruBsdCACQoe
         14uHofToq9eT61Q02+6U2HaMtuaZa1YloKbEzvqmIaGei1bFzYUg0gSRTzK//Yk0/nKY
         oUwVtZsh8NEthghx06obCB84T1OHL7HPIgzHKHSnGubugpYI8CT6LrloHOED7AiMXimO
         7hirAJWqR60Gd2CfiReORR73DNblox7h94eVI9Bqgj3lApJNiMoh/LYfCNCCDRKMyZF+
         aCpw==
X-Forwarded-Encrypted: i=1; AL+hErFDE6MEMOG5Judzv1HfhwnJMmaDOf3SzrxfB85VmaLNq/IrfyY+eRAiDxEfWnapXW9n3h6otw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8YZgh6eW+oDUbwYC0IDjHdmE0ZKQlyOKrgY5jQbQBod/NQ/TgG
	84xeuIVmD116j85YxGrrMne19MeHzKHsEQwIGwHfysYm/3+6yuSIkpdPF4bfZwjn1zwL1r/tpWe
	XvTKPAn8pZw==
X-Gm-Gg: AZFdTZdaopZqkjJRdU++5zSYBTT5JEPl/+JHhaC0gjRYitU2Emfe/ntZ623jLC52Kr5
	q2Om/ubKlup8ZaDF47GxkvECmLY6jJi9fXrhe2mIRZuj7UPdl42222RvyyO1EdmmflIrDcclSxH
	AMELIVQy7raeyKGDuAZOJbGtVrmH68v8+FGEhQA376gxS1897KOjyNM+tPrYzfBor1icFGE0vvQ
	qsbSq3IXlNp3iqU367wt2ZooPujk8bHrzzY/DVIkusWR6lMWFQdK85LwGh0/grVhZRVHZ2kZh+j
	Ho8T0QIHIhXIhabrsKG+zbhOAVkE/XGLf0sZ4zQNlglLQ2ZW9f0Y5rwjSZDwfLngUveBGWcBZ5Y
	o6vQ+McxU5N/noU2enx9SsZWJS1sQmtAk9m7/MV7UDLocCAyCBZK45khuqnpg+hnkuDgHoG5TfD
	7LX/CyJJmTY3kKFGoga/LtPyqRivSs99CYm/dqoQG/ZYRjV51UOBCRbDLXzNfoHGfgcBduTDIH2
	PkLFx2ZhoYj6eoT/ZZ97ZS5/GmKjG/g5uVEM10A3p/1+4TbVRIrCu3E0kV42lUMmQWFpvRwSkAi
	2rOlA/0yQ25jT5RflC5H2tw3HJtCXaFnDmCfwALhI4j7KjLqcVbXkKVDjbtdp3sASj8Uy4QY1bM
	MBvl8oshF7dGallDK++GtzTXWSUyNVCNPAaAOmkmaCZJxaRHdL6BuOM5yBgJwsJpxppxm139Qv2
	lZcm3cwHibRxU=
X-Received: by 2002:a05:701a:ccd6:20b0:1b5:595f:4236 with SMTP id a92af1059eb24-1b5d7234687mr9691831c88.35.1796661173834;
        Mon, 07 Dec 2026 08:32:53 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm42512956c88.0.2026.12.07.08.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:32:53 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: check that a restart table header fits in its log record
Date: Mon,  7 Dec 2026 22:02:49 +0530
Message-Id: <20261207163249.2853014-1-piyus@iiitd.ac.in>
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

log_replay() takes the transaction, dirty page and open attribute
tables from log records, as rt = lrh + redo_off with rec_len - redo_off
bytes.  check_log_rec() only checks that redo_off is 8-byte aligned,
and check_rstbl() reads the 24-byte table header before it compares
anything with that size.  Mounting a crafted image whose table record
has redo_off at or past client_data_len reads past the record, and past
the end the u32 size wraps around:

  BUG: KASAN: slab-out-of-bounds in check_rstbl+0x24/0x330
  Read of size 2 at addr ffff888021f27970 by task poc/9493
   check_rstbl (fs/ntfs3/fslog.c:743)
   log_replay (fs/ntfs3/fslog.c:4464)
   ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
   ntfs_fill_super (fs/ntfs3/super.c:1470)
  The buggy address is located 8 bytes to the right of
   allocated 104-byte region (find_log_rec, fs/ntfs3/fslog.c:2472)

The transaction and dirty page tables fault the same way, from
fslog.c:4298 and fslog.c:4338.

Fail the replay unless the whole header lies within the record, at all
three places, before any of it is read.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Needs a crafted image.  Tested with KASAN on d70570cf8003, whose fs/ntfs3
is identical to mainline c3500c5ef648: redo_off 0x68 or 0x70 in a 0x68-byte
table record hit this in 13 of 13 mounts before (all three tables) and 0
of 16 after; the rw mount fails with EINVAL on both kernels, and the image
without the corruption mounts on both.  The hunt's redo_off 0x58 (header
partly inside) faulted at fslog.c:745 on our 7.4-rc5 build, not on this
one.  Reproducer available on request.

 fs/ntfs3/fslog.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb5869..3986b4b1a4db 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4290,6 +4290,10 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	}
 
 	t16 = le16_to_cpu(lrh->redo_off);
+	if (t16 + sizeof(struct RESTART_TABLE) > rec_len) {
+		err = -EINVAL;
+		goto out;
+	}
 
 	rt = Add2Ptr(lrh, t16);
 	t32 = rec_len - t16;
@@ -4330,6 +4334,10 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	}
 
 	t16 = le16_to_cpu(lrh->redo_off);
+	if (t16 + sizeof(struct RESTART_TABLE) > rec_len) {
+		err = -EINVAL;
+		goto out;
+	}
 
 	rt = Add2Ptr(lrh, t16);
 	t32 = rec_len - t16;
@@ -4457,6 +4465,10 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	}
 
 	t16 = le16_to_cpu(lrh->redo_off);
+	if (t16 + sizeof(struct RESTART_TABLE) > rec_len) {
+		err = -EINVAL;
+		goto out;
+	}
 
 	rt = Add2Ptr(lrh, t16);
 	oatbl_bytes = rec_len - t16;
-- 
2.34.1

