Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114180;
	b=O/OD95zNQXFWRPMjyLTIUW+21Y14BSzyCRbYqOwdL8dBTYtvIuxOk7AiZuS7y2aj4X9C
	 rtTJ4VXmRu51CmQ7FWI43cfHjY1s9BNspHv+Dvv9Uj49h4C8l1I3YKA2WUil+GrzQKX9T
	 Xur7LY2tm5dBs6Ey+TErhuD4xCrnM9loYhUI/ZnewMxhHZjIJrKcpmt02r8aMdYyq8vpb
	 5JNjJux722YefzuNETSkvbTDdKmhhu9OxppGRthki7l23UXp2x9UmaCWqof+CKZNrEMW1
	 VsNJ60QtmGnONFox0KaCKFZjoZRs6i136mxpKsAaViytH0CKp7pXIue6UQA9lCJSJow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F4N4bUaWXZDZOo5uD6o+KoeRmhbo2ejNKVLeyfDGUbQ=;
	b=Umo37e34lMD2sSPtM5bU7jWYnPEAvkM0girB9b8uhI5ymDXY2lxPx35jBtALMmFKC2Rv
	 qoqvE+O30BAJybvSilITXalY20oh5qn8dHFU9ZlzpbSMStlZ2PWS3CETYYgsNmZzv7i30
	 3H2sNesBgSjxTLh+saZp/dw+p61rJ0VaGxO6elnO4vQSxSAWy+qCA0mMVPna97vF96o/3
	 C/CzflFKY7gHtTm8LLiIS3YJU4+yAIsOgoJjXZTypqXs628GzjIB9S6AfZQhHwe8cwPwM
	 KWRsAvSNioNrdHfW3ubI7dnX7CG+TE3pNtFnlYaltPnU8/z+lgze3NLwuFloRkKMYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FSbOwu/f";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CA9606A31A
	for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 22:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSbOwu/f
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b0803169eso34496385a.3
        for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 14:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114179; x=1797718979; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F4N4bUaWXZDZOo5uD6o+KoeRmhbo2ejNKVLeyfDGUbQ=;
        b=FSbOwu/fq6w/aa7g5VE9B2funnJyWsi7zYswedc23np80ySz6I3T3ftSXHILW20OVM
         fE0ap0mr0kfuWw/kMJiYN6Fmynejg5upsspPa3wpRqxfrTqDGXw9FUAxwzbpUfggj2HG
         X/0PyR6wS3209pkfaQytKukbwS52GeAEkHgesp+rNXlUpg3JFt62A6S8KHKXrKcf5VJa
         pihzdRlCi6qBV+BUTuo39EqEDUsmUS1P2nlK1K10fO4Wg9ugzQ5lKB9Dj4+H/7YsGROA
         mnjqLd7hQu441xtSI6xJTwEDkQphYcCqdyiAt6xNITkzicoULxhU+WwNnnxjS9AJOWJD
         dG4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114179; x=1797718979;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F4N4bUaWXZDZOo5uD6o+KoeRmhbo2ejNKVLeyfDGUbQ=;
        b=wgeaW/uNRcJLbVOYIO6JcvpS8mJq6GUzcp5TQ5dv0Gg02y7MbpkE8NdDaloZ7uAx9Z
         i7gremNMVxLrRvAH9/FB5CkI5qGBYJ5AW+3RPQ1bobKgGZtvueJ64GVrHs3PpSezroUU
         CquGlKe5dUo6dzCoRzigH9NZbER9oRYmIJE3NuTg8MCkPDc7LQm9TlTulMjqPAKpHdAH
         yey2QCNaOHcHLx9s3J38DKd15sWXUkRVlxOUX5kVM4nY5C0Oe36bWnT1jvscQtEThG+z
         WQe2OTiHK0psPpvNVQNWM33Z/ULhQQiy1TqO5B4fbi/oKJB2KTKv8FHlAeFPs1nNqXo6
         b7aw==
X-Forwarded-Encrypted: i=1; AL+hErGPcDqEQWQD4Xfeb0AB973l3mtxpiSPDcbSvDAWfkKrR7k0y4ZbHq3uBc0HIQWQPPvmbM7eVg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8StIGWreH36A+veau01ZlEXSOsMe/JwGjX3rJuw/raGnuDDyk5
	EB5F/HGlc4G9bMnVrQvh3967v0zC/IMz4gI7fsotdptLDHAAqGEl3dcm
