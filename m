Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998954;
	b=iAtLwikCIh4jsgOIvSKdkfiVKy8PVzL3JBTcBogW7aHZZBT/Brj2VE0vg6XyTXFhvbCk
	 nWQv5B1ri2sW7TMY5TtauLzp3RvNCqYGerTLpub3bEu9bUs755KzGhTFqlm3r+ePUz9m5
	 VUmEXVyw+dIVpzbpo+GR0IWYadJbmgvy0BFw7Ms0nEecX/VT2tm5Tyzu8Apd+JyCyrcoB
	 qXoHIBENoVPMROmu71Z6XLQS0h7KVfpHSUuhyKtCxJIlkcc81yF9V2Y0+czqVTQR1AiID
	 DKwMgA4IEf3fPTpz7oeQppmTjUhh49GRo0XjXuklvpKiqVIZyl3+ikAXkztczP3+K8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nqj0/EIc9wWaSBVtSOVcMK/X+1pIrMlO23DAKzTO+1c=;
	b=ElZY/X2+L04H0+5qEKcwpKSNiMIuHlms6EMnuH1js0tJpSBVzbBtvYfWdykvecLhr+RI
	 EDlh8X3xyQOpUHeK4W2sjiQW9iFCbQN+v1Ii5OB7XfbtYBSTn/2dvktww4Gz3Bt0txIJF
	 N0S9YgAPPAAnFaYvkNAcaET2f7VKZbtueBoYhvy0D19M7sT1172LLYUFbZidCjuZuxtjF
	 mjbK+Wr2huKpyYC7OmlKEq+OUZMD7y6qu6VHENBLjZrokSQ6HMz5dlWRyD9CxObazNJq6
	 EjvG13SKxcD/0adZ/CwlhzpcR0cML4COLWI8w5ZYi0D7jq+tTo4h8bih87Fm/9+yI0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Up7cnjO3;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3728D606A335
	for <ntfs3@lists.linux.dev>; Fri, 11 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3728D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Up7cnjO3
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1001164c88.1
        for <ntfs3@lists.linux.dev>; Fri, 11 Dec 2026 06:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998953; x=1797603753; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqj0/EIc9wWaSBVtSOVcMK/X+1pIrMlO23DAKzTO+1c=;
        b=Up7cnjO3JKxGrO/unAIRzjLxT9KivE2Jxdfl71D38LTffga2IDUIoHI+EPCgkkOfhk
         VUU6yNKW3OxilBmv8bhKYgOFfbhtor+cxnzMHIuuV0efPtcXKE4PQXAjZG+090blrD6R
         8FuZephqyN8eeNSipc/63BwBj9cAEJcWkD9pOqELbbiMq7yTz5zoPSkZQ8f4X3Dy2UQJ
         N+gJxxsRw+zG62ILgoDGehMLa1Q7FTuszRhwWctggP4EbS76Sl714s1Rj9bt5CKlU8dC
         G7WFyWOypHf1cc4/MyEPENf9AHdTUr6Imv0ExDyK7RZLMXY+M2UVD7DYWHrysEhk7fXc
         pGjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998953; x=1797603753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nqj0/EIc9wWaSBVtSOVcMK/X+1pIrMlO23DAKzTO+1c=;
        b=BIZntYuzKMQBIIyTvDi9aN2sBDYxmBG6qk1+h5I80RLBHhrEVfLqllDE6zAH0TRVRq
         HfRXL4zOINIEUXsbuByXRJuUF0QtVILa2kZZHZx0JRBQ3HM9ViH6yTtZkeTzFxyNiUz4
         Ym+htbNGYfY1nSzR5OPtA0VIZ5GBVvOx7BBZjjqrR2YG1SC62PB7f3gC2AIMouExsr8r
         HNJnYO7c/psobehGuluKFnA7wzhYKwP5CWjTrcFFMg3BKZtfgURU7OGaNfxgi/eGcZLp
         6n0I/DBk1L/y60ATmczt4a0J4OmM0NsVRqxnykaafeZdPtmr4pQ/hc0Qe+rK7lNA3nW2
         h1zw==
X-Forwarded-Encrypted: i=1; AL+hErGCH4xyjmyTS2eXGmOXLMn7uM8oCYjR++QREJ/rp1nP22/H4ouXxpik2p2sAgoQSy+Trxn1fw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8xzjnnuPw8aLVSlqzzk5EWZa7vdNL9HKaAgt4EwgMfwv+UYDrj
	JXkRYxb0BjT7wNM+Nuaeu4/2YKMMI0Tzytd9yACVcLLq8RuO/b66q5qv
