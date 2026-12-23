Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991427;
	b=cs4KPXRYEDmU/xi59csj0ze6a7EtNi8AWzOAtfEFTH/tt7ERgEuwN3hHhoEhFBabLGfd
	 0+yHDmRAu6qXz8DqDfvxR8T7oge/kW3qmSdSa9X9XEnYiAtl4MRtr4LBf8ybEpdf/PDDH
	 OZugq5Q9FmMEKFuqYKZy1GOrBAKyeSmVWI19p3SUqFgceoz2autYBQb6Vo136rGU28zbd
	 0/Y8QmyOf1BrTPtO20bP8QxNsexGyznstONejerjbgtktfbFeh9pe13H5piB7KGGSqZYQ
	 AWkg/k1Zpfq/PNTlweHlhZqIP7rW4Te9sgi/M8BMTVtHKsHTqcZok8zJWxtxFElmsiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991427;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Date;
	bh=1N48aqasvoo3qF9Q2oW9ZYjIphiYxvq16MFqyXjUaBg=;
	b=0r6cjqp5cs+2nCLVosWjuFQ2T57Tq8ZhzwVexzuGjZYqqj7c9OZ1pxJyP/H2ThEQdpBZ
	 u6wU0v2e5T1g5KqRFMbP1qL8qKFiILwC7uuR2wS2Yd0dGcsYpcG2cSH5nyQwmUi632BYi
	 QWnNCirInDujBhFV7Qu1VcBffxVw/jpBIBvjcqaO9OkeW7l2yiaX8VFqTK2xLCjQRn9Xu
	 bMjUn+Bk0Ho6c69GbYQGaJv9I0IYus0NqvpVAMVIoUu9fpUtje2fgZAkGi3Xejnm7voAO
	 vQef9McHmZk2PEVMUgOWQ/DduB85OJkjFFHiweC+iAUHDQh4f6dI2oCCMqfKvHR+8bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=xGQZxE7O;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30A6D606A333
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 02:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A6D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=xGQZxE7O
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 65569C92F3; Wed, 23 Dec 2026 11:03:44 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797991424;
	bh=f3HT6QUs+AaeqFkOTwJnE66Cd4wFzjZ+QuJQEhdVEss=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=xGQZxE7OXR2cEdcLaQLeL8Re/0cXSvC7R4WmTN/PAh0EW6wyez/hPkjBPApeONkJF
	 FjLwoOoLdOK8iVR4aURvmDv2WKVywLfIZ9rh+x4M5VyoJ56ZA3iC8ftI09YVEaBcZy
	 mgAzszuLkGS0VULYlqWxQR1D/t1kXAktu2jBclUpb+RmFKlhtAAkBy6oIYNmuMVofW
	 zuCmfVOVLy7OWqauTlfLFruJoX3Gl6mwT3CuWopB5ed72uh2f6HxIpkdSjmqF1bmU0
	 lkmkw6i40W26xl9Cphzd5TVAX1NzEZW8ObwKUNrM6qHyPyUkDkgZXwRZ1PN+a5EHst
	 VA7keHtl7gcjQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Richard Varone <rich.varone271@gmail.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Message-ID: <20261223-ntfs3-03-re-varone@snowrabbit.org>
In-Reply-To: <20261222233159.761986-1-rich.varone271@gmail.com>
References: <20261125-ntfs3-03-v1@snowrabbit.org> <20261222233159.761986-1-rich.varone271@gmail.com>
Date: Wed, 23 Dec 2026 11:03:44 +0900 (JST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list

On Tue, 22 Dec 2026, Richard Varone wrote:
> on Windows 11 (26300.10251) a program that opens such a file hangs
> in the open.

Thank you for testing this so widely.  I did not know about the hang.

> Because of the hang, I think this should have a Cc: stable.

I agree, and I will add it in v2, with a line about the hang and your
Tested-by.  v2 also gets a new first patch, which rejects a run_off
that points inside the attribute header.  The code you tested stays
the same.

> Otherwise ntfs3 does not write the change to disk, which is a
> separate bug.

Thank you for pointing this out too.  Are you planning to send a fix
for it?  If not, I would like to look into it.

Showta
