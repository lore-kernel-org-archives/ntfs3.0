Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593522;
	b=aHrQ1vW3iHiI6aAUd+qDP+Mam49V7iPsKr52d9aOemzbBBD0Gll2Z48VKuCrfSCDN7fa
	 6bnHh2ocO1eZ/3jqMo8dHi+GQ/PQW7+DYranyALAbIVEEB2jyoNxIDv1wasQ7UnVP1rYc
	 E4yLThk/fhZcvKuz/6LVMZ4ta7FmTz9aU2iHsHEca11MZpfl5499P3s2mpfpPETqJ4Ha7
	 w2Y8g/5JpEn0qqyiOiUyzCHvUwhAeLYeM9IF9qFIX2DL8V3yE44IMP7JSLVr/eW7RWYxh
	 kKlUpvmW/B93vczERgDvyFS91ylK3LQbNKf84MsFmTEigtdjWdKgz5MrH5CvRFnZ5JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=HFv6Ebj8fzg2brhKQL2Iy+avbrO8uOmuDPD1/zHxl5o=;
	b=Dd6Km5clP26g5rD8K4/JyCGWa2+CyN16zU6WwxzJsakHgXNQ5IZciPG7z8kf/NvbQSlr
	 IaJ/48GGNon2i6xO4TTMhBe4O8SwSxMVxc8HNBXpfEdapgffSLAk0cyVh0IUooKZrQeIV
	 8jOSNBLbLminBskhljuxWq6pQCWW3AfPKIIIzJd7L8X3BUmiWxif19RO0hcZapjJPHNqg
	 TCl3cUcwc1h5MGs73I2p0aZKMoM5JIvdRbEAElv9VeuqBYW01QiiB/hR3vZtJnU9C9UR4
	 t/wvrIdpZTAY1hxNSqibGxjBQXqrbTE3ctkxBJHqZ6gZojAMoPd2plZ6fA5RQRWfjRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeOZBISB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1420E606A68E
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 11:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1420E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeOZBISB
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-58047a75c63so606317b6e.0
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 03:32:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593521; cv=none;
        d=google.com; s=arc-20260327;
        b=mpdMc5qJgzOL9bp3oUKOgh4wZYjtIOW5FyKxxSJ6ihsGWW69eEzJJi/uKsm0Gn1xZc
         z34ip95BSnQJ2BxQ9g+NuHIutp3krgcj1cU89h+R+pUeMluEMvSxMLfSBxSzl4tJYl9z
         FOYd2akLA46BSjDRgIK8Zc0xnjAmWYT8rOHls/J+OUo3JMoP+uHSo6Ok8h17TZFls/a6
         6npW2eIHZ0ZP0SstsYOosw8DejDtgQXzbSStU6iSwNav2IxGoYAjZ35elevoMbzDPiZF
         NR7u5T8N5zNYVUMbSrlXmMZoNI1Hwcs+T5tCbkpmBNI0/LpKh9K4TIapb7RWsVdL87Yl
         5BUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HFv6Ebj8fzg2brhKQL2Iy+avbrO8uOmuDPD1/zHxl5o=;
        fh=53fYZOGC2pvmz7NM1UQKlQiqYjWePBI9jt2yeVJjIEA=;
        b=eTvc5BVRkfCSvni0UNa2RoJdKfqcZZqcKc8Lm5wWZAFIPRU3Rxhy5YGZ/D7bIHJ3fv
         Np3rGdtMGQb5uihZsgrirKt9Gj3sE/26rwZFhUZ2gPbDhV2oLfSX2ZRbuk83ihfTBexH
         7XSkRRhfzICJsrKfTOFyFggiwk1P97wx6BjBjpkqcV/x8w3kquknYcP83nb5Kw/Nqgkq
         oBeygNofpZ6cc9Dq4+vXRl9GkfSh16SJq30swFMLGYcBcslnJ6qZDUoiduhJI/LtS+Tc
         22d8Zq+CZ7NadTYcjuczt0aSblBIRPvKWeYRb8KGYm+XxMgAr8zrSRW4Z3BBTRNIpM0w
         0EBA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593521; x=1798198321; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFv6Ebj8fzg2brhKQL2Iy+avbrO8uOmuDPD1/zHxl5o=;
        b=qeOZBISBSA8frlOyAp0s0uDpM/smoHR9RvKFOxpUBmsSdgZsBGELzJHpCQ+hLHLBOJ
         KGLx0XDtOeBJ1OkrZ5M7Gz8B+qseYtjugBfp5UTgeNHYqPxE6teMQTsueHVGinAcQ6mm
         NhA5sGt9vMyMUkBtMkSexZgNo82TF5uVwtpDFqDnZoo6tG+jGapONqzjGCWvP40W1ny8
         0UfO1Gx6Mqi+tCzChYcCg47OdSjlLN3ZLfopNk3kzx8/j9myPMwdac9WsMNqFIGhK8pT
         WMXNoiLtRCW0tfky7OswobycdvmfpIcc6OpajzyWjMEUIXley9WRn78/3J7BZJJi4ulC
         btJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593521; x=1798198321;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HFv6Ebj8fzg2brhKQL2Iy+avbrO8uOmuDPD1/zHxl5o=;
        b=nkHvXPcnAYymtaHuMVrekdDJ5UBXIbk3mux9H8mixRj6VPj7V8Vjyz6YV9W7jYdYW7
         WGQmbEC1yaARlnLCXWQuZLP9WkIKg2djFXxHSeeRh3cmw4jQG7OLgW4XX4Oy7VI0On7Z
         pG+ou8vd7EEvGNH0QH9mEkUuQPuVrfSO7sbBd7LDvbtGo+dtZPZFD+s49jFVgUw/7qPe
         6uOR7496oyiJI05yX7GrU5gxuj26rSYbWauKbdyU4U714s8m06zrIPbnWiOJ48rbSkfL
         8gSWD6vChXMIsBS8I1ahX9G0E9UK8Sqx2qWVXnd1OudcmrjGThRED2x4qP9m8EwJue6t
         N8jA==
