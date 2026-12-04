Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368499;
	b=cJVmLy31wauzrnmeMgd6qdFp1Rhyj1MEV/Ak5LWsH6iOxh1dkUJv7mQEG5OiUml2vuFb
	 kIDshNa7aqvMBbR0+rYfAgkhIjh5JaRHUEV/MQETicRIapsxtU67eayYt/w/8SnVXPSDr
	 GwRgNlzkcmEGoLpGwlpWGFINf9167Mm5RIRFXUO28XH5zHCAaUG8swTAFUhwkMdViZQGs
	 aQoXLn4VxiOVh7cWjkon7PxcWuO6mUlHAbvTAYNDvw5psU9YGcJThjkl51XwiLmV89VZ5
	 mADzfAfVAxxE9TQPefWzUUbouBrgjCVWr1f/H27MUyXOkm7Nnup6j2Il4owCjlkqnGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=e7p0E2MabSbnxi9flBGCgZa6sVAbe+1mmfzQ6U/rvgE=;
	b=id4ih/0PzuY5A7kLyqpfi3wm5HFJZYMPdb2ETtWXGkOfqrOjpmBR+vV0O0807cwzJUTr
	 LoR2cuTp0T4oaGP++j4DbPJmcmKa6lQDOMPx5r9hNN+qwaOzUL59b89r/f7+oY2nZjkPX
	 InHv1ZmFHfKNeOX0uV8H/9LbmOqJnYqZU1Ev/rpllad+O5PgMp1+tZ2cY74MDveo4iacU
	 4fWnujtbTeIAb4tKwYBgIRqBA7/rQ8xR53rU4Yshv544qdTbIzREW1m6epV6I4KI7TxE1
	 n/9fFL/sCf30CTo5yQXDqOAbqCHraoQSH4NmCPeBWNeiivUzfK6cDBUQtXDK8DbvKBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBlUdzWL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBCD606A322
	for <ntfs3@lists.linux.dev>; Fri,  4 Dec 2026 07:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBCD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBlUdzWL
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso139105eaf.1
        for <ntfs3@lists.linux.dev>; Thu, 03 Dec 2026 23:14:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796368498; cv=none;
        d=google.com; s=arc-20260327;
        b=VSe+lGOW9P6AfONcAlTtRTXfMtjewqQhm6wE1g1ICNPZi6ACiLTAj4I6ZM/IkcsAQA
         Yp+nEFmyBNrZ8ztHNVO4/FG/fM/JYyFEWL85fF562PVMnB/pwgburWLUNBl2nHRiZN9U
         nsL44P1hEM+Nd/QUrfjFCOg+DAVjYFlnVGSgTVNSlh0xTQN2uzZ3reZmUOqmNnTmgTGU
         fJjTbzljC7e6UjLYdarV5LTz5LohsGLGlVbOFuszwYQveOvkiWiePv85s9jDpVurjY3S
         yrSFgv4gpzz0tuOMjm2jCRNlv51Yvk+eIoOj7wsszrN/1JTOD2vMl/txFI0/2nym/BQ2
         Uppg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e7p0E2MabSbnxi9flBGCgZa6sVAbe+1mmfzQ6U/rvgE=;
        fh=tNXEW6YozKxy9tLJua71yNZm2+HscjvOLtSpgVB+wQM=;
        b=oNTGwMgWj8v776aSypXQ02f4cTozaJRzVvCw5TA5l20Ybv40rBoSB8IGFaRGGlrPhD
         BAvjMOLdb7T/Bags02BO2keZCg4I+H78UHtzF9ekQMEtfj3I2TVNOR6BMhJSCIAfTmMv
         ecUmNgzKSIr+AXk/vK9aEdhjHCMnP7mU5XfW62xX4LEEYgO/BUruJx4SwpaXM//YDGJr
         ASdnjxy+xvE0ZLwaZqCbGZIev8Mb2CqHq/JNnn2dtLPU22vuMCUM59mTUoRR9XZ5sNyl
         XcISwsRmXBmG+FDm/RpKxiiGqx6gh7l8pM4OaDpRP/ARnqJ4rgBKjVWZ0VSBu895KCp8
         hPug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368498; x=1796973298; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7p0E2MabSbnxi9flBGCgZa6sVAbe+1mmfzQ6U/rvgE=;
        b=vBlUdzWLODfWBo2Xe12xf2UFdtd6d7Bp0c9uBLTbtPDn40aLrwqOKDazokDxUa5/Ys
         cdQJpPIvcB0EP5PiyzAclcMid6hsBwDoTzmrT4QdhVAALiBN1Yb70FiGLM1ogZxPY2nG
         +4Sipq6/A3/CwKOUUO75nxdgMTdH2hD1VbX3Dx8FeVTvfyaZazOcAVcWHoYx7TyxuGRs
         GQKPoVHSh6fZqfjierpsAvzW11Xcljm/e1FKZyu9p1sSy/An7xsvI84UiMrR8VOssjjI
         rsSTZdKjCl33bIEkK5Vq4wnRai7UtLD97pOzr3a9411CPhBQvMxJigOMUw+K8S8iG8OW
         QxAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368498; x=1796973298;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e7p0E2MabSbnxi9flBGCgZa6sVAbe+1mmfzQ6U/rvgE=;
        b=p1CUft/TKHSuSvFzIHxV9HMRUGNgSgh/ZJ5zkYy48JuBlL34ZpkIDElRzwBvWLLU+f
         94P5kS2db1NXs7Sg1SnlN2euyrIAtDt+Y0zAeIA+5To7sPvavvlOKKNd5If4oU4WGJXI
         /mHHWH9xErzVyahY5e/+qCYluvIJblg7IqBnLHD/Zw+pGP6PSTiHKNgh0VE8vvxeXuYj
         9lEYg0uNYEsUUGyEXMP9Iw7VCDNygbL23maneUsILcSCminTo3WJvtlmNheThfMPvsWx
         2U/F0bNb4Cl6+Gr3sJUzeUqt+/QaQp1/T48CJ44E69L40X1u+5xhlpuATX24H3wxh1fd
         mVQg==
