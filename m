Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024317;
	b=gaeRIKy7Keld6Mf0z+88ZL8/ELa7mpMXfDt3SUHC8UKHqUSsNiDEpNRtETSriCw1dMRv
	 By/LXypQ9Qc42HcdSBtJG6C94f/WdJzNUk7oPSN871jzqWnx4irky9/dGMUTgaPUu5L1C
	 g8+8/JhbIhNSbvf1PpnY5NYPgMJutHkBpx+EBnubFJCKtxhm5NPMtFl0VkmMBrjSN2Zo/
	 9KrvFO2WFGCU8vB49TJPeC3CUqE3RWaiK+Mb90PT68or4yIunC6dXWJQi1iiY91YMETaW
	 92vF4DdWl5TPRbqMiJX835UiUNYoW1tOnQo6KHEDyLSylswf5ZQsLWh6gLkOfpWsI4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cVN9g8lLxNBt8YFnn0x8bi10jysSftOGXEuilptUsyE=;
	b=eEqBQFDJ78avZUZMGMOPY5+Eg6/dBZPlDDozF80l2RCAIR3/Hj8nYWjiKW984Jr1r1fX
	 uE/tZWU6SsQ5VIvReHr11LuMcjVlbfmrOKbRVBj8cyWuuPDG8hFz6cCgDlWHrGzTqD9yS
	 BowoIlLlIKpoaiAQRKgT/A6o7MaYIgWouOzv1dJTFM6C6roRrQmYC7mFl49QYsDZ0EMRH
	 oZDkpQCWsLLgyzqeOXLxk+I43nmFtYr8Y5V/60Ps6QGnlf5bydzfrSmmxmTepwNS155dg
	 k1SvY9//I3eIkZLNicx5W8VGXA9TL1Uieog2S+123pp9/p4ebUMkCOh2KCPAXjE4zdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3G3yAce;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E09606A333
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 11:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E09606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3G3yAce
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56070770cafso13511611cf.2
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 03:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024316; x=1798629116; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cVN9g8lLxNBt8YFnn0x8bi10jysSftOGXEuilptUsyE=;
        b=O3G3yAcetqEiTiEAtS1FP8jg8F2GlStPI4LsYqncKQaGd3hD7TFvaosg+NhJRueUtS
         Ugjv4cBtDRtWOOWdVqwaoCSRhzTtyFOofpGzUUy7MZTSscs25zKt/2jeGaPi17XFxPJy
         CCW9go3S1WTFnEEeW9pmCW7SinVP+XCelViLLs0DlwojzfOfWHGEuiVYFNyaJWMxt7kN
         WIZ/5503ky6rsoPTopVTNHMtEhueWU9UzU/pHoLGQ20KyRqQ05KCU5rgO5yD1FCPRPLO
         Ml2OGhRCB8Xob5NMZPiSbxm8QbMRveJQ/dWsKQ3cR2eTjHj/xbueuMMHM2D/sU0H9/UC
         chQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024316; x=1798629116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cVN9g8lLxNBt8YFnn0x8bi10jysSftOGXEuilptUsyE=;
        b=eDy//+ZTZwf3yEyqUvgr3HmpobRhxD0AhGtnX5FMrDOLQk9ZO59Nf+7Foe1itdU3M1
         BOuUy/DARtFr2/6tupNoEB9GxN1Fh1z80Jwtf5qemt4026UHIVX0fNYap1V++nczyG2X
         j9MmXSqFqclv8SQ3hpm9WhTTSIweVOTalQZjHB5sPeaRGvWWH6aq2zlVZl/1TkFKM2LZ
         VCDdTk7uZIZjmYNR0MMIBNo2bmSMiMWeHz3j/he/EBVDXK3QuzIkim2Ue+ZT9gScxWW9
         SR6WwNiU9pvXOG2+Cld+kHj5W21rQOvwB6KfNspOl425UyCeF91f+wGxVX3tK6zHOUOB
         yPEA==
X-Gm-Message-State: AB4q+uHwgqX9WWbMqf2kl87lSlFel341fIkGzDoxZ0ZRe+KFnaXyvYiT
	iHCHXYq9KDMLvjrDqC1kHO/9L2F1d+efBG/IRxfdehtt59t9ynlwAG6pjdeeyQ==
