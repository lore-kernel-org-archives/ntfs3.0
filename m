Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836779;
	b=uhp5q5FxvZDB6Kae45ZYCLJz/8DoI7MrzGCauf0y0ggTjNmiNPO5jwDEDF/BHLck/gTu
	 WBj/kNLYWdTSeOpCipRxxb0vfxhZ6QBNEdvM5/MtNLfQSEE0hvprmFauY4wk2+TrsC7I2
	 dgdsHRiqKYhcvC1UxpxKjl4k4yeM85/7jMzxNbRK5jkg3jXdcpSYr2wcTA23zGQ748M8q
	 KFmf6Vqb8pqjNp15kKaQ003KV8VQ4SILmEGU7IgA72Gtn1Ix5/xCT/LGT1sBvKKa1+QIJ
	 1wHO1aKJFP8PXUfkUU4uQaZOpTnNJb36/pDNe9InSiR6yJfuB7Z019Yknr9r5+NX5gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836779;
	h=DMARC-Filter:Received:From:Date:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TupZUu6CUDPxLHFuA98boX91WkL6N00raWcwM/sjbKQ=;
	b=5UeT//UUkEZxoYRY9qJ2LolQ/gJwiT0t2tv9cDqOPfxHf1/HLMIiFvN6efntYW6Qu8Cp
	 /iieTAFDP6B9yigwu4bWzYIJa/s4MD0nTPL1nHZgWcAHMJEcHHVneI7YgjYYaFvsTT1ON
	 ETdAd+vtCyfUo/1d+JMtzxM0Qw5X6eYZJzj2OCjZwL22HspQxP/GE8+Ko1Pg44uROmonW
	 7+4KrB0FU2sb/DuQozrXOcoJi92WWIxu8inpOWhzxewFaWjOec0ph1Vtlz7ciDJKkHS8F
	 u/2Djkt0OeaDlqZ/0vTHek2scy3w7vn+Ly/VPc3dlvMsuClBiKf85G/Itkj4Msy9Rng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C14B5606A330
	for <ntfs3@lists.linux.dev>; Wed,  9 Dec 2026 17:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14B5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 2ABA4C92FE; Thu, 10 Dec 2026 02:19:38 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Thu, 10 Dec 2026 12:00:01 +0900
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 1/3] fs/ntfs3: do not let a long volume label wrap its length
Message-ID: <20261210-ntfs3-label-1@snowrabbit.org>
In-Reply-To: <20261210-ntfs3-label-0@snowrabbit.org>
References: <20261210-ntfs3-label-0@snowrabbit.org>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lengths in struct cpu_str are u8, but ntfs_set_label() converts up
to (PATH_MAX - 2) / 2 units and then reads the length back from
uni->len.  A label of 256 units or more wraps: 300 characters are
stored as a label of 44 instead of failing with -EFBIG.

Convert at most NTFS_LABEL_MAX_LENGTH + 1 units, which still lets the
check below see that the label is too long.  With an iocharset the
conversion itself now stops a long label with -ENAMETOOLONG, as it
already did for labels longer than the old limit.

Fixes: 7832e123490a ("fs/ntfs3: Add support /proc/fs/ntfs3/<dev>/volinfo and /proc/fs/ntfs3/<dev>/label")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/fsntfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index b55311ccd..6b38a57c7 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -2670,7 +2670,11 @@ int ntfs_set_label(struct ntfs_sb_info *sbi, u8 *label, int len)
 	if (!uni)
 		return -ENOMEM;
 
-	err = ntfs_nls_to_utf16(sbi, label, len, uni, (PATH_MAX - 2) / 2,
+	/*
+	 * The lengths in struct cpu_str are u8. Convert no more than one unit
+	 * past the limit, so a longer label cannot wrap them and pass below.
+	 */
+	err = ntfs_nls_to_utf16(sbi, label, len, uni, NTFS_LABEL_MAX_LENGTH + 1,
 				UTF16_LITTLE_ENDIAN);
 	if (err < 0)
 		goto out;
-- 
2.54.0 (Apple Git-157)

