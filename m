Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662814;
	b=Er7oyibiAvO388vfiVPcUkYdkHftzAQN90QWKNiafTgGoSCurcHPGLpn/pNfkVzCnsdn
	 aNjO2DnFDV/g+IF6+MhpLuPUeWU5xVSsNFyp9IVBDpkhQXi8ZkUi7yvcBgWLqtpUcZGQS
	 E5yAB1EwAGnEdJNlZzTeWlCnZrXrt0PsfP6as2h0Nr2Z9vTf9EWCx9ANIQ3PXK16+vdWu
	 aH75raaE+uRIMxPs6axeqa5EFEuvP/XUED0hPHXclc1ESoBscHSxv0ebgCQ2Jbu487zO8
	 6fFZxnYQvsZuG3pkzKuY+BYFTuYsaWapr2hlC/ZyiDQEzvfP5TQ6FxLW7f3g+wdbHjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N3mf5BuZ9/JGTRwV9Izn9jJJuD2zcBk7GY1erN2ZjCM=;
	b=CjySSGseOvmzcYy0dM8kkMBm6os8lYErCucAEq2IsxQk4CkkVGXjqyeQxnIWk/wCQU0c
	 SwNsYh4RAIubtmFPY74r8tXvVXe/rnuR6zaP+9UUe4fvzFWLmgSZ3sNR6jOAYH52663wo
	 7jOW7qt3LSe2pVTrNNCabDdus11h1Frjg4Vyy4PVaHWMOymjolikWLuDBVFPLsUPcCgZe
	 v8+Eew1K44CEXyzu4qlq1f0SqCIRubdRFTmw0HXMsEz3mjZxP5CZhhEQM9XVvpZFQvklO
	 Ec5bGf5kgegj2Gn0uHwx6nLB41l3CBw7wMc+A3o0U8UxcfDl4sTK9B1CHYbznXDiUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BwdJ45Ye;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B933F606A336
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 17:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B933F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BwdJ45Ye
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so5227127c88.0
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 09:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796662813; x=1797267613; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N3mf5BuZ9/JGTRwV9Izn9jJJuD2zcBk7GY1erN2ZjCM=;
        b=BwdJ45YeCzbvalsCbWDpoyR6hAY/X5poOPHXPe6OwmAgBczdoQvMKNMHr6qy24DedG
         R6kXzkUZujZZKt1f1qrNB8SGENw1RpE9uxWsm0lbTulaZsS0w2cuL1sFuFA18+gAqzBv
         euhLkCGoTgA1dWA0UH4cGKZureNsd94vDfuSM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662813; x=1797267613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3mf5BuZ9/JGTRwV9Izn9jJJuD2zcBk7GY1erN2ZjCM=;
        b=Wyj/doJf9WJCCF8lUDTOeqjkyp5oFT9QEdZ7Iw2zifwWYfpCY5/zYAwKVSkfIIKnMf
         FvoEJTtMRFHwNrHvEShabPNu/gKbciMA8qJhW6PMll6/HTij+5FJHGN/fYB7h2UHh5qT
         9FYXQSJSLOqR3DV8tESr5EeywHEqxqV7zGnCZ7eWTFA6ZAPmjekWWvBIAzWe2Lj/jmqh
         81ElUN6TEQyik58T6/Q7rH+Ul++528pWm9JSAUPebO2u5mOMEsGU0dPM/nyhcNdOD+kL
         8pjhzX8B2BG9LqdQZoDxScrcFcP3ecmNRGdF4fW9fX5H5QPMuzWiAhq5IFZAyn3mgGG+
         Z0CA==
X-Forwarded-Encrypted: i=1; AL+hErGTh4sgKkWwY1KkqAV9o5fdU74DlvAUtlc0BTs32nLOAuyTn/aewLhq8IEniwRsU7pxNkay5Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/EBN7493iCiBGv3O49+hsE/nFJTvyEqgjAwBbOV+es7kGTz/Ym
	aiAUCAxrWJojQ8nrJ3beYVT0VkeuWdEcxHLVP4vEwqSuHVAFi7MQp5c96JHGfgpAJhw=