X-Gm-Message-State: APuU4Z8klUr83FrGTqcU85Jc54A5Q0Hjm7KMDjVHY4fjzPqARHFdSsfL
	Be1PJSLXcIMc1yh9vgZJW+1VNp/6HWau+3dLcwsUHpBbk6/E634GQXrC2IDu0IrnUuh7fUmrZ6T
	EAS7eU/SQhra3TFJyvv2+Z2dK79SrQus=
X-Gm-Gg: AZFdTZe+VnObRGiwq4Ci+NqGPLWL+sHXjpNjJVGVa2AR93C5AE8hBsd5EIURMLFZtUD
	v03Mo+1R5EH44sWq9oj3tE2u9qnTtJeiMxM4gSSGLfXLA0DeJC02yskYVO/F7AVCkJ8IXnOhPRL
	qlf07P1n0jWYBBR5MGBRFSSjR39L9hrjD0kl889HJhtFNjHbTdHx62QMbOzErdQSsJgiBf77YBN
	3uTQjuIEu2M8EtwS6GJC74phSNxS6U0TdM7p1kltdS+utdP1tpWrYoXfxzeMp3tg0YTXn9hQbsz
	izML9kCuZ3PjJl0vHBImtFmvwVPCWRi3AMaUiWtxNfdScQoer3Wnvs3rh9wvxuNOdV5funyPLy5
	jw/hNQdEZ4zQ56ofLxnsCkU83Q3lXhhOj9LPa4CXYVPM/yjNC5Gm/O42HiHcGwTwmyvwV6s9Z8x
	DOEKpDwrA6DHv1oD+eiCxcsgCVy/fzxNKQFmLiD4OIg1hajLZdlBUS
X-Received: by 2002:a05:6820:1396:b0:71b:d67f:89fb with SMTP id
 006d021491bc7-71bf21bdd03mr1064619eaf.73.1796368493429; Thu, 03 Dec 2026
 23:14:53 -0800 (PST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261103010437.55455-1-dennylin0707@gmail.com>
In-Reply-To: <20261103010437.55455-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 23:14:42 -0800
X-Gm-Features: Aa3M54q9DBnPvHj3_cofhbN1cQmqY2hSCGvHITkUWggJWOIAWORDSJuZjoYtNLo
Message-ID: <CAGEkeHc3cSd3607eTOW-YKVqUft=GVb9kf7WfNtjHkb09soQ9Q@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: advertise nodump in the statx attributes mask
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 2, 2026 at 5:04 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ntfs_getattr() reports STATX_ATTR_NODUMP when ni->nodump is set, but
> omits the bit from attributes_mask. The returned mask therefore tells
> statx callers that the flag is unsupported even when attributes contains
> it. Callers that check both fields cannot recognize the nodump state.

Gentle ping. Could this be picked up?

Thanks,
Hungyu
