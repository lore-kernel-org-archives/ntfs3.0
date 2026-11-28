Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888528;
	b=E3GSJJt0e9H/KrHboPQZlsqlRV3iJB7XP/MtGvaWAuJA7qHz/NlnbsitqhVGqiAcStxT
	 netp00XJob4DQXsJMDqvJyPhfWcgbt5IKloSOswEBakFWmkPXx6/xYyLJNvd1/ojXBky4
	 MqCoKWmPIGv2TTMDkQxdFkUvvWQejCq4gCn1CMtlqhA8YyFUrNrRF9q84mCVbRT1CifIt
	 C2z8M9IaKosvC7VOsh8szlCGWEnF5S3tp93lxotRhHsP6s27zMXM3CV6VRXxT6mBOWFp+
	 +kKY4Xi5NyUGHg6IdHDSsAwCGjXtpWBsfqPcPjkxhvKIprhGsA5X8156eQf8LnJBlhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=h5zb6lJQYMDwWAEEeMmJwC7b/7ybw72JPoHqzCfadr8=;
	b=wIOKTcuBbubqiqT+UXyVzfWyswVZO87mbDVw3jTzMfudX62qrRC+OVMynV9Nk01fkifP
	 PK1h6d97l3LXamIodEFS0TmdxIoLMPpm44L6gqLlRkiQlttxY/y136ZTX9dPzgd1KfWD7
	 rgWn6YjVzDQj7fk22Ij47/61RkpovLFdqHfnE8C0FetWjaVDXPWz5Ndoemx8lgYNLziKM
	 xRVT8+oVPh7/uJ1iNtcB1AkToxK6me52tHjBYFZ0t+KpFSsT6/o3grAjHtLMOnRPtrsY4
	 6f7tGGmpXyoVNblq5lCa/ys4sq0dC+92A+ee8GaE5JU6hdswDBAGXxll3gMePEyVDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzmnTmS9;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED8C606A31C
	for <ntfs3@lists.linux.dev>; Sat, 28 Nov 2026 17:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED8C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzmnTmS9
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so77921435e9.0
        for <ntfs3@lists.linux.dev>; Sat, 28 Nov 2026 09:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795888526; x=1796493326; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5zb6lJQYMDwWAEEeMmJwC7b/7ybw72JPoHqzCfadr8=;
        b=EzmnTmS9WzwHkk1gR83ZABdjr2mHkcC4HdVjry+B3d4+/bLVn1lJUPCLcwB1aaXOVu
         dIFhIzrS+05zvBUEAOwAnAXkSofo+ckN07A7/YRgbUup0tl5duUuHSLTUCvkaBHiIjhG
         twIuTrYiRNsUF/o71pSXjhdNGAZIdfYQJunVs+yDz8MLfFLEPY1w3VlU2TYhC2RAWRxq
         GbiXiNfW7UWkjpJuK57nLTScLsEs5low8Ct/ErV+nXXEBoSgV0shzQ9ugDXdA2BPXbjD
         HsGVW22sHdMVHMHv2kAaaOb7yM3JTjvO2hPubqWb1Y9c9bZrpDe8EHXXpEncsUoxg2Y/
         vQAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888526; x=1796493326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5zb6lJQYMDwWAEEeMmJwC7b/7ybw72JPoHqzCfadr8=;
        b=GfQxKJURpEHwmiSZo/GXvOvXSHNV3+yuy7nqXDC6bkgpbCj4YZhOgPsijG4TiGISrL
         eRn817hEFJcb8APRVkAhqAfzvj1CmgPWaqROQiiDINUSVsPHT2nmvPebHYqyhV3r14E6
         cpKVtMX3dPj5W10hnHh9iv+d4A5tKbzoI0VofgkpcrPA5xW4uLA63wWoMtDp/s19WhAZ
         KHgPy0ANgalnP8WwmOXYYUp2n7Hqe7Hh3x6kVrk5YZ/1OickGEtGbniaMn6Lq433NSEU
         ah1e9v6SvY0/svekwEY6De3DDLxEdtJW5vBmrLtJj+AVDs8KWMZufShwN4toc7xd5tCv
         LFbg==
