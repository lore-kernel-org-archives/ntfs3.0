Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101576;
	b=JDncBQd6AdizIU5JebkgB92Tpmd/TrH+gW8Ma7w/BHCiQ2i1SUynjCE3jZ2isghin3bt
	 g2wkrVr8AmWMw9PnpD92X2Equl/ZbXnujLYpDSd+oaW5h6VN+mftt7uQNlWBOVWTQknSk
	 7vnKnKU84Pdoy3zQG7ytNeskuVKA+0SVdfRrmunue++uqTDCaWoknC6beEJy1tzIEIvtG
	 IpdOCmCHbpkjEyfYJIfnuzqQ/S70LDMILpz6WV7vgetg6OeXlAs/8vaHgC4sytEBqrd82
	 DeisdEQzTBlEVoLnGgc15troktWFJAfhZvyE4s8u/CN9Ka3WMcmBWMXriI5i1w5imTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bH6ZdWfOcPipozzrAnbHaIqjK+u28dgwmpwU9U5jtRY=;
	b=H1UJ3f19jjjzlivtPRnewaHcql0zx6WfQ8UTfid0PWNF0soamkmLCfrVflb9Xvd9Wxe+
	 MTbneB/9V2T3yH+UZ5Zavf+ZU5TkLg+cRO3G+q3vsOPOAVePl9iZR4jtwvFj6aWL5Ca+H
	 ydD2MS7eONNjV8K4gkAoPVD0Au8ooL+SB3CX/fQdcNOHhFPdPRvlTZnS0QP612catD1Rn
	 M2hcAAj+T12gG1zMmaqhQ9vBZE1fD+BNY1Mz2OvDM+bX83xYKwLkhm7deVwvKUVK6HqFf
	 V4bY4OheRNNTzxUfQC6yIkll5TlPkoSRbKgm1Q1CM+gF5HLMgY26PkroUuiIejFzhpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpKpx5pw;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17C1606A325
	for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 18:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17C1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpKpx5pw
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so14166615e9.2
        for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 10:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797101574; x=1797706374; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bH6ZdWfOcPipozzrAnbHaIqjK+u28dgwmpwU9U5jtRY=;
        b=gpKpx5pwKsjqlWlk82A12K4zikb804XFWxf4S/GAUQNctdob2veWP50B9KmPaXZvzZ
         BzPIcSyOGj0FjcCOaP3MrttPLAYhfgkqYzEyjtaPp+XuPkHlg/rb/7xdDhThv2YfX6L2
         OhNDqxdqMF10qROahIoOMH0x8NlSWgc1A8UavRvRkKPWEY00rjRIkqiqAS81ufnqen37
         O32IUHWUwuR+P9gwVnmOyMEnd2fy2JMnn0N+ozAxI86lzxIUyGchb7+8A86RRZ6SeMT/
         ocATEvGtgCK1quei0UB9aATuzm3Jt3pkjR/cd5rYq4l+TGXYX79ZwiBW95sXgNeY0JTe
         4lTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797101574; x=1797706374;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bH6ZdWfOcPipozzrAnbHaIqjK+u28dgwmpwU9U5jtRY=;
        b=XD1COjmmQedV8++H1gsP3jcjK+XeIqFzdszuziv5nLHmIy7Z9rJPdhv58Q5rF05tWs
         9GyslgqKYvKZjnsoddqVwIxc7/iDhwQEcxHUZwGiFoYzZsNV+Q38a3VWS8jira6xMVQN
         CH1rIznYP/zG1DswiG/8jEWy5UFPsYlMJi5MOXlCioahYWaDpQEP12qoQ/HF+dVH33J9
         YriWkH0T/VfTnryoPnDid72H5DQJgu3wgZNmTQ/0Fp7fp6dMZCRc8lEeQoU2KSoql6fg
         /8tc1nvoSFIlPqH2FQJKwGnm61RdCxf5cCLLb6QJQtEqhbIcLIX1FcyZbfVvl8iEKkvA
         jUfA==
X-Gm-Message-State: APuU4Z/gvQHJdWUQfpeFJ7HkRC3r+n/AFuxnOs94hA35j78eWyhOcmd1
	gt5DzA/h+F7twNwOsqgYh7S7Ar0j0DNXnyfHwNytSIO2necP02ajw6GR
X-Gm-Gg: AZFdTZdSxkLrqa2sulT3z3eQVBQix5xzY0CxImHPQroFwBz0m8sxylGKkwX5Z3r2cMV
	d2Zh0YjfX9Jn/BpHYDrmBmKuCzVML9wBA0gNllCWaAnHxSTzo1ZxJSgoX9u4VlwTbnwpTDJjNZl
	95/TUWuGnk6PApEuyAk+Pml1gBVQvaIEBuMIYg4xcHMSs84vJpBPSb3AlscxPh+xgfsRMbavYeV
	kX6Uc6GRld0Lr6WbBmzB+2slN1uPzp7IcF+stEQKcrsCuRPv3cJ4+4BCvctjt2NFDXKQac+lpzz
	M68m1jGjkTVYosa6LoGFV22yjbb67UjitICrXfMY/EvRi+vdn58/nCmgmA/5rF+TAYsaDoTEimH
	cx0afN84Tc4m2+Ig83HWuOyulVxt4hXKEJJbAmb67Z5BhLiM0n+z0oAkWbcnHEwUg78JU8yX8kF
	z5c7VhetoRNGdGM06pm6jOBQ4SysLufB8a8LfltGwdJj8oY69FgqD3uzn5P5kQnuq3eA3tXt64P
	VbZhLALUYNfnQuxynAaZ5fLvjNdSrOTHuN6fBjymZxbFGjnlxskTpcc7NZeV3foIz7lT/08epFI
	5b3q9wNDk/7WluZsNNFkt+EXArojLGYM6WYpjw+LmHev8KI=
