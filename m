Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.189.189.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433607;
	b=VT45lvrMi9WBAFre8EX2pQoT7F+2w9JAK1veC3nc8pqxEz+v3KBNs9NV6I9X7ZYWRALz
	 uwy3OXoBp4rl46yVXp4tzmdEL7MhvdXGcdBSP8r68EfHiB/HsuBKEsHqmYacdh5dsEkih
	 cRx7lmk27Ku8s3MWh9wt3eezK68saTuoaxyyWrNa69qifmjD2uy68l4qeT1IaOKMRIiGL
	 qEaY+5yzcjpWGWyj/TCy4fynOu0kGmzOibjqKKNSvDc1ACTvOZiKRd9xYFackPAAEqI0+
	 W1AGnFN4LE5Rkal9l87FD71v07Xo41kF06gn1fblXCqWx27kTyUzVEk400rqokWXujA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433607;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=h8pS5cVyHF7h1jomnDMmrst2n1pjAzCWobHEgg5anS4=;
	b=an5xAoanOrw2Nq+04q59UkN4Q2iOi/dBr2RNa3xqJEqgQq14ALRZHkV26DTmQ8LXJyYb
	 aKr9ErEwdxPZ61zWh5SHgDMNTKkiedFE8pTuve8tB5Me63IsOmkEynAdzGtJkbswvfpAZ
	 KTNcepgTbz0lc3Moo+prUnw1LNBojKA7a732qjgYr+xsMXhyLVR8C3lwsKkHzv/ZRf2so
	 OVnf7YHPAUyKKtzMgmVF2LpI3MuogGZm5v6B1sWM9smlzdfDQgFyruuwfsmj0k9IAk7ST
	 WchQLrLDRX+BwVPAM9jF/Dw9C6zWUZvj/Se06zj2OrmGuIpKJVLk1/AgTbZ24/jFgsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ten.jp;
	spf=pass smtp.mailfrom=ten.jp;
	dkim=pass header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b="MZNJM/wp";
	arc=none smtp.remote-ip=103.189.189.57
Received: from b.same.jp (b.same.jp [103.189.189.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1874E606A31F
	for <ntfs3@lists.linux.dev>; Mon, 28 Dec 2026 04:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1874E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ten.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ten.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=MZNJM/wp
Received: from b.same.jp (localhost [127.0.0.1])
	by b.same.jp (HAKO) with ESMTP id 8624D164CED;
	Mon, 28 Dec 2026 13:53:17 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ten.jp; h=cc:cc
	:content-transfer-encoding:date:from:from:message-id
	:mime-version:reply-to:subject:subject:to:to; s=hina; bh=h8pS5cV
	yHF7h1jomnDMmrst2n1pjAzCWobHEgg5anS4=; b=MZNJM/wpK3V6cqRj5inhDJ1
	dojhl+bO0vumeqyGg6y9bvDLyCAcIVfn2MdcRoJxT3A1hFxWI9Y+4NV34tJCoM8q
	lVRS865r7B3ETqCI9cRz8teFXLa/7/O+me+jpA9cfg1zvPBiYcCXfk5cmjBnl+4N
	bmptbtp1/PgDAOSJx63VKfSIVd5te8SE82oVToV2O0aTGQrAeHeegVR1j4Gdjtd8
	2nPCllsPIMB/J0p2lG/xfN9uXZTyZUZILj1wy+XVty9k0PieHzODRKLUHfE5KZqc
	xm2fdIUAH8Aj2g5sdzaaPGCvNGrAvrSnEzGW+qfnK/1X9B2N79cMYfp8nfElGaA=
	=
From: Haru Yang <haru@ten.jp>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Marcin Sznurkowski <kerszx@gmail.com>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] fs/ntfs3: fix files that turn to zeros, and old data shown
Date: Mon, 28 Dec 2026 13:53:01 +0900
Message-ID: <20261228045304.36608-1-haru@ten.jp>
X-Mailer: git-send-email 2.50.1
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

Hi Konstantin,

patch 1 fixes files that read as zeros after a remount although write()
and even fsync() succeeded. All it takes is a sync at the wrong moment, so
please look at this one first.

Patch 2 fixes a way to read deleted files: map an empty file, make it
longer and unmap it. Peter Graham posted a patch for this on 12 December
and withdrew it, because it could lose data:
https://lore.kernel.org/ntfs3/20261212220135.fadc1909921cf95e@gmail.com/
Mine takes another way, without a page_mkwrite handler.

Patch 2 needs Marcin's patch from 26 December:
https://lore.kernel.org/ntfs3/20261226164446.204654-1-kerszx@gmail.com/
Without it, what a program stores in a part that it gained with mremap()
is lost. Patch 1 needs nothing.

In ntfs_setattr() patch 2 makes the same change as Kamil Chojnowski's 3/6
from 30 October, so whichever comes second needs a small adjustment there.

I tested both on 7.3.11 without other changes, in QEMU on x86-64 with
4 KiB clusters. The numbers are in the patches. Old data after a power cut
while files are being written shows up as rarely as before (2 of 1945
files, 1 of 2004 without the patches), so that is a separate problem. On
mainline (a79543c10b20) I have only compiled them. Your tree of 24
December needs small adjustments in fallocate and setattr.

The patches and the tests were written with Claude.