X-Gm-Gg: AZFdTZfrgWxDi6VEdKnQTXPlG2G2DQDLPkxSmMoUjuCcdYmL2RiHNz0yRplLurcTvU6
	clUgOiaBNxvraxajOu/ppbrgn/fIN/w4FPbY/uyjBsHI/8WJXvmHlvnvZlnucBDKL5k+Kn/4l7E
	Dn3qyVlc85F/YWdF4D77r84o5yy23zVxMkwV78N5fAYUgCVXEGUZXjpQOzGpAZofEO8osiJiEqA
	UbrrSenb/ccdNP9x8GtCnROMAadmUKT9H81PRhaOc96vAIOMx1LrFgd+0bUUQX7Uwf2ZdXoDOmh
	DJAbLv2V99Bd4dH6danR4DcXpKNi0v+yzqKHiRWWLAYuTr5yZaxujHhelvhJo66sNKx84VleaYx
	BodMqDEHH+Q/6JEh8+SlXoGXVQMkZGA/o1sBejDkSi3ikCegwWyaxVaOwTwMyKZVI5I+8ty+siL
	LFh00nyYP7vLZCw496IHxSODj4Q5iR2+kHVJ3pUpnh8r5ljbyQcd4VSICedmU1aAy8icmdh2aK0
	To6MgGePtNnkW7phcFmGXX0IddS8zcw2OUGYYduBN0UeZGkpnwkVDvl6XiSGwqD2Q7HvwLKcRsF
	7YOv9DpYTF2UWnud4tADS7XSKW9bjrs6yzA=
X-Received: by 2002:ac8:5f83:0:b0:555:e775:5d84 with SMTP id d75a77b69052e-55eab5b3421mr37459561cf.44.1797114179207;
        Sat, 12 Dec 2026 14:22:59 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2a4e198esm605141cf.3.2026.12.12.14.22.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 14:22:58 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>,
 <ntfs3@lists.linux.dev>
Cc: <linux-kernel@vger.kernel.org>
Subject: [PATCH 0/2] fs/ntfs3: fix mmap i_valid and holes in page_mkwrite
Date: Sat, 12 Dec 2026 17:01:35 -0500
Message-ID: <20261212220135.fadc1909921cf95e@gmail.com>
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

This AI-assisted 2-patch series fixes mmap i_valid extension, sparse hole
allocation, and compressed-file write faults in fs/ntfs3/file.c.

Applies on top of Mostafa Amin's pending v2 ("fs/ntfs3: serialize size
changes with mapping->invalidate_lock",
<20261203-fix-krn-ntfs3-inline-read-v2-1-01ffbc2999b5@windriver.com>).

  1. Drop ntfs_filemap_close(), ntfs_zero_tail(), and the eager loop in
     ntfs_file_mmap_prepare(), moving sparse hole allocation and i_valid
     extension into ntfs_page_mkwrite() for MAP_SHARED mappings with
     VMA_MAYWRITE_BIT.  Pre-extend i_valid in ntfs_file_write_iter() only
     when writably mapped so unmapped O_DIRECT and buffered appends avoid
     extra zeroing.
  2. Reject shared write faults on compressed files with VM_FAULT_SIGBUS
     in ntfs_page_mkwrite() without clearing VMA_MAYWRITE_BIT.

Patch 1 subsumes Zhan Xusheng's MAP_PRIVATE mmap_prepare patch
(<20261119151259.3965463-1-zhanxusheng1024@gmail.com>) and leaves
fs/ntfs3/inode.c untouched for his sparse writeback series
(<20261120133604.427285-1-zhanxusheng1024@gmail.com>).

Patch 2 is an alternative to Abdifatah Suruur's "ntfs3: clear
VMA_MAYWRITE on read-only compressed-file mmap"
(<20261118132710.29751-1-suruurism@gmail.com>), which syzbot CI
flagged with a WARNING in mmap_validate().

Tested on arm64 QEMU (KASAN, PROVE_LOCKING, DEBUG_ATOMIC_SLEEP) with
512 B, 4 KiB and 64 KiB cluster volumes (64 KiB also with
-o delalloc,prealloc) on linux-ntfs3 6ad211033e3e plus Mostafa Amin's
v2; applies and builds W=1-clean on mainline 368c8aaaef5e.
A minimal reproducer is available privately to maintainers on request.

Peter Graham (2):
  fs/ntfs3: handle i_valid and hole allocation in page_mkwrite
  fs/ntfs3: reject shared write faults on compressed files in
    page_mkwrite

 fs/ntfs3/file.c | 233 ++++++++++++++++++++++++++++++++++--------------
 1 file changed, 167 insertions(+), 66 deletions(-)

-- 
2.53.0
