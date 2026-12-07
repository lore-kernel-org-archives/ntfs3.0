Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653872;
	b=U0vyFw7ChiGPZPr4gAJv54Z4p0sa1SR78ycW0fQWv/G8MF5k3x/vT9xenpF67jnx7UC/
	 P0fNDtMEPpIhBFlKdENDq6fbeVOclmiuC6t2FCxwgo41VuZ2MK5SvJ+LklPmOGMMz+z5I
	 BCCujaBJB4r7Gjpq14giZxr0omYOI3OiNtYVKX9PapJZFZgIfOQVpoeaTlciUMlhddn1j
	 xMA9VB0AvL8OlYwveRI277QoDaNPjQ+NwxfB4Pnacx4BURxmzHDBXctOy859ly+UxWmzr
	 1Tkk2bZ92BXyAvuHqUbqOB4XAHlTgZ/1/e5i/KHiSynBBkBARUGkXKt8FviF6SbRzlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yhTYy5JQXHctTKOfrKTYw9CdiCPBk2NVoLVk9xfvKbU=;
	b=K8ubAiuJRk8Reqbm/U+80nlSW5ENyV++tjrATQm/fYmVa36Dfrluba04PnlyoXa6Yld+
	 sF86mhavTlEf7rLGycvvWv04XGlaaMFoQNNfxSnHFlXHs/xtPGLD+BULlcMicnONOxIO2
	 gnYVE4WzySQO/0LCCcFZIf+11KATP8tHkgQQDY0DxsGcZuExylDkqIL/f0Yy67caC/Gjm
	 VnB3JAeSpylmyDIlelzgWuUFm10y8wCIbJjrT9JuS8zgsD5DefKO3aT8cq3iUKeOEWCD9
	 kOBHq8gXa7ttuK+42Eisw3oJOPWpxBriLUa3tyV4KMZh7Cods5NpIZXGbVm+XVHao/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RtbXCIL4;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5082606A31D
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 14:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5082606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RtbXCIL4
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso5222198eec.1
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 06:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796653871; x=1797258671; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yhTYy5JQXHctTKOfrKTYw9CdiCPBk2NVoLVk9xfvKbU=;
        b=RtbXCIL43wfBUD8803d5RS8zzRpyYKI4IOeSYQpjKxT8MjABfC3xckwROaNFa3v8dw
         puKm6RD4NvNRlLsLUP6AZ1+dQyx/v6fYVNvnV+Zt/BV1R78UE7sTLbTqklO9DfjhGRbH
         8yLdBI/m/gwnUk+DXuJGOxqCaX1v2nOp9PXIE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653871; x=1797258671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yhTYy5JQXHctTKOfrKTYw9CdiCPBk2NVoLVk9xfvKbU=;
        b=Z3Uzxx46u5JpbwjyexNFiYU5lJCFoNSSmn3Zc9PxqYtFBJhnMhbL5IsHnkP3C70l0o
         VsTz72/viRzcDx+J27rQshrQuqjATKRdMndABYtlITr8iX7piqvWZ4ke1qTXjubCJc/K
         rUXDtK724Mz8slBg60ID1K+/Fu+nuJHjfH9EyboCi0r/GR+L2bQhn3BEtCuKYKzEGHGy
         ST/pu6XOhx6GHFN4s3/uP9Y/gvCHQxK3a1sIxhcUyobHKV702IuFqnTVCdv+itoF57gC
         XDuCh+jQPYSTXxDeEN8s2/2rHnlDgaeQ4mZQxD3ek29kt6TqGQw87NruEPTQcbeLLDcT
         2Idw==
X-Forwarded-Encrypted: i=1; AL+hErG43/tL1mQoA88ATthJKpmviniUgHB0hbViJ9vpvD9D7graBoMcLBP5ntbOGhOejh1tIfzlGw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFnRlBHa0FE3kPrIcTME5PG/X25NxE6hE8myVLy/k5UGBsUqlL6
	+1XR9P/qq+GCkO35SgK8hltIZbKs1187JdrwpPKrM0D1D8C0QTrMTm4zi+Tx9Eq8o5ogUjJcZNq
	lBfCJMCqBzQ==
