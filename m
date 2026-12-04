Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796367748;
	b=aUCo8nQ+GP9xaiGHLHxDwMkLonaocitctiuO6P+lTufSACYDRn4lUj3J9pS1QX86JSVm
	 YyWK/nxuET3NialzPWh+K3r7MLkvt90BenTYpArchR30aRgn54R753/7zP5K0Cvy1uOL7
	 B0S00Ph9ptuA1I3hQprkX5Kr/FRVZMfDiwrFE+1jkIwx2zFt452+x7uiwYDe1O/ZMGzgy
	 1zRi8JhrDL8shPSEpsKc+RvINYyLkUddNqGwrgY9k0eX4xrZtGv0r4a89IpQl8DYQ0XWY
	 VNBbNM5nMH/F6QuFwm3PxgXPy+zU+BuUxGcmEg66aWNsbeqUUtMrcvIFUEho1a1WmiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=osCpiWB37BRo4i1mmPGqhahmWZS395Li00PDQMtiwzE=;
	b=wybb2SVxD3WKJPCEtMJO5ihKOakmNTlBhCR/aSiUOdlnMUc6WO43g4Mbr6ms/m/GL9Tv
	 k7K2STTYvLTEAqmrcQb0SF8QISnuGWDWYWPmKsjiXX+xqAxf0qrtplkDaVphfkUfa/tBM
	 2HKLj/rNXR0NSvckrrw3MV/L2auBc4fpWzuhedT2uNW2MsjoxExxGu/efZespPJTVxj+4
	 YBA5FB073Rkwb2G/e97/9bhI0UJbYUTg0Tn8KbnJKrwBjbIOYdUDOF1rMo/aY72Xb0NcA
	 hjzDq0L3YNYq41nB9GyXOGxX9qDaUz/cxYC2w1g26wtELJb80r4YhmgE8rwTazn7lVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgCp5Dm3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5EA606A322
	for <ntfs3@lists.linux.dev>; Fri,  4 Dec 2026 07:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgCp5Dm3
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-862990b7bbbso238734a34.0
        for <ntfs3@lists.linux.dev>; Thu, 03 Dec 2026 23:02:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796367747; cv=none;
        d=google.com; s=arc-20260327;
        b=S+FuCzFqWjt1gXosHcVvW0Q7l9A33sxsZ6phe+457WURaDtGbT1uOVKqPLpVMECGyj
         NdpGvb9Fw3n1qBejSIRDFBn9o8yyPqQjRZAFvB3ZSQ9bt4iNVQtCGVaiVefW49QTcmw/
         B7L9+fI/F4eOtakVlP5Fy6tJRUkQpWI1arCehHhPdnmhMvinT8P6YhUFzOiKnuhMtxg9
         0nHszZfCjnFmTUU5uKxH0PMxQz7pSuciQ9447wOu9nSIJ7+qyJ2MzrC3As+5axRSeb27
         +zksqg3+UJd+3rB/BF5iPF3k4BZgl+bX8CEkvJ9GSFzG4GpuVd0gcddpLXIe1rNHBVrO
         WrhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=osCpiWB37BRo4i1mmPGqhahmWZS395Li00PDQMtiwzE=;
        fh=53fYZOGC2pvmz7NM1UQKlQiqYjWePBI9jt2yeVJjIEA=;
        b=nSZlNQvogssqoNp9CtKMmKuHMMBwxhltwVYiyF58LVhLzaCH3wM5ImmAtPCT79DykA
         G2TDBTJYl2GtGFzSW9h+P8KbJeMFwzG/X6kuB7/fcb1Y4LEbYApocdhxq3mq4JZV5YRj
         8l+QpVnPA7at0ZaEDy0qmYGZIpA14wUiBCtjzE29NLQ8FI16AccEmppDjJsTI8uhcMju
         sM5YlR1gR5ZeU2T+S/6ha8LbBLoEBJVJcjn99bX7hpSi4hXcB90Amv0ZmnTnYD949TTI
         hVxPX3C3nN45P16ZQs+BjI1cE8Sp1b1LxWf7o5aihNC1qSiGlSOq19X+xzDr2NXUKvD0
         uMRw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796367747; x=1796972547; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=osCpiWB37BRo4i1mmPGqhahmWZS395Li00PDQMtiwzE=;
        b=GgCp5Dm3KuzFPbE55mMe1DwwnLGWHFHhV/JqNmwcpUf49e1gWU/kKev92KrSGLQ2i8
         qdZ9Z4wXGQi8ilTNHIdPm8qFRVk75j6c9eywCevM5A7uLMhBHEC5zbMDTXw/h0g+9lAH
         OGFxesDiI49ZdCMFwrBNkwhA+spEXAuKj23XJZSpXOkAYwLfQVti9TEXfa3XTX8FdlbO
         K1XyCYnt6KJhHz9d8DloeRjmnD0H8iKAHfwxdOf21TEkctrhAU9g087XX4i436MKl66c
         laox3e0VU1So9w54CuJw3WgmqogpOr8NfZQkIrYVj9z7SVcGwIGz7N9rLa1JLFtSB2iW
         sbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367747; x=1796972547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=osCpiWB37BRo4i1mmPGqhahmWZS395Li00PDQMtiwzE=;
        b=jpS6czhks9PNtQX2gIgVIYfjzHkmJXDHrJF91YczsXxRntftxWRahn+yOWOuAuz5Gh
         /2BvJpLllt1sY2iJi4XHpIDFis+mv4K1SOX+fgZUE6bfKCWEKe4hNSSA3kdFbh5U/GXk
         2q8jZ4ewt0/sclT9vQg+rrIyxmrVF+IC5+gs3JZSKzt8AjvQ5wmI8MQOPkV/4O42SYKX
         0deopNAf4WZq4ORsOtJFY0LVzOpBCWfuSz4ng01ZvvP+CAEEPyzwJm7XTjiKnBQ+2Lel
         wFx59rB9DpSrtWIwOR7isPuQYYGgw0npify6y3TlUPxz0oR+c6WGF9daCfNQlcKA+NGQ
         3Zyw==
