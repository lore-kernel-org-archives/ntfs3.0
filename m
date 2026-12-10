Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932691;
	b=gXbp8sYas3ouGTcuwQfWQl00/s88WJWvEeq64/UIHobR0qUACK02z9os6lmZKergiStb
	 IPfmN9EKfS+u+yZXCy9bZTQrvYslCUq/gpC4hBRjTlJc9LRhuzruyoASqYkDCznxTUdAF
	 BZeunpSG1Y7zt3xO37lTrGmoPYbCvo3QMA3L/XSGtKAm4oOEbwySABWBxzaj9r/RnRBO7
	 5+TBKWElvzddyMQAzpt5Wc9SA+y6GFjWaTKOtpHAK8pVnymA6/JDFHaQHF/pd3PXhk5T0
	 YcdQ++XzEX7N5L6JYPl+aeUSV/LyvsCRSLmn0FWEby58Ym/nRuSBafo0UhuENC/tuRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=V/+ai6yWbxtTpHgRnz3MaKd2EVDLhKmPIMeLyx2fsjs=;
	b=EGrqHIfF/har476BkRMKYGq5JxHNAakWQukFWYAeuj+fem0ksKgLWDG8Z91DOU85V9/c
	 IFJ88R8F1O1ZaTpbNsDgDkFCZvs9Gld557BeZ/edBAa9meX+T4kx4KFH4a/CU0EpwQl4B
	 yXcrYYrKuBjWnfENvEL3lE+SvBOf5fQdlhs4EgPLp05pViQs28R1DyUnr1RYum2VJmJUB
	 c88Mt+vf9OOi9SDzNyGH8UA/wiOiYWccb8r++yHUQ3wSlJfmqXo2VriwSwpjK4hp1pZHP
	 b4/pWY5qJkpatzWiPB3wLlWXHPDpgLz3nX5FMjXSoM67/+lmSW0e5mGXKuaYlrwwfRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCfyNTTW;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2695606A325
	for <ntfs3@lists.linux.dev>; Thu, 10 Dec 2026 19:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2695606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCfyNTTW
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso72718e87.0
        for <ntfs3@lists.linux.dev>; Thu, 10 Dec 2026 11:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796932689; x=1797537489; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V/+ai6yWbxtTpHgRnz3MaKd2EVDLhKmPIMeLyx2fsjs=;
        b=DCfyNTTWqD/1bBUERJvYxKeqd54Le1A8UrkdB9cMlVR2/rcwZqU9HQzwu8xxp0eFrD
         r5RZENIiz0rZIZVPYgZLeE6Ur8dLlHGaA6BK67/tyc1yR3K5mgGY1AoI1AvkK/gYrylD
         z6FsMRC1HpTl8NKRggBoYLxT+Q6ZO3BpBJxdevGhu2/Aeytu3hQ1A4Gpz8w7acQ1z1Z5
         YEnJ/9OP8YORYa5flHKxMJn4M+/BBErWe/bMHPb2Owstjx8bLmysDcTzdp3jx1UA1lce
         h7/I4KxpmbU69xklJ6Kklp2iov99LVx6/WRFNwNhkMPObiyjhFYquHkhJFMJZmk73+Ni
         U5sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932689; x=1797537489;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/+ai6yWbxtTpHgRnz3MaKd2EVDLhKmPIMeLyx2fsjs=;
        b=1iTbbC1QKrEQ6HD7SWaLx476Aiq+Tl6t0laWbRSGz9oIGZ9tK/HRE1oCnrInpyZFAY
         fI5pagLjeZLmABimWTJh1bjTwqZallKloLFQpIXjifSe7UNnX9f6518Zx2ja93zVl2UF
         AJh70KDn5FHKCwuXeOPAISJmmKUx7VQujcwDBuZUk98hPP9QQMQu3CykcvL3r+dNezPi
         kk5kjZFiLqszafXCOxdpjGy8EMU1fftb7mJ/nlDw87oxlRY94QbdBg2OTZTJANPDfQsH
         Sy06bdAL2zA9ypynvFpkQ0olzuoYWEACwwFa01nc5m8BQbRBMTC3PfYtV0pFYxAZvkk8
         7EAA==
X-Gm-Message-State: AB4q+uEdf65tP6ZJxadwelw9B1p0IDpnMRN6CcjSw69/R731z6RvCN4+
	rbrWr2jC3svdSR58vt8ugJ2QRuMWnyLMYUHJnnCvVSR8b+kM5106e+uaDHtDnQsC0n4=
X-Gm-Gg: AZFdTZfQVvOt1UMkNTx0YOF6jhjU0xuSnMwPUH79e632+XOEnZZeoPDBbLZKL7yesxI
	ZJB6sEXMHDsPXNOPKD6IZ0xxLBxvPh7KemH7PuBbvo8NfNO/pFgxiI3pHHkH2WFaYSxbdhRJ/uV
	jVrrJeCTT7jC9o9XS8Af+aU65/lVX32rjB0xVKKc+5AJ9IHXCZ1OsYoE4PT0/euqB+09WTJlkdk
	D9hExiWzSA+sbLeBidR9d9J0wOB92vLHN/pIrAh5X2sQlxK+TdZRaoWcUHgIFW+WdwhxH+Xob8A
	xJMsez89aEiPkda9tCsGZH+dAvp+PQU60AxVpYNK4M01u1Jvsiu6uSjSHhiSfoRcZD9osfSMz8Z
	hb3vu+82CheAooX1KCzrXHkOBTNibKsrnRr4s+C3B0zoT/AMbXRTeYMFE2MQwffjmBsnni5sOls
	3DrhZMvchsL6LopqMGJYIiDRVispWQEBpxJn+X4QhzpphlVRdtIkxY3FARiL/kzBa9Rih/4L6vh
	zuMHj5XbR6VCwfJROxV/BaVRywPwGAuD9P3nhLHvWwwlV+1jVlUnHGgEI9Xcqb+KGhiXS/QGwEs
	/6C/UdwfVqrY9vln8ziPbYc6wWofZ/1wkfI2CoDVPVPM243X