X-Received: by 2002:a05:600c:c109:b0:4bc:38f2:7027 with SMTP id 5b1f17b1804b1-4bc38f27160mr14111175e9.24.1797101574213;
        Sat, 12 Dec 2026 10:52:54 -0800 (PST)
Received: from i-use-arch-btw ([195.131.251.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469adasm149615205e9.4.2026.12.12.10.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:52:53 -0800 (PST)
From: Svechnikov Stanislav <svechnikovstanislav8@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng@xiaomi.com>
Subject: [PATCH v2] fs/ntfs3: accept $BadClus:$Bad one cluster past volume end
Date: Sat, 12 Dec 2026 21:52:43 +0300
Message-ID: <20261212185243.114317-1-svechnikovstanislav8@gmail.com>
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

    Data size:        256,051,917,312  (500101401 sectors)
    Allocated size:   256,051,920,896  (62512676 clusters)

Such a volume is valid and both Windows and ntfs-3g mount it without
complaints.  Two strict checks reject this stream:

    commit c4a8ba334262 ("fs/ntfs3: Add rough attr alloc_size check")
    commit 20fd9f64c005 ("fs/ntfs3: reject out-of-range evcn in
                         mi_enum_attr()")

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

Tested on a 256 GB volume with 500101401 sectors and 4 KiB clusters: the
volume mounts, reads and writes work, umount/mount works, and dmesg is
clean.

Fixes: c4a8ba334262 ("fs/ntfs3: Add rough attr alloc_size check")
Fixes: 20fd9f64c005 ("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()")
Reported-by: Jonathan Pitre <jakeld@gmail.com>
Closes: https://lore.kernel.org/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T7V5Y+FNNHaGUNQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Svechnikov Stanislav <svechnikovstanislav8@gmail.com>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v2:
- keep the original bitmap-based limit for all attributes other than
  $BadClus:$Bad, relax it only for that stream
- add Reported-by/Closes and Tested-by from Zhan Xusheng
- add testing details
- use thousands separators in the byte counts in the commit message
- note on tooling: the analysis and drafting of this patch were
  assisted by AI tools (OpenCode with DeepSeek V4.1 Flash, and Claude).
  I reviewed the change and tested it on real hardware.

v1: https://lore.kernel.org/ntfs3/20261210195757.9654-1-svechnikovstanislav8@gmail.com/
---
 fs/ntfs3/record.c | 37 ++++++++++++++++++++++++++++++++++---
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index d7785f9e8..ee4c073c9 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -189,6 +189,22 @@ int mi_read(struct mft_inode *mi, bool is_mft)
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
@@ -202,7 +218,7 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 	u32 used = le32_to_cpu(rec->used);
 	u32 t32, off, asize, prev_type;
 	u16 t16;
-	u64 svcn, evcn, data_size, alloc_size, tot_size;
+	u64 svcn, evcn, data_size, alloc_size, tot_size, max_size, max_clst;
 
 	if (!attr) {
 		u32 total = le32_to_cpu(rec->total);
@@ -310,6 +326,21 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 	if (t32 && le16_to_cpu(attr->name_off) + t32 > t16)
 		goto out;
 
+	/*
+	 * The volume size is normally the upper bound for an attribute, and
+	 * sbi->used.bitmap.nbits is the number of clusters in the volume.
+	 * $BadClus:$Bad is the exception: its size is derived from the sector
+	 * count and rounded up to a cluster boundary, so allow it to end one
+	 * cluster past the volume.
+	 */
+	max_size = mi->sbi->volume.size;
+	max_clst = mi->sbi->used.bitmap.nbits;
+
+	if (is_badclus_data(mi, attr)) {
+		max_size = ALIGN(max_size, mi->sbi->cluster_size);
+		max_clst = max_size >> mi->sbi->cluster_bits;
+	}
+
 	/*
 	 * Check start/end vcn.  svcn == 0 with evcn == -1 (U64_MAX) is the
 	 * sentinel for an empty non-resident attribute (no allocated
@@ -338,7 +369,7 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 #endif
 	} else {
 		/* Check out of volume for normal attribute. */
-		if (evcn != U64_MAX && evcn >= mi->sbi->used.bitmap.nbits)
+		if (evcn != U64_MAX && evcn >= max_clst)
 			goto out;
 	}
 
@@ -370,7 +401,7 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 		if (attr->nres.c_unit)
 			goto out;
 
-		if (alloc_size > mi->sbi->volume.size)
+		if (alloc_size > max_size)
 			goto out;
 	}
 
-- 
2.56.1