X-Gm-Message-State: APuU4Z9mGTOnSYXi7/NNxzzAawELukhHxe+8scmDYcjXYnuzXH6EtGKx
	HUcVtEOPpzFulPBxbRYPr4EcaOhTnIuWh4HSYTOFS4SsFWA0pay+UdhruvIcamHdsixwM4cOxug
	AopxbxO5bMpLMfE2at0sZDE8WenBNqQE=
X-Gm-Gg: AZFdTZd7ABk7AhgHG6JhvKxfHCmveXv578+JKHJDK+gLLkA50K/Jyv4RiwiPf8NXxuT
	RPhwGuKe7i+Wz1Yc/GxnpZOLpR25SUevhVkck4nwhAZoQdDDY+f4NI+zLxA7xnK9Irg7yySpp++
	oUPfnCxxnGUu/h34ygQlg5sRihMD7CSCQoYK4kKvWabNWgcAPcN4zk2v9k1/qh8wfutgAfpPAPf
	2VghRH+ooBDhPAroO6/jWBssu0R3VpxAidnOFh3ba7cxUcIDeTXbD34CjefUEOKZywbUvce5r2G
	mBHMI8PH++UUuPQo9szo+msT3NCip2sHBTLIvO9tsr1BlHTiNj7HfDUH5dz1PdgWEs8XWy63XL0
	69hMLC3ke43OkrLP89nmPj3/bKw+srzBrYSX4YE7Gra731DzNas/KpYbhHRbnTezIyQerlXdzVG
	uYqvHiQCLTiL85nHEv08uPaRyNd4VEri3FBVwAEGIHo74AWv//ZD8e
X-Received: by 2002:a05:6820:616:b0:71a:ee31:7b87 with SMTP id
 006d021491bc7-71bf2086d6dmr910054eaf.32.1796367747240; Thu, 03 Dec 2026
 23:02:27 -0800 (PST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261115103845.56074-1-dennylin0707@gmail.com>
In-Reply-To: <20261115103845.56074-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 23:02:16 -0800
X-Gm-Features: Aa3M54rGUcyKF_jDN5C8paRVObz9PRK7-DLRPKGHWDebrSzFtoKn66zJRys_MZM
Message-ID: <CAGEkeHcXi5aHbn-YD45mRbej3uzfu9x_QOHidQDz83kV9P00Bg@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: disable the 'ads' mount option by default
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Cl=C3=A9ment_Smagghe?= <cle.smagghe@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 2:38 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Since commit be310476e886 ("fs/ntfs3: Add basic support for alternative
> data streams") the 'ads' mount option is enabled by default, and
> ntfs_nls_to_utf16() treats a ':' inside a name as the start of a stream
> name. Existing files and directories whose names contain ':' are still
> listed by readdir but can no longer be looked up, and such names can no
> longer be created.
>
> Make 'ads' opt-in, so that volumes mounted without it behave as before.

Gentle ping. Cl=C3=A9ment confirmed the fix in the regression thread:
https://lore.kernel.org/all/CAJ6F8CF5FF6-+Z6tOA7Gz=3Dm_Cvxz-n7G=3DbqVY5H+fB=
CV3kbo_Q@mail.gmail.com/

Tested-by: Cl=C3=A9ment Smagghe <cle.smagghe@gmail.com>

Could this be picked up?

Thanks,
Hungyu