X-Gm-Message-State: APuU4Z8DYyBl5uQszb+Gkphdn+K4fxFRODOdSdTv+jCfQSO4Jx9RUgzH
	snyAzEJ+fo8ccNbonh6uPtG+DZagdmbNqzJs3nQ76Ac/3X0nhLio0G0PUvbYpQ==
X-Gm-Gg: AZFdTZem5JuVaBRgBwMIxf+s3mgqebPAb4r4moVp/jVM6VO4Df2D3xjX9smyeKmagLh
	FRyudDDXYG8Y4sD+BFAOLnQgNt+WIHWu/UBQBX5Lc3OmnxLU6m+Wjj3GuwZ9oww5Lbbnnz4SGwH
	Dp5cyNyXrRnOsls5jfmVkgy+FXi6c8W8Yfo/ZOM3aFuu9lFYH8Li99yR2R81CU+rAOF7FBRCpoS
	sMGjYekpCjoLiu71Sqk4Tjlu1HVC6ov6vzoZI5sZrn1UkcZyqkvydYTmSCNt7BK5ROGZj/+c/qQ
	7AnFT5KOEYidKleB9j/zE14VfcXbaqcr7J5dvi0L9CNwzfxLqcGSORGTCyfpy3Ki3cDGCYe86kA
	4BeTRFFiCI8Dpp9JwbbygW2ttig76y5iTL0q3JkACZt/FALX0JZFCapvEfqScSMLvCHB58plNmY
	4jtUSoQzqb/SZ+K1ylCi02xggtqStW8z21YOIhOTQsh5W4eU14uHYJvhqPC0P7AdNkRQYsKLxTf
	hYEjI9XUNW10P/eMC2jnkISFERWQ/efCa+CoBt5EnpjLWl9LuQ8HLaR+GeIeCLxqlDvOKzB0XgP
	iITplvlKvaBJkTbZ1fwCaf5Z8BGiXVbsTRKuGXDy+xhPzdVFqxc3r1Fd9gIaChvnaWV0/gHVl31
	GzvqxNOaiUOtU4xNi3OVbB9XLLbY2cAUhU4d82nrPT5ckVno=
X-Received: by 2002:a05:600c:6218:b0:4a0:1b14:e283 with SMTP id 5b1f17b1804b1-4bb887c341dmr579051515e9.1.1795888525765;
        Sat, 28 Nov 2026 09:55:25 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([105.97.33.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm810277255e9.7.2026.11.28.09.55.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:55:25 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	syzbot+daa4cd155cd8696efe4f@syzkaller.appspotmail.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Subject: [PATCH] ntfs3: set iomap uptodate bits when zeroing folios beyond i_valid
Date: Sat, 28 Nov 2026 18:55:22 +0100
Message-ID: <20261128175522.4263-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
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

syzbot reported this warning in ifs_free():

  ifs_is_fully_uptodate(folio, ifs) != folio_test_uptodate(folio)

When ntfs_read_folio() zeroes a folio beyond i_valid, it sets
PG_uptodate but leaves any existing iomap block bitmap unchanged.
Use iomap_folio_mark_uptodate() to keep the two in sync.

Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
Reported-by: syzbot+daa4cd155cd8696efe4f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?id=f47e98cd0b0abcb731eb137d938f08861dbae58a
Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
---
 fs/ntfs3/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d182dd..1096534ffb98 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -849,7 +849,7 @@ static int ntfs_read_folio(struct file *file, struct folio *folio)
 
 	if (ni->i_valid <= vbo) {
 		folio_zero_range(folio, 0, folio_size(folio));
-		folio_mark_uptodate(folio);
+		iomap_folio_mark_uptodate(folio);
 		folio_unlock(folio);
 		return 0;
 	}
-- 
2.47.3

