Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651381;
	b=ewryq93pIadRU4Z6SOnaMfJ1zXUCPzAG1H9pHiQds2hOJFAn6GCohePOOgtm8qX2gbyM
	 ev700UGn/iExV0g5SH2hf607epNs251BLGIx4oPHB/6gKtR6TwWzFxVVlTzYH6tTQWvQR
	 VYmLVPR8oX1+MrVBIwLFdvFre5LH9VKFH4nENf1QM40oJm13fJrs/BNuD0myyG2FR9Bdt
	 ptdD8y9EYXGwY9hu50dbQF+uJcpHnCptvIeQD1ssB1wDJN6mNx9t4eSvMq0HTxw0eJsVp
	 FMFUeGUYLBRHbS/k2Vcc/b13CgUo4/4Z+hQRVJif3Qa7Kj7um/Fm1Hf4wdELIO1V6aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w9EPJ4ZoAaY92R1hgCb+b+VavhWBtTr+EJBMCDIXh38=;
	b=juGR37+61cp4DQzOR2I9NVw5CygNdDqSZpqnapW4h32FiMomXnMGy5s/s/ki0OPhhKD4
	 kN6qRkwEgM7NAATLpnBWYaKtYzYlAgI1JSk2cuUrKpj0spF/5JQtos9PmNrF3JPUuWEUg
	 oHdrBFONtDU/w8pwr2V5Vowu8E0JLJRnGoTuZWa+bwOwSeN/yDfM170lJBfhm+i2si6av
	 +fGWH5fNQ3YO/u/DpC5fp7ElqNgcvAommdceMoE3r7yNyvakKDTfoY/vQt3AQKyLHCGwD
	 ccIfcykFdPWSvbQ18HbcSqqejAw3k/gOK5Y7d77njO55LgeAGgVuFPbIN5bCWC7jP3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcDlZs+S;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F7E606A683
	for <ntfs3@lists.linux.dev>; Wed, 30 Dec 2026 17:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F7E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcDlZs+S
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4341633f8f.3
        for <ntfs3@lists.linux.dev>; Wed, 30 Dec 2026 09:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651379; x=1799256179; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9EPJ4ZoAaY92R1hgCb+b+VavhWBtTr+EJBMCDIXh38=;
        b=hcDlZs+SfCpwm3DizCJ78sty6SjC+3NvCB0+deD+d6hS2kkQLzkEyYIOU3d0V3LbLJ
         yBNPKvS9yHoKfsuNDx3/Z7HQgSqwmll6I3dwtlQF6XmByqMvkznEKy9g+kNC5G5cgSeC
         A20umXZ4b0+SWlJnObuOHp2RMC9TCAJQS8qqb37bktOB7N1oK7EG5TAalwa0X21zCZlL
         2FqEwSk89tR2Kqaz3RK0qWq/IRMN255wwgd7jUPDVu6uXUCIAbFkBOSMyyb22v2pj1xn
         +5+Yb1WJydY/TKnKqaUTJQzCGiQsGlURitbvayInJAMinu8vd3MYmu0lP9PEtmeQzOSy
         GSSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651379; x=1799256179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9EPJ4ZoAaY92R1hgCb+b+VavhWBtTr+EJBMCDIXh38=;
        b=SD99ZQ8iuKEUQgpOoRIMg5+lz1++0Zxo0gptumK8ffCjQ4pA6wWK3V6bwCT+YETzqL
         xMrKUPI8ouEib7mMk27AY2aL28mO8JJiZvQr41IWbnxvES0jQEL+XuBGQOos06UUyFkh
         AyCvqFT/R/i+T8cZjZ1WvcE+nO6lnuBfY8eZt2Usjv4/ajjmL2ZAWK/2bGM8PJeG0Mkf
         28VPXlhOoqJ+qW6k71nFfu27hKBQAdQ12wrziL/uPxVA3W/lCH4PdMjQnInpQTNvhcfU
         ta2UCRJcq0sSJRdyEKOp+EHD22G/INWbi+0U3rRx0LNbckgPbEzgpuzj1Ms4/R4Qm/8W
         pZ8Q==
X-Gm-Message-State: AB4q+uHOVpzolf/oCjX/Y6ZysV9hHohtHpPDJXGWvBRyPr29XMQT/6WU
	vcNMbUf1Sqj8Kj8pC1J/OgmrsAjTNg//OmGZpEgg4tZfQDtwYWNI0hk=