X-Gm-Gg: AZFdTZf2COv71g2i0kjsm/6xt2AT7A4jX68O6ar3+/CWkADdWl1pKSc8JAi1gLHPwO7
	WFSyXnSddvRFAH0nqcSdFnpqHq1rrg/BMX+3o37LZkjWxe8PXOMuQievS4xb35xvURnzA1sE24m
	VgUrCiaI4NqfdXSmhgU/gr0nbSYcKGJqGAOmEHKtT7dz7mCdG+hYwD+YJXN40UdQi3tQrlLRsZ/
	iy5+q7GmqAJqjKUWZLpe4mpDFKIJGskmDgQCpLgKpgMDRAblQaNdOzn7KpKPAXF6Skwg/Aq/gQm
	qAiMs9htsKRxcWeA6ynQNP5x68InL+1zV0IjTde9LKZbwOCm7B6SHuPslXNmmvwXhNnxJ1Qf0oH
	Aw3399BRwcvX7L+0waxD7CKV3YV43QX1HQW2/mNRs25brUz50Unm/53L07Hcp54qBKzpR7x/3W7
	opl2NVhRTJ/xfDaJGOyWHyZelO5EWCSM1hXkCGNQm3oY9ed6HMPLQoXRlVKhZe1B/SQDWglR706
	285mYxpAqMwY+vPFW3hzvBjDVEbU2PT14k+HgYRo47uSsGoPSaxlsLSnU/IU6mso9mhVlT+Fdgg
	GJTgMzqa4VRylFuWnZ7MOR4d441J9yAie1r5MbzPKS5E9gtBonF1caM1R64dA7IuVXBFv3Cywt9
	Y8whqWkETtQIBCWbMv3s2DSo=
X-Received: by 2002:a05:701a:cc91:20b0:1b5:c931:c2e with SMTP id a92af1059eb24-1b614ec2d06mr2312339c88.17.1796998952214;
        Fri, 11 Dec 2026 06:22:32 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm7324374c88.13.2026.12.11.06.22.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:22:31 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] fs/ntfs3: reject restart table offsets inside the table header
Date: Fri, 11 Dec 2026 11:22:26 -0300
Message-Id: <20261211142226.51573-2-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261211142226.51573-1-joasantonio108@gmail.com>
References: <20261211142226.51573-1-joasantonio108@gmail.com>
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

check_log_rec() validates transact_id and target_attr, which are byte
offsets of entries in the transaction and open attribute tables, with

	(off - sizeof(struct RESTART_TABLE)) % entry_size

The subtraction is done in size_t, so for an offset below the 24 byte
table header it wraps around. For 8, 2^64 - 16 is a multiple of 40, so
transact_id = 8 (and target_attr = 8 with 40 byte attribute entries) is
accepted. The offset then points into the RESTART_TABLE header itself:
with an on-disk table that header is treated as an allocated entry and
overwritten through tr, and with the default table
alloc_rsttbl_from_idx() walks the free list starting from a header word.

transact_id = 0 was already rejected; reject every offset below the
header.

Found by code review; build-tested only.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Found and fixed with the help of an AI assistant; I reviewed the analysis, the reproducer and the fix.

 fs/ntfs3/fslog.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index 68a43c389ed9b..0a9a3357af4b1 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -699,10 +699,8 @@ static bool check_log_rec(const struct LOG_REC_HDR *lr, u32 bytes, u32 tr,
 
 	if (bytes < sizeof(struct LOG_REC_HDR))
 		return false;
-	if (!tr)
-		return false;
-
-	if ((tr - sizeof(struct RESTART_TABLE)) %
+	if (tr < sizeof(struct RESTART_TABLE) ||
+	    (tr - sizeof(struct RESTART_TABLE)) %
 	    sizeof(struct TRANSACTION_ENTRY))
 		return false;
 
@@ -726,7 +724,8 @@ static bool check_log_rec(const struct LOG_REC_HDR *lr, u32 bytes, u32 tr,
 		goto check_length;
 
 	t16 = le16_to_cpu(lr->target_attr);
-	if ((t16 - sizeof(struct RESTART_TABLE)) % bytes_per_attr_entry)
+	if (t16 < sizeof(struct RESTART_TABLE) ||
+	    (t16 - sizeof(struct RESTART_TABLE)) % bytes_per_attr_entry)
 		return false;
 
 check_length:
-- 
2.39.5 (Apple Git-154)