X-Received: by 2002:a05:6512:a8a:b0:5b7:f75a:ea68 with SMTP id 2adb3069b0e04-5c505533d95mr68712e87.35.1796932688860;
        Thu, 10 Dec 2026 11:58:08 -0800 (PST)
Received: from i-use-arch-btw ([195.131.203.227])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14987sm87958e87.13.2026.12.10.11.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:58:08 -0800 (PST)
From: Svechnikov Stanislav <svechnikovstanislav8@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fs/ntfs3: accept $BadClus:$Bad one cluster past volume end
Date: Thu, 10 Dec 2026 22:57:57 +0300
Message-ID: <20261210195757.9654-1-svechnikovstanislav8@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Windows may create a volume whose size in sectors is not a multiple of
the cluster size.  In that case the size of the $BadClus:$Bad stream is
taken from the sector count and its allocation is rounded up to a cluster
boundary, so the stream legitimately ends one cluster past the last
cluster of the volume.

For example, a volume with 512-byte sectors and 4096-byte clusters can
report 500101401 sectors, that is 62512675 full clusters plus one
leftover sector.  Windows sizes $BadClus:$Bad as usual:

    Data size:        256051917312  (500101401 sectors)
    Allocated size:   256051920896  (62512676 clusters)

Such a volume is valid and both Windows and ntfs-3g mount it without
complaints.  Two strict checks reject this stream:

    commit c4a8ba334262 ("fs/ntfs3: Add rough attr alloc_size check")
    commit 20fd9f64c005 ("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()")

so mounting fails with:

    ntfs3(nvme0n1p1): ino=8, mi_enum_attr
    ntfs3(nvme0n1p1): Mark volume as dirty due to NTFS errors
    ntfs3(nvme0n1p1): Failed to load $BadClus (-22).

chkdsk, including "chkdsk /f /b", does not change the stream: for
Windows the volume is not corrupt.

Allow the one-cluster overshoot for the $BadClus:$Bad stream only.  All
other attributes keep the strict volume boundary checks.  The stream is
sparse and its initialized size is zero, so no cluster outside the volume
is ever read or written.

Fixes: c4a8ba334262 ("fs/ntfs3: Add rough attr alloc_size check")
Fixes: 20fd9f64c005 ("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()")
Cc: stable@vger.kernel.org
Signed-off-by: Svechnikov Stanislav <svechnikovstanislav8@gmail.com>
---
 fs/ntfs3/record.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index d7785f9..68826be 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -189,6 +189,22 @@ out:
 	return err;
 }
 
+/*
+ * Windows may create a volume whose size in sectors is not a multiple of
+ * the cluster size.  The size of the $BadClus:$Bad stream is then taken
+ * from the sector count and rounded up to a cluster boundary, so the
+ * stream ends one cluster past the volume.  Windows and ntfs-3g accept
+ * such volumes, so tolerate that single-cluster overshoot for this stream.
+ */
+static bool is_badclus_data(const struct mft_inode *mi,
+			    const struct ATTRIB *attr)
+{
+	return mi->rno == MFT_REC_BADCLUST &&
+	       le32_to_cpu(attr->type) == ATTR_DATA &&
+	       attr->name_len == ARRAY_SIZE(BAD_NAME) &&
+	       !memcmp(attr_name(attr), BAD_NAME, sizeof(BAD_NAME));
+}
+
 /*
  * mi_enum_attr - start/continue attributes enumeration in record.
  *
@@ -202,7 +218,8 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 	u32 used = le32_to_cpu(rec->used);
 	u32 t32, off, asize, prev_type;
 	u16 t16;
-	u64 svcn, evcn, data_size, alloc_size, tot_size;
+	u64 svcn, evcn, data_size, alloc_size, tot_size, limit;
+	bool badclus;
 
 	if (!attr) {
 		u32 total = le32_to_cpu(rec->total);
@@ -310,6 +327,12 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 	if (t32 && le16_to_cpu(attr->name_off) + t32 > t16)
 		goto out;
 
+	badclus = is_badclus_data(mi, attr);
+
+	limit = mi->sbi->volume.size;
+	if (badclus)
+		limit = ALIGN(limit, mi->sbi->cluster_size);
+
 	/*
 	 * Check start/end vcn.  svcn == 0 with evcn == -1 (U64_MAX) is the
 	 * sentinel for an empty non-resident attribute (no allocated
@@ -338,7 +361,8 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 #endif
 	} else {
 		/* Check out of volume for normal attribute. */
-		if (evcn != U64_MAX && evcn >= mi->sbi->used.bitmap.nbits)
+		if (evcn != U64_MAX &&
+		    evcn >= limit >> mi->sbi->cluster_bits)
 			goto out;
 	}
 
@@ -370,7 +394,7 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 		if (attr->nres.c_unit)
 			goto out;
 
-		if (alloc_size > mi->sbi->volume.size)
+		if (alloc_size > limit)
 			goto out;
 	}
 
-- 
2.56.1