X-Gm-Gg: AZFdTZfds4mpWrx2HxVYQBRr/LnBsywUWIUiDTLYP6/yQ6IvxD90Q1RBYq23SN0eUFw
	JaZeiKrr8WeHU+Iw+8L08lvGKAycXQQydCBK8NQfDhLdEhNfLYxsofR8OUDHUnaBV3u7wBmZvtw
	BYWFLAb2dtBf1inKYkn0Nu1HSH+Mq6nCs2QY7mCUnaInEF/I7g84v2IrbMfOU1AEg7Ke9NlzbP4
	GGZhU7O0tMis/7oDD18vRDf84Lu3unTPtPAmO+DCc2X42GxrWx51BeJZ6CVXoOZrw9B7zGAGRa8
	Dn8qZSvam5iLL+x2WLFKvdq9TX4lh8HM89J3G/2qGP40RT/9tCFLe+pLKFdFsYxuGG2WbbLd3bF
	0t0o+QGBfqG3c60PktsPEwR46BO0gaqZMM2ltxSosu3+QfbQhRidw1lJuF5wHIBOJqQIq2I3WQt
	7gPdNbj7E2jAZ/oCODYQgUBr3FWfd94M5pIBmqzCYa/DyYp+ttS540kKxnIiugFk1yfuyBzcLRB
	zzze2TFl61w0G1dqawia0wIRJbcR6+GOIkvDDEBi1v+YPbib1nAIAqlclJUdGHJMYFcruzLbsj/
	nP69vPjqxZQg4IRCgsF/I66oI/CF60sl+xECaF1HnxHsFrRUDRLRzN+aEniT/WhX+/C48ddbtgj
	f7m8kZ2kadCdlJEcJ3QChOX/BNQ3lu2mib+GKjEdNaFgT1lmb7Z97
X-Received: by 2002:ac8:5d94:0:b0:560:3d60:c7e3 with SMTP id d75a77b69052e-5608f48ce1emr102612021cf.57.1798024316214;
        Wed, 23 Dec 2026 03:11:56 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm113461121cf.24.2026.12.23.03.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:11:55 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>
Subject: [PATCH 4/5] fs/ntfs3: take ni_lock to read the parents of a file in fsync()
Date: Wed, 23 Dec 2026 06:11:42 -0500
Message-ID: <20261223111144.998658-5-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223111144.998658-1-rich.varone271@gmail.com>
References: <20261223111144.998658-1-rich.varone271@gmail.com>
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

fsync() also writes the directories a file is in. ni_write_parents() reads
their numbers from the name attributes in the MFT record without ni_lock.

When another task renames the file at the same time, attributes move while
they are read. The search then finds a broken attribute and marks the inode
as bad. Every later write or rename of that file fails with EINVAL, fsync()
can fail too, and the volume is marked dirty. The number of the parent can
be wrong as well, and then that directory is not written.

Look up the directories under the lock. Write them after it is dropped:
ntfs_rename() locks the directory before the file, so waiting for the
directory with the lock of the file held could deadlock.

Claude, an AI assistant, found the problem while it tested another change,
and wrote the fix, the tests and this message.

Fixes: dcd9d6a47199 ("fs/ntfs3: fsync files by syncing parent inodes")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Kamil Chojnowski posted a fix for the same fault first:
https://lore.kernel.org/r/20261030-ntfs3-resident-fixes-v1-5-7b6c857d4330@diath.net
The cover letter says how the two differ.

 fs/ntfs3/frecord.c | 41 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 37 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index f1c4864dd826..2171e717f696 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -2988,7 +2988,7 @@ loff_t ni_seek_data_or_hole(struct ntfs_inode *ni, loff_t offset, bool data)
 /*
  * ni_write_parents
  *
- * Helper function for ntfs_file_fsync.
+ * Helper function for ntfs_file_fsync. The caller must not hold any ni_lock.
  */
 int ni_write_parents(struct ntfs_inode *ni, int sync)
 {
@@ -2997,11 +2997,36 @@ int ni_write_parents(struct ntfs_inode *ni, int sync)
 	struct ATTR_LIST_ENTRY *le = NULL;
 	struct ntfs_sb_info *sbi = ni->mi.sbi;
 	struct super_block *sb = sbi->sb;
+	struct inode **dirs = NULL;
+	u32 count = 0, n = 0, i;
 
 	if (!is_ni_base(ni))
 		return 0;
 
+	/*
+	 * ntfs_rename() changes the names, and locks a directory before the
+	 * file. Get the directories under the lock, write them without it.
+	 */
+	ni_lock(ni);
+
 	while ((attr = ni_find_attr(ni, attr, &le, ATTR_NAME, NULL, 0, NULL,
+				    NULL)))
+		count++;
+
+	if (count) {
+		dirs = kmalloc_array(count, sizeof(*dirs), GFP_NOFS);
+		if (!dirs) {
+			ni_unlock(ni);
+			return -ENOMEM;
+		}
+	}
+
+	attr = NULL;
+	le = NULL;
+
+	/* Never store more than the array can hold. */
+	while (n < count &&
+	       (attr = ni_find_attr(ni, attr, &le, ATTR_NAME, NULL, 0, NULL,
 				    NULL))) {
 		struct inode *dir;
 		struct ATTR_FILE_NAME *fname;
@@ -3028,14 +3053,22 @@ int ni_write_parents(struct ntfs_inode *ni, int sync)
 			continue;
 		}
 
-		if (!is_bad_inode(dir)) {
-			int err2 = write_inode_now(dir, sync);
+		dirs[n++] = dir;
+	}
+
+	ni_unlock(ni);
+
+	for (i = 0; i < n; i++) {
+		if (!is_bad_inode(dirs[i])) {
+			int err2 = write_inode_now(dirs[i], sync);
+
 			if (!err)
 				err = err2;
 		}
-		iput(dir);
+		iput(dirs[i]);
 	}
 
+	kfree(dirs);
 	return err;
 }
 
-- 
2.56.1

