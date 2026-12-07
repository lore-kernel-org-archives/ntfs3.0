Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661090;
	b=RhQAfsHbVQ4Xa3MGsHDhVX0P0fxEOB1ja9qYq9fhZlyzejTDGcyOCzx0aNTsS7aUTX2r
	 G/CyqqqGqWjBBaDY3Ran/0ZR1Flx5oD2KQHCmXdzc3H7UU81dVRznDJdPEP33zfTEJbdl
	 dP95zWYHR/RgkMgLCk5rLzo1xm+TzNdIs8DfWgjb3PUHLlsa7ftP4OpyPQmdyvDD4Ao4I
	 TuiDTsFarFr2PVbbXODovRTKJb1kLRXT3uZVRQ01jn+O6DftIeMA943FQtFPUHFIRtsoF
	 08aAe5pROV5nBvlV9KAJ41zzZxRDHzmi2JqEQUWjPLQ0qQyII8idZLAD6nuzWD+WBGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rQPIV86k2C4fAGrBff3TJ27szWx8zZ0GsN0WL+rpvW8=;
	b=wzwjvHFfsED8L60+AMk0CW7sd7kYADO9G6c5YE7JxrYSQkdoSoJh+PreYL38RLIv1y7V
	 YJyXEv9Iy/YdEovEqKtpgr9hOrSlwRhaoFqpleLVhonedFVAuWCNxY/7LPoopnV7ikOlk
	 n5XsO+AbrOe1gV2e0aM0hvMmEnQ01mn6Kt8Sqjpubjt6+yRQ2GqrIl+JYKPMX3oI+f49I
	 1UULxZx/OkpVAKtfBlpAG9B3r9a1UTNDbeKYQpFp3+Nh97VnYzDOKhUJkY3+lkVMUF64W
	 U0VqdVP7RLiGLzo0tzbtyoylaudVkhGy11rOsq8FcsKSljlzex57FLmorm5XL8V+eEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QBRaKdBq;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D5F606A326
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 16:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D5F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QBRaKdBq
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d60183f9so4196599c88.1
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 08:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796661088; x=1797265888; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQPIV86k2C4fAGrBff3TJ27szWx8zZ0GsN0WL+rpvW8=;
        b=QBRaKdBq882h6qmAf+B9GvYxRztkMlMU1zWMt7pvpQsSNWxrfDl2oVOE5mByuCzFok
         6jrBAKdodT2ih2sGCElJuReWoTxV/lVn9Owj5h4hP4rM/0Xdho9OKh0verOXQZkUyQ3w
         JixqDwoIF6DfuFr95WaVM/8FhccUNlBaqGBGU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661088; x=1797265888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQPIV86k2C4fAGrBff3TJ27szWx8zZ0GsN0WL+rpvW8=;
        b=Xma+XpCLQOtXSTFTAh0CGDJJjPoWIrZ5SyT9HccCdrueb29vzn/a0T3eH//Z/U1Lo1
         3WNRY91Wv0ado7ukQvRsW3uar01X6WyqmFTU9ErVqhx54ApR3qJ82S0q97KIst5gllsv
         KOAovFHXnRqdvkHzfHo0uqa1ypfSGwYHvftXMCjDkoNhqqLApyNta3fWxlrRVPoKXaXN
         XW0I30AGQ/od9+WsJzTyPv0pYYJm6G2W3YR5an0n54dgJr0PeGZZ+uuFf22r/Q27gtgM
         VbHZBrJvFBHOPgsA/SxwiM8CwkhCQO9CjXfbGj97wOcOrt7NHF6Dk2e/J/5HDYZtycLs
         ttTA==
X-Forwarded-Encrypted: i=1; AL+hErGHxJ+bjXuntn4pWa7a6BriUkayr4WXZqcLpvTEG2shtpbJ2Nk2Z7xRE/b5ksHPXBnReR1UwA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGvAGJeRj4Lg+0NEe+2qpl9utM3tY0OzztmIL0/6QYvoN1gFF37
	cMP/11gdQatNkLrs+ArfVptB17qbrlE/R0bO2wIq7pL7Yzug7IhMa11iVaEHYWHwPS0=
