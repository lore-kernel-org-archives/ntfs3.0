Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585441;
	b=pNzpn46gReHZYZBTP/vzOFENpLzye40gDZqpAKGalvmRgyjwLcXnLuaNIpeB8XvlyzoQ
	 cYML8pOaKvYoT1Y5fBrwsztxnN/kel4Uc4idSFVguKbijpcnQjciOA0EMFLaGRm7yKsbE
	 gYGxD8K/Hum2NUlnbuqRdbe2WPSorlCAWHuFRnCl5IBSJTL+VAeM2BPf1cVtx8MLI3N0A
	 RInFPrtPkthXgkLM5+f/Fpy5MbVMtU611ABflnupx9lhlfw5mBn/5vvYA09ZDFasTSvQ2
	 nYRyKHgQqTrfbwl4aVTCsg9sq7dmmlv+isNwddlsd59XKDhCdU37UyptQFyWkoXWx2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585441;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=FKIGfxOep1mIdwji95Br31KXZ51wxb5Mw9byBlMJsUQ=;
	b=cxieRUvhdUGDQvL1/Perv35/3QsgYTEy7gRwdF893xgeotthAREz2MOU7BPeIOseinH3
	 Ilw49fuVZB23QTWKwsaerA+1zLLlAzYWmIVqW2G+bGwtnSu/FBHNdQ1ODoqKwFogB3WUv
	 xvuf7TTvtFJFmg97W7Pj33vBRbV3QaxkeUW2bQEdhRodT/NzMA+hsXj14RAxB/VQg/skZ
	 qki0NaJL/lZiypUh2e/gO/hG/gxKBPGw4zdXaBYZVXZ5+0sF6NDhPDR/HVkkMK97OO23D
	 EBP1+TznsnlQRjJ7vXhsGMcK/V+82NEva+KafpckhJOT83ejvcNZPgJGl3GCEDQ5OSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=xGB7zu1o;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9E8B606A335
	for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 23:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E8B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=xGB7zu1o
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id CBC7CC9336; Wed, 30 Dec 2026 08:03:59 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798585439;
	bh=zvs6XwgIT2IUCctj6GlSv05Xb0hU4dSA2XLapHnhlok=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=xGB7zu1ohRsbpNNjQ0qggGdVxaYPEYf1uKdegJe1e4YUdlPwVDLibSTUmDBOUYNDO
	 SK4gtXI3/a4zUwvH5jMVrqQGjHh+2UtCJHQo5ZmHXPamPax1yVszDC3AGmE1SZWkSc
	 UUKgI4bmmvDeWyJnIZMTS3ASN5FqDjkVKtqvBflW7UGIZI3XWuOckLUV4lpLZ87xLg
	 oyjhxLvf6QwAuJcvjJFZHOpecuz5VeeqUenUqCjRIWDBqyGEeE0o7a37UN1w1GpuaF
	 mSV5mbachuZo8YAVLKh7ge/SvxKlVtkPZtg7bR9AhRIVUfHMu6XNKgipzYF5hdg5tc
	 26K8zrC6Bv2RA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Shawn Shao <shawnq1@163.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev, stable@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] fs/ntfs3: preserve hole marker when trimming a run
Message-ID: <20261229-ntfs3-re-hole-marker-1@snowrabbit.org>
In-Reply-To: <179566442733.1993761.672618205872204854@163.com>
References: <179566442733.1993761.672618205872204854@163.com>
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
Date: Wed, 30 Dec 2026 08:03:59 +0900 (JST)

Hello,

I ran into this without a crafted volume, and tested your patch on the
ntfs3 master, 1d02cfd37283, with KASAN and lockdep.

The file is a sparse one that ntfs-3g made on a volume whose free space is
single clusters.  ntfs3 then wrote 900 clusters to it, which gave it eight
segments.  For each segment after the first I took a copy of the volume,
punched a hole that begins 20 clusters before the start of the segment and
is 40 clusters long, or ends with the file, and wrote every other cluster
of the hole.

Without the patch, with the hole over the start of the second segment the
writes stopped after 13, and cluster 3 of the volume had data of the file
in it.  With the hole over the start of the fourth, cluster 11, which
belongs to $MFT, was overwritten, and the next mount failed with "mft
corrupted".

With the patch, all 20 writes went through in both cases, the file was
right after them and after a new mount, the bitmap agreed with the runs,
and the boot sector and $MFT were untouched.

One hole more went wrong without the patch: the file was wrong after a new
mount and one cluster had two owners.  With the patch the file was right
there too, and one cluster stayed marked in the bitmap without an owner.
That is another problem, in attr_data_get_block_locked(), and I have sent
a patch for it: "fs/ntfs3: update the segment in which the frame begins".
With both patches all seven holes were fine.  The other four were fine
without either.

Tested-by: Showta Ishizaki <zakinko@snowrabbit.org>

Thanks,
Showta
