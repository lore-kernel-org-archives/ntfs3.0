Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677736;
	b=qYl7Ld2B0QGB/PjkTQONxqZwxWtnKjky1WwsCMURuohubLh2wdNJPqIdhzT9VYSYrp2y
	 Hx5q063ePc1zg3z+SQLRLV5mltmyI7v41jqlOA9vLXVY5Ie+fubQMor79uEuOANFPHOtp
	 GGWwLYGkXiDkJsHsJpbGfnOMYjVFJKOoyOI3yh8jUFuaYnZxHkwAxOnwqFe5NEtu9DvsT
	 0oXFr/fUVALnBf7QkzDX5bn1Dfa/kMtIfSzPOtEo0MH9DHAshOwtGjBSHo6tiTZEUGvMa
	 I/S9DUJkINNHS5ypEBsCqqok2HrZDv8ZTO6Am/N2Eu/qDQvQVyZdumdYTjjJZGaQOZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vC38bVYWeBK35Ug1VUbjNziCKnyyDS4bFW1DgGtH6zY=;
	b=vHX6FCkPlWFOuLLa8YYq+x/Wuk1nrLaoMEsvPChY8Xukjgg2NCkXNVQay2gIn0ptsqpm
	 1119jS8NSUmeoGsMDNS8DPFRAbBxxqNeR49U4GYvOZGhSvduGnf8r+09BRXXNKBjAtprG
	 ZNgnNDp2aAj1W8LCAw7aM/QSATpV7HlgFBnud02RC9TOkAruDgdGnqY+2crzuw91oGFaP
	 hOFR0zE13y50MtfZ6uqJmLXW5+2hhXLEhjP0Hcsukx2ecv1/LPPwusYXUj39wW3M9xze5
	 0ireGQwM3fME8BrKUHn9OuP9L50H9tdZHEp2ku7eYL58aMEyIZ1BQG6A7bhMPbOIouQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL8T2f6H;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683B1606A683
	for <ntfs3@lists.linux.dev>; Thu, 31 Dec 2026 00:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683B1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL8T2f6H
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9243e459b1aso95540056d6.1
        for <ntfs3@lists.linux.dev>; Wed, 30 Dec 2026 16:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677735; x=1799282535; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vC38bVYWeBK35Ug1VUbjNziCKnyyDS4bFW1DgGtH6zY=;
        b=bL8T2f6HLSP1aPkDX7hGkvqJcmZ4oKnSLMlf0BDcM3F0eyJUdZLfFVkOjvs2dym9ft
         gRY2xAaXnFdO7s/l3bq+AcKewlaBvhKFP6xzaaskMWXXQPJ9Zez/wcSd6WyNSKmwcZEB
         34OOr6dS0MT15I5h/4Mteg6hev4a3ZIsYUDDk/dGZi4HESYqJGBx6zR1LlcOuuPd89Sk
         qa+2zBqbQhruhJ8gkteBRAcP3FrKpnTIM/r5gxIhUVqQWcuNipoNxuNpWcjlPtRZ8YRn
         TdqS4kY+eSMqkV3ub2S5eVa/GQl7fUHk5tfQ7EsKGyEP7WPXzvB83twNdDSVe+7t80zm
         cljw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677735; x=1799282535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vC38bVYWeBK35Ug1VUbjNziCKnyyDS4bFW1DgGtH6zY=;
        b=EOPl1L2MbXZiKWeke6SsyB1iRNvtOxhvM2AdeSmO7Y4dPwtPeZgijABO9sJ9bLb32X
         Fq0lsw5NwwaEHych/WobDNi51k/1OeYjLLTfzRT312zK3lrWDQeHhmsh4SiD8siJliUA
         V/aAWf4yl9vOyohuPoHuKft1Xa2Sy1U7HAdfnbvYTQ3x7Vyh8aEjh0Fi/17wATI1gn+i
         1OGdx/B4XeLSIrnXulk/lmqfgFIQqY9uGGO2xA7GGrQQddg7WP7V3ihtK7qwdN26HI2n
         DLsBif7m/CaaiNmlCF4vR1VPm4iLoDEQf8t08/Ay8ee4xpI3iPwRiclpBc80JOXG4ait
         113w==
X-Gm-Message-State: AB4q+uF+Xm+yY/MqLVCGETu903Fgi87KXwTYWb9RB5HbkmwP3kI8CqDA
	kHsOP8xAr7uKSwiHr2szas/SjLbx760nVd++Sw4tjWCiqJBKZYZxYDZ+