X-Gm-Gg: AZFdTZeJM+quROzPyyY4BfcZahp9Ls+eSPh5/pbnfG/SxAbPl+A50M+d1NbR7ZZq7+6
	gtGRrjxd7vERjktBlKU0WU4OK3l3ldyTkpO1wJiST3M2UdL+ePf6z9QI4rdjJnoj3UaPVs5bele
	IaT6mbzwGVmtxIsXcPMySRlDFxbZDANBF7eA1MBSiKnz+tJsaCz/5jGd8WHABdjjw7rg6dsyQZl
	WhcvkbOu860kc7doQpxUWqKm32i6yNlYd/3qV22dcCriUo217uDnyk4YRw7uRHQTHGq/EY18ce/
	UO8B6QZHW05D/5oCgWS/Jwuk6PolJ02l24DjMQrWX8XCmnkBxsDHWr6CtEYjea/MQhstXkrbnFf
	i/XpE/8AMQdTMX7poJGDTAj+43b9lZR0NkRqHN1FM6Z8SV39+qTK/F7RbkwWa+7OcuiS56JQwyY
	6yguycWcx/dVkE32S/avcEtHjR4Gq8w06qpd1Y1aVzzBypbXXHSfP9x+g+qeStZe/q2XOekyxxl
	6c/W9J2J+OqMdQOLoyv2aHxCt8/XBwjZOIuEMkW4Ufljx3OTG2uFrd47HnNnje+zu/XQAkC5zk6
	tY8UDJRQbDN3Ja6HhQ4WIXpACK/VoNOMYWhr02lMsrBeHynXvQmbT/APy0oUsi1VvWQvYDy+lQC
	mhmTk5xjBJzBxUBekC75NZxrrVj1AlqM7Ib5dZh/VfvUDkPipZv+IYlkDdXeO5f/o
X-Received: by 2002:a05:701a:ccca:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5d7258d2emr11245936c88.32.1796662812399;
        Mon, 07 Dec 2026 09:00:12 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm42707530c88.0.2026.12.07.09.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:00:11 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: do not return a stream inode from a base inode lookup
Date: Mon,  7 Dec 2026 22:30:07 +0530
Message-Id: <20261207170007.2894137-1-piyus@iiitd.ac.in>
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

All streams of a file share its inode number.  ntfs_test_inode() tells
them apart by ni->file.ads.len, which is 0 for the base inode but also
for a stream inode until ntfs_init_ads_node() has set it.  A base
lookup (ntfs_iget5_flags() without a stream name) that runs while
another thread sets up a stream inode of the same file matches the
I_NEW stream inode, waits for it and then uses it as the base inode.
A stream inode has no MFT record, so ni->mi.mrec->seq is read from a
NULL pointer.  Lookups in one directory are serialized by
ni_lock_dir(), but a hard link in a second directory is enough: one
thread creating streams through one name and one opening missing
streams through the other got, on a plain volume:

  BUG: KASAN: null-ptr-deref in ntfs_iget5_flags+0x19e/0x2d30
  Read of size 2 at addr 0000000000000010 by task p/9514
   ntfs_iget5_flags (fs/ntfs3/inode.c:746)
   ntfs_iget5_flags (fs/ntfs3/inode.c:705)
   dir_search_flags (fs/ntfs3/dir.c:318)
   ntfs_lookup (fs/ntfs3/namei.c:96)

followed by a NULL pointer dereference oops.

Make ntfs_set_inode() point ni->base of a new stream inode at its base
before the inode is hashed, and let a base lookup match only an inode
whose base is unset or itself.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to c3500c5ef648;
applies to next-20261204): the oops above in the first run on 3 of 3
boots before, none in 5 runs (100000 stream creates) after.  The test
then shows a separate problem: stream lookup and creation use the base
MFT record without the base ni_lock, so the base gets marked bad.
Reproducer available on request.

 fs/ntfs3/inode.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d182dd..43b1e365e1a8 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -22,6 +22,7 @@
 struct IGET5_PARAM {
 	const struct MFT_REF *ref;
 	const struct cpu_str *name;
+	struct inode *base;
 };
 
 /*
@@ -666,7 +667,11 @@ static int ntfs_test_inode(struct inode *inode, void *data)
 
 	name = ig5->name;
 	if (!name || !name->ads_len) {
-		if (!ni->file.ads.len) {
+		/*
+		 * A stream inode that is still being set up has ads.len 0,
+		 * but ntfs_set_inode() has already pointed its base elsewhere.
+		 */
+		if (!ni->file.ads.len && (!ni->base || ni->base == ni)) {
 			/* default file (not ads) match. */
 			return 1;
 		}
@@ -685,6 +690,8 @@ static int ntfs_set_inode(struct inode *inode, void *data)
 	const struct IGET5_PARAM *ig5 = data;
 
 	inode->i_ino = ino_get(ig5->ref);
+	if (ig5->base)
+		ntfs_i(inode)->base = ntfs_i(ig5->base);
 	return 0;
 }
 
@@ -694,7 +701,7 @@ struct inode *ntfs_iget5_flags(struct super_block *sb,
 {
 	int err;
 	/* Pack params to pass in iget5_locked. */
-	struct IGET5_PARAM ig5 = { ref, name };
+	struct IGET5_PARAM ig5 = { ref, name, NULL };
 	u64 ino = ino_get(ref);
 	struct inode *inode, *base = NULL;
 	bool ads = name && name->ads_len;
@@ -705,6 +712,7 @@ struct inode *ntfs_iget5_flags(struct super_block *sb,
 		base = ntfs_iget5_flags(sb, ref, NULL, 0);
 		if (IS_ERR(base))
 			return base;
+		ig5.base = base;
 	}
 
 	inode = iget5_locked(sb, ino, ntfs_test_inode, ntfs_set_inode, &ig5);
-- 
2.34.1