X-Gm-Message-State: AB4q+uHKn5P+xNErVBEeXYkqjDZ0N7UeXTQ8ilUCQtQeGTmAAtqHENyf
	5NZQj8Krwf75kmyzJjd9AVY1oJ1zbIA4RFx5JuL+KjzcNGssMccN7FGGwrmsuM8Dnaj5Ct6+Czv
	Kv+PSLn66p5wIrvcMaVkGS8GULtlFg8w=
X-Gm-Gg: AZFdTZfH848PMTqfGGQZkYor814+z9g7u1L73bYjNLtNdUOM7n/ToyXVuCLhoPPmVoh
	ocpeumKC+x9hR3PYb2kRfhFuFYPzVS3U/iPaj5IsD+6DIyb3mtCJ+B2kQR83S1a/pBlxRIl9f8q
	ggl3AnT3oxzdXOu/g6/zgzO1UwERcra8dJcGyIK9rrmCb4aQa0xpXS1JfcUa/nREADcFdj3Nn0j
	l7/QkZ9WhEI2TFXwnARmzUmtVpphCL6GJ2iiMzirjXQ0Kbyl1+n94zAU0ds6XA15i+JL/z2nexO
	A6fCWeSzfesrGfViBYbb+T5yikZlGliJ/zmiC+oQNVCAUSaWKn0BeKWNNmcivFDb4olEndAwfeR
	uEN4zzYyOgYR/bZ/cPa7uWLHMgeJbwiVziapWdopvgPDnIGcOmW4lEQ1pK60/URXhqn9t5NR6ko
	McuZe4rnqSv/NcP6sY2jWACZW3tbm3BBA07x4vQoRohzMXZKSVku02tv+E8seoVj5ataXhiuN1
X-Received: by 2002:a05:6808:150b:b0:53b:30cf:ba6e with SMTP id
 5614622812f47-5826e8813demr3672886b6e.1.1797593520951; Fri, 18 Dec 2026
 03:32:00 -0800 (PST)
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
Date: Fri, 18 Dec 2026 03:31:50 -0800
X-Gm-Features: Aa3M54qSFb2aSro3uAL5QEcjo08D5vQgxhKBn9g4JYKqAfQlwkhc6NSCgZC-cIk
Message-ID: <CAGEkeHc-3M__BSMwvpofR8n=xgUZvufU7rt6k5v+YY3hkYXSMg@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: disable the 'ads' mount option by default
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Cl=C3=A9ment_Smagghe?= <cle.smagghe@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 15, 2026 at 2:40 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Since commit be310476e886 ("fs/ntfs3: Add basic support for alternative
> data streams") the 'ads' mount option is enabled by default, and
> ntfs_nls_to_utf16() treats a ':' inside a name as the start of a stream
> name. Existing files and directories whose names contain ':' are still
> listed by readdir but can no longer be looked up, and such names can no
> longer be created.

Konstantin, gentle ping. Ernest Borowski hit the same problem on 7.3.6
(see his reply in this thread), and it still applies to next-20261217.

Could this be picked up?

Thanks,
Hungyu