X-Gm-Gg: AZFdTZfpKProcr8gQqHjwV8LrHrPNHEOVGbg9Z9+J/6JkWW9O5V1i8C4s6u9BKhr2yg
	XCre05B27wVlr0/k0OxY/wJ8jKZ5zjHV1AHYL2GkE7D3f7dn9gXm1Kp4dbQ8mA4rgAPs2rOo5qW
	FQ/THDJ8veOj72/Xe4AxaK5sXsSJK3eid/W3H6/wLTi7vHnRwWOH726HyMmGG4PofEvlfdvDlN3
	iHg/eYBwkfUzqt+WV9IbVs3we0Mt28cyvYe999X5T0GMjoEUku8mTRqmzAMJ5oVxMO/+pA3yQ8i
	oFzlwJKxP6TkfUGW/V/1HpudG32CSRbeZYrnDfuEZ1kMgBR5xGAsnE7dMP+ITVyknez1grNxvf9
	qyFiZNqJ+9HilcfQ3TWYazPHHVCJDvfu4R9VMb+wyh3/qLZwts/C1T5EkPBBaQg9IWGl+wNoKgl
	a/Aj+LQaWxunNIYXF59Y6A+ll/OYqyOHBlH750UZbVY9dv1dTMIBzgEMZtTq9Jr13vslnOwKhkF
	lbYZipz0+E3t0+Tslly4Ohr0Bnmazgto2wCcjPcTZPXqYB9IB/ttudRuhvJVYa7vRkt8OVbo/BY
	x1K2yoR6c8Ybgeqw0hGLk8Yv/aJV4JkdDGVPEy9AnunBX2DsmZhNLIWv5ssWHWbnx2IOqGQE8dZ
	CmjwheTedxmiZNYnRPb3SihCZuX0WJdT85za7BuT//hu8OiL/a96g2VDPBMXOBsc8kpz8JHLHTk
	umR2e0uGEOfA==
X-Received: by 2002:a05:6214:3d8d:b0:926:5744:e60e with SMTP id 6a1803df08f44-9265744eefamr321073836d6.27.1798677735405;
        Wed, 30 Dec 2026 16:42:15 -0800 (PST)
Received: from battlestation (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm250241706d6.23.2026.12.30.16.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:42:15 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Haru Yang <haru@ten.jp>
Subject: [PATCH v2 4/4] fs/ntfs3: take ni_lock to read the parents of a file in fsync()
Date: Wed, 30 Dec 2026 19:42:09 -0500
Message-ID: <20261231004209.2537616-5-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231004209.2537616-1-rich.varone271@gmail.com>
References: <20261231004209.2537616-1-rich.varone271@gmail.com>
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

fsync() can now also fail with ENOMEM, when there is no memory for the list
of the directories.

This patch needs the one before it, "fs/ntfs3: wait for ni_lock when
fsync() writes an inode". fsync() takes the lock more often now, and
without that patch another fsync() of the same file would skip its write
more often.

Kamil Chojnowski posted a patch for the same fault first (link below). It
opens the directories after the lock is dropped, while this one opens them
under the lock, because a directory that is removed in between could make
ntfs_iget5() fail and mark a healthy volume as dirty (from reading the
code, not from a test).

Tested on ntfs3 master in a virtual machine with KASAN and lockdep. When
one process renamed a file and another wrote to it and called fsync(),
rename() or fsync() ended in an error 507 times in two runs before, and
never with this series.

syzbot reported a use-after-free in ntfs_iget5(), called from
ni_write_parents(), on 7.0-rc5 (link below): the MFT record with the name
was freed while it was read. From reading the code, the lock prevents that
too. The report has no reproducer, so this was not tested.

Claude, an AI assistant, found the problem while it tested another change,
and wrote the fix, the tests and this message.

Fixes: dcd9d6a47199 ("fs/ntfs3: fsync files by syncing parent inodes")
Link: https://lore.kernel.org/r/69cbb62b.050a0220.183828.0029.GAE@google.com
Link: https://lore.kernel.org/r/20261030-ntfs3-resident-fixes-v1-5-7b6c857d4330@diath.net
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Changes in v2:
- Was patch 4 of version 1 as well. No change in the code.
- The message names Kamil Chojnowski's patch and the new ENOMEM, and
  says that this patch needs patch 3.
- Names a syzbot report that the lock should fix too. Its Reported-by tag
  is left out, because this was not tested.

 fs/ntfs3/frecord.c | 41 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 37 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 2df2240025c2..963aab3e872f 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -2962,7 +2962,7 @@ loff_t ni_seek_data_or_hole(struct ntfs_inode *ni, loff_t offset, bool data)
 /*
  * ni_write_parents
  *
- * Helper function for ntfs_file_fsync.
+ * Helper function for ntfs_file_fsync. The caller must not hold any ni_lock.
  */
 int ni_write_parents(struct ntfs_inode *ni, int sync)
 {
@@ -2971,11 +2971,36 @@ int ni_write_parents(struct ntfs_inode *ni, int sync)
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
@@ -3002,14 +3027,22 @@ int ni_write_parents(struct ntfs_inode *ni, int sync)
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