X-Gm-Gg: AZFdTZfh52BLd2DKw/RmoCqPXLhaZGuExLoNm/SCJpt3ZKHePN6WNMnqKsZCt5Stpi6
	zt949/Ca4IeZm/3uN6CvHzcOzRDelS8CvgaOiGnaIA29otQjImPje9eRryfIpagXn5oLbL79Pq3
	J2XdeiCAfZzR5/grLYjncXnMj2N0I9fk20ik5M9JDBbQNKrVTF9wGz56/N8SnXh50lsrKhTIseG
	Krr3lSVcWQBc4H7ABx08sFCutrt4dh7jAU1ZBbk5NDwxTvB6ONHP856Y6uWz6g38jIPn9fvlI0L
	athXwnFHXv8IwtPRkLX6X4lvw3vB6RKRJojhb3oHQOGUiB+ZUqPBI6431hZBTLbNnSRQUgid1VC
	9HNe+jNheYI+q3qiQyo13ETvkveNue8Nqck1X7u842rzPAFW/3bfzs1udxJLAyAAXra/pOVQRZh
	Xri/Pph7c8UZ5bJaDshD4Nxa2Bj2IKuc8ovtlairhvWZvxhiYtM5wGMo51h4pJTgJl94BlQ8w16
	wtGF6R8Ps3cq0wPgWR9/U+SGDhTxp+Fv6TuzvCUzV5DQE4iGcEF5JtGILu7SrI3uVTA6/sbFEaV
	J3eHoXJ8wyRcF2Ce4RSmGAUKdnDBIJM/iXjpoPMR6dLqmTzmpsLsTecfcNH1EABqweWAJPlA/VQ
	+LDsvnio1bbmTw56nQeX6R11Ml1OmTbAERXM8cBLnsNJfDJ0sxIe4XZkCKFS3zDPdA7kKhysdSq
	BwyBzxafudVaTETDcKWBTzZgAV5pJZMm9bIOVPLLebBCSnOEvSnoEdzfXH5RmDBf1zjOpd
X-Received: by 2002:adf:fe41:0:b0:4ef:f31c:9a0a with SMTP id ffacd0b85a97d-4f00e1d5176mr32643734f8f.44.1798651379110;
        Wed, 30 Dec 2026 09:22:59 -0800 (PST)
Received: from sissix.tail48ca4.ts.net (brnt-07-b2-v4wan-169550-cust213.vm7.cable.virginm.net. [82.14.128.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm73661471f8f.17.2026.12.30.09.22.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:22:58 -0800 (PST)
From: Lucas Zampieri <lcasmz54@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	zhanxusheng1024@gmail.com,
	eugenesusla@gmail.com,
	petegeeg@gmail.com
Subject: [PATCH] fs/ntfs3: allow private writable mappings of compressed files
Date: Wed, 30 Dec 2026 17:22:58 +0000
Message-ID: <20261230172258.1566388-1-lcasmz54@gmail.com>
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

ntfs_file_mmap_prepare() rejects every writable mapping of a compressed
file with -EOPNOTSUPP, including MAP_PRIVATE ones. Writes to a private
mapping go to anonymous copies and never reach the page cache, so there is
nothing for the filesystem to support.

This breaks running Windows programs from a compressed NTFS volume. Wine
maps executables this way, and a game started through Proton fails with:

  "Universe Sandbox x64.exe" mmap(write) compressed not supported

The restriction is also inconsistent: mapping the same file MAP_PRIVATE
with PROT_READ and then adding PROT_WRITE with mprotect() already works.

Only reject shared writable mappings.

The change, this changelog and the test program were written by an LLM,
which also ran the VM tests.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Signed-off-by: Lucas Zampieri <lcasmz54@gmail.com>
---
Depends on Zhan Xusheng's "fs/ntfs3: don't prepare private mappings for
writing", which adds shared_rw but leaves this check on rw:
https://lore.kernel.org/all/20261119151259.3965463-1-zhanxusheng1024@gmail.com/

Tested in a VM on 1d02cfd37283 plus Zhan's patch and Eugene Susla's "fix
ABBA page-lock deadlock in ni_read_folio_cmpr()", without and with this
patch, on a WOF (LZX) file, an LZNT file and an uncompressed file:
 - private writable mappings of both compressed files fail without the
   patch and work with it, including from 4 processes at once
 - the data read through the mapping is correct and the files are unchanged
   afterwards, also after a remount
 - a shared writable mapping of the LZNT file is still refused (not tested
   on the WOF file)

An equivalent change on a 7.4.0 distro kernel lets the game above start and run
from the compressed volume.

 fs/ntfs3/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -415,7 +415,7 @@ static int ntfs_file_mmap_prepare(struct
 	}
 
 	if (is_compressed(ni)) {
-		if (rw) {
+		if (shared_rw) {
 			ntfs_inode_warn(inode,
 					"mmap(write) compressed not supported");
 			return -EOPNOTSUPP;

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
prerequisite-patch-id: 048dedb2e832f12efd4b2b176731162dde80816a
-- 
2.56.0

