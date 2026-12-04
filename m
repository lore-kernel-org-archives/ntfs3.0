Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411516;
	b=wGQPEMVtcpinV2Sn5OKGbA6SPBEuVCbzd769QqOt9KPOvzuUSNtSWBTan0EESCGO62bR
	 qE4GEyCVEKNP+V7bchF42226Amo9DyV5cCSrNz6HWppdiFr/3XfktevbwSzwc+Wj5UUdb
	 gJRKRU17gBI/p+kufPcRosNGRcsIOa4OjDojae8BMPCp3mq1/YIFVNJnUwQV+BYjNM+1O
	 ABto6GCX9/l5JcqY40Ye2nItuZ6Mf0EJohnXrAmV/BNTGI1jpNjrPN3jYZAqc2DrFpfXY
	 xpRlnGl/U48RqdctaZp8/RvoyEt8S2VRJ0PHKW2ls+aCf0F9P1M6ZlCm0aNW+g0Hd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411516;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PXuKZQcqe6OL43LwYrQZVCvv59s6c59+EVpYZd2ribA=;
	b=BgqcLShLox8ZHW55mHDeq0mzYFTcDJodcrpUXhZsaI7+nyvQsUdwBhX5IN7cgINMP/Bz
	 ErHibYrlk9xddAF6XzZ/7vgiMb89Om8cQIxtZwa7fV68ealG4agXbcSKSHH7Ov09Glb96
	 xkcxtDklqqSl7NIjnTk2y1Zz+/931UcB71JSyQVYYst5RqMXoq3Kp42UmWBjNuxm422DW
	 ncxPGsPV0Mn8sV5qdSDaPyj1UnoDQgPhXFjZyO1zDAIbtdRr7mVdX3v5qeq0zAQs7aQHX
	 h7s5kjMCTlksRPRxO/nIqV1d+XSvlHbX50mLdCttBr1o/1RugwnpjqaYP5mjpWEHMUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=iib5klh6eracvaofd3czck4o4q.protonmail2 header.b=iwc3A2eI;
	arc=none smtp.remote-ip=79.135.106.103
Received: from mail-106103.protonmail.ch (mail-106103.protonmail.ch [79.135.106.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D04E606A336
	for <ntfs3@lists.linux.dev>; Fri,  4 Dec 2026 19:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D04E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=iib5klh6eracvaofd3czck4o4q.protonmail2 header.b=iwc3A2eI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=iib5klh6eracvaofd3czck4o4q.protonmail2; t=1796411513;
	x=1796670713; bh=PXuKZQcqe6OL43LwYrQZVCvv59s6c59+EVpYZd2ribA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=iwc3A2eI39AaOlkU31uYGCobmVePzKjyNOUvAsoGrfwF7ex049DXv8OwWnwoZZrb6
	 yhH1jN1krhqBxaqvaYVnF0TPLBNtMGprZWP1l50pBvTPnGA4PPQbJ7DlqsA//VmfqJ
	 6FBQ+i4oQkzPGPPwDWy+gEIVo6Sz1Pfa4kj0mV1bAnQOyOooYwh3OiAIluFxseoj8J
	 khKtbVLx4oVEwTGZ9GqkU16lqyR0shdqPBnWDx3b+dKge6gkqmuQ6MKSsJlEJ+rbjt
	 qHkfDIcDm/tIXZotnpImG9JbFvqLzq1r/R2aYSy6rvmLXMx14Pa5KpExzOORNVVKDa
	 +5rOsjE1MWDrw==
Date: Fri, 04 Dec 2026 19:11:48 +0000
To: Hungyu Lin <dennylin0707@gmail.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: almaz.alexandrovich@paragon-software.com, ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, =?utf-8?Q?Cl=C3=A9ment_Smagghe?= <cle.smagghe@gmail.com>
Subject: Re: [PATCH] fs/ntfs3: disable the 'ads' mount option by default
Message-ID: <179641150476.219543.4596807937867937768.b4-reply@b4>
In-Reply-To: <CAGEkeHcXi5aHbn-YD45mRbej3uzfu9x_QOHidQDz83kV9P00Bg@mail.gmail.com>
References: <20261115103845.56074-1-dennylin0707@gmail.com> <CAGEkeHcXi5aHbn-YD45mRbej3uzfu9x_QOHidQDz83kV9P00Bg@mail.gmail.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 4aa282cb9ece8cf791c01aa219ed676408af5872
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The same problem hit a pacman package cache on an ntfs3 volume here,
on 7.3.6.  The cache held 172 package files with an epoch in the name,
such as name-1:1.6.11-2-x86_64.pkg.tar.zst, written by earlier kernels.
With ads on by default, readdir lists all 172 of them, but stat, open
and unlink of each one fail with ENOENT.  ntfs_nls_to_utf16() splits
the name at the ':', so the lookup asks for a file "name-1" with a
stream named after the rest, and there is no such file.

As a result, rm -rf fails with "Directory not empty", "pacman -Scc"
cannot finish, and pacman cannot store new packages with an epoch in
that directory.  Remounting with ads=3D0 made all 172 files reachable
again.

So the default breaks any volume that already holds names with ':',
and making ads opt-in, as this patch does, fixes that.