X-Gm-Gg: AZFdTZcnvrxw9NaU1bvuEVAmd5MsbZwyji6JU49sH+3tYwfFKpWf1OxmOhvcubvsRVD
	aOottwx51GRJYRnZ6KOyEKth//zZJLFz+af7eKxSAcJ/UCulKVR02/ViMW6/JCmugfRDgcK850X
	mi9Y9vjKg6hdxkXLIFh9IR/PmSb0ZLml+yzmD0P83ogrsq8/bRFoFpPRHrtTehEEN+ozOcfIFpm
	5azA812zfWTpf9mT5a2e8gcbimyVNZOCEUiE4Z7ZzrXged5h4MMuSb7k/axzWBdvruWviqBg2nc
	b2OW3hfOiGcou/OJMJSShbwCoJaDmMggY7LxUDaBJy1tAvXGk6O/A4DAHHeGmdAeOOR9cUYf+qI
	h3w1YF3QxcD/ZVvtRzxbOnR7r3cTN0ShfAI4LRGXPtZfIoNSoLMmbl5wvCAprhmUY0AayDVuj8a
	ORO/6USd80w4gSDn8Ol00kolpGhOCCQxeToxjmmf2SeatVl2ca6BKutk01T4F3AS4+8v/aTc7rV
	Umr2C6URg+A5ggVj/NGOSIoPgDMBzFYDcI0LkYKVsMuNxZrDo9UF/2VvZ1N+dJZ4ZEUa/EckCcl
	osnZkqiu/P0b4hu1dXYwUtiUyYMM5h45w+zb4yPvkgAwyud+zVRJ/UBwdwxPNE3yJqoq/fCjADP
	aoJFTlm9ExUbRbptMZa7RnMJO6Q69jcudlMk0OeBG6ac2KLCTungsqyw9FoL62HZ3
X-Received: by 2002:a05:693c:65d1:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38751fe5019mr10035160eec.3.1796653870458;
        Mon, 07 Dec 2026 06:31:10 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm66161746eec.10.2026.12.07.06.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:31:10 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: free the stream name only in ntfs_free_inode()
Date: Mon,  7 Dec 2026 20:01:05 +0530
Message-Id: <20261207143105.2695891-1-piyus@iiitd.ac.in>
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

ntfs_test_inode() compares the stream name of a lookup with
ni->file.ads.name of each hashed inode with the same number.
find_inode() calls it before it checks I_FREEING, and evict() unhashes
the inode only after ->evict_inode(), where ni_clear() frees ads.name
and sets it to NULL, leaving ads.len set.  A lookup of a stream that
runs while another stream of the same file, with a name of the same
length, is evicted therefore reads the freed name or passes NULL to
memcmp().  Unlinking a stream evicts it.  Two threads, one creating
and unlinking streams of a file and one opening missing streams of it,
got this within seconds, and then a NULL pointer dereference oops:

  BUG: KASAN: slab-use-after-free in memcmp+0x7b/0xb0
  Read of size 8 at addr ffff88804c96d0c0 by task p/9511
   memcmp (lib/string.c:665)
   ntfs_test_inode (fs/ntfs3/inode.c:674)
   find_inode (fs/inode.c:1060)
   iget5_locked (fs/inode.c:1399)
   ntfs_iget5_flags (fs/ntfs3/inode.c:710)
  Freed by task 9513:
   ni_clear (fs/ntfs3/frecord.c:135)
   evict (fs/inode.c:829)
   iput (fs/inode.c:2051)
   filename_unlinkat (fs/namei.c:5741)

Free ads.name in ntfs_free_inode() instead, which runs after the inode
has left the hash and an RCU grace period has passed.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 and fs/inode.c identical
to mainline c3500c5ef648; the patch also applies to next-20261204).
The two-thread test above: the reports and the oops in its first run in
2 of 2 boots before, nothing in 5 runs (100000 unlinks) after.  A
drop_caches variant: 5 of 20 runs before, 0 of 20 after, same output.
Reproducer available on request.

 fs/ntfs3/frecord.c | 3 +--
 fs/ntfs3/super.c   | 6 ++++++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 16ac847de48d..c0150f808e24 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -132,8 +132,7 @@ void ni_clear(struct ntfs_inode *ni)
 			ni->file.offs_folio = NULL;
 		}
 #endif
-		kfree(ni->file.ads.name);
-		ni->file.ads.name = NULL;
+		/* ads.name is freed in ntfs_free_inode(). */
 	}
 
 	if (ni->base && ni->base != ni) {
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 29aabdc8a801..2a2ea8c02b68 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -692,6 +692,12 @@ static void ntfs_free_inode(struct inode *inode)
 {
 	struct ntfs_inode *ni = ntfs_i(inode);
 
+	/*
+	 * Not in ni_clear(): ntfs_test_inode() compares ads.name for as
+	 * long as the inode is hashed, i.e. until after ->evict_inode().
+	 */
+	if (!(ni->ni_flags & NI_FLAG_DIR))
+		kfree(ni->file.ads.name);
 	mutex_destroy(&ni->ni_lock);
 	kmem_cache_free(ntfs_inode_cachep, ni);
 }
-- 
2.34.1