X-Gm-Gg: AZFdTZcRxtxidfjWPGjoe1H4eQSyxsCHPRpn2orV5i0IFNK99mtZHAU/MfAaV60SkQp
	QtnuzzuVe0eZZzAG+9x19tDBnR9b5RxFDtafLLbNxqZqOK2EdQCOpDLR9vhqMMar4yY8CZwXklF
	OzAGpEQb5GNjDAXH7YsPKYI0wlft9bzlhqrn1oX/1lq6/1oR5vz28+p83Lu47dzA2Nev+OZsof1
	BJoPvQ936R4p37748tTTrHF789IqLBmfIsCPCSJM4i24MVuiEdLicfVUqbpl8YS9AS3zuvt8Kwo
	+dFy8rBHNzC49xV7DMC7T437aaea5gicGC+h9mO5tiTkhxcB7uUFVUca02VSZL3ayCwDIgdOOaX
	cR3o/5cly7Ul/Yc3n1FyymIm4UvbCyqS0A3jks7I7Yh2YOHtNSFtc71vOLT+YMGQjS2ApQAy8ms
	PqfmaAt2wxbbpSG/FO36/512Gvch5ORpVqKyMV4c/fn0aHPxhFqxgYsZ95mZEuYD7bvOcEbvn3a
	8HTQNVdmH65pWeVeklntO0IkYltBXt//gSRLXietb8FdLVi2HBDPj74wnLCfmbf8f6B8jWwERoA
	MC813a31L/j0NmKzqwoHH8ZD2RxPjJ3GK9QA9M/4z72DhsHVoZXNzZeGdW3TQI1U984fFOe8VSi
	jYBOx6IBWWvbACvNVbiMCijmZStYpn4tbZ/vl1n8wC+fN4QJEKpjHa+cZmFSd+sSi
X-Received: by 2002:a05:693c:4153:10b0:389:147a:fc4d with SMTP id 5a478bee46e88-389147b0693mr5557616eec.39.1796661088240;
        Mon, 07 Dec 2026 08:31:28 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm41702940eec.6.2026.12.07.08.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:31:27 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: bound OpenNonresidentAttribute data by the log record
Date: Mon,  7 Dec 2026 22:01:23 +0530
Message-Id: <20261207163123.2851113-1-piyus@iiitd.ac.in>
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

The analysis pass of log_replay() fills an open attribute entry from an
OpenNonresidentAttribute log record: bytes_per_attr_entry bytes from
its redo data and undo_len bytes of attribute name from its undo data.
check_log_rec() only checks that redo_off and undo_off are 8-byte
aligned, so mounting a crafted image whose $LogFile has such a record
with undo_off + undo_len past client_data_len reads past the record:

  BUG: KASAN: slab-out-of-bounds in log_replay+0x8bf4/0x8c30
  Read of size 16 at addr ffff888019b448d0 by task x/9435
   log_replay (fs/ntfs3/fslog.c:4806)
   ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
   ntfs_fill_super (fs/ntfs3/super.c:1470)
   get_tree_bdev_flags (fs/super.c:1821)
  The buggy address is located 80 bytes inside of
   allocated 88-byte region (find_log_rec, fs/ntfs3/fslog.c:2472)

A redo_off near the end of the record does the same to the entry copy
(Read of size 40 at fs/ntfs3/fslog.c:4795).

Fail the replay before the open attribute table is touched if either
copy would go past the end of the record.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Needs a crafted image.  Tested with KASAN on d70570cf8003, whose fs/ntfs3
is identical to mainline c3500c5ef648: undo_len past the record hit this
in 7 of 7 mounts before and 0 of 8 after, redo_off near the end in 3 of 3
before and 0 of 4 after; the rw mount now fails with EINVAL.  The image
without the corruption mounts on both kernels.  Reproducer available on
request.

 fs/ntfs3/fslog.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb5869..54b49a6f514c 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4753,6 +4753,17 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	}
 
 	case OpenNonresidentAttribute:
+		/*
+		 * The entry is copied from the redo data and the attribute name
+		 * from the undo data: both must lie within the log record.
+		 */
+		t16 = le16_to_cpu(lrh->undo_len);
+		if (le16_to_cpu(lrh->redo_off) + bytes_per_attr_entry > rec_len ||
+		    (t16 && le16_to_cpu(lrh->undo_off) + t16 > rec_len)) {
+			err = -EINVAL;
+			goto out;
+		}
+
 		t16 = le16_to_cpu(lrh->target_attr);
 		if (t16 >= bytes_per_rt(oatbl)) {
 			/*
-- 
2.34.1

