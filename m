Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368366;
	b=SMzlsnaBvZpK7wsse/WVDZxTSNmo+hX0Kc2gns2VfyZCpjn0mpPuH1YE6ue/w0woAzs9
	 doQuPxazXTBjJ53zgLaqdhJWF6adBkYxEJ47XZXUwInmn1plhgH5lvVUNTmPjQAMbcjYR
	 TqBllp7QgJ27+wMtRpIV7I66akJ/0FxlVJtPcIalhVRLgF7otZhjgHYqtwcRm4oclzmD0
	 z3Q0rgpk7PbZoBU5Ci8LgA5SaRjxIjKI+qSzuE/o5SbDik2DZUlFN+1lip0sMQlVFvCHz
	 pe8G6cD8RVHnJaEGav2NbJkcvPgJk//LDa57jh676a6sZ485eJe3JK3zbY1qnlS4k2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2nWoywqnN0wMdJXQe03DQ7Wm00jKkuyf9g9A/h4iNaw=;
	b=sixQ1FTEg3ot/3fDVdhvvTkfI210KSxC4CUhrVnJHtfrvPjrPQWSG6oAK0u1rsyXYoaA
	 lVkmwOQmYoXkPyaXZG8r1Oni5EgzUnxWyXIrFHc3gmsCGNYPIZMrq9JhH04mIIBsmsphr
	 HmWp5XqSGknEmOJ6gAZBmM5uY3miJ4Lvm51Z79Pnl0PPPqPLeLUUr9W3v1bPCynk1da3x
	 MCRLLaKE9f0oA+NVm/VFpXjt3H8m0SohiD2aXtRYX+sOzZPnjvRpaWtXMKBb2S8mTzBpd
	 TYj6ifCIe4yvkRsDKptV9a7Hv3xyDoI7doHwtmsoxqc8oeUxvXrPE3XY7BeJZ5lXuhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urzPqI1b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBAC606A32F
	for <ntfs3@lists.linux.dev>; Fri,  4 Dec 2026 07:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BBAC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urzPqI1b
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-862a1dbb516so142671a34.0
        for <ntfs3@lists.linux.dev>; Thu, 03 Dec 2026 23:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796368364; cv=none;
        d=google.com; s=arc-20260327;
        b=Ygi81wJTFPricUO+pwZGlFaAxEsUqkDCbw/0vaBSNViXSg3BUFbNF6oxUY4o5yl6MX
         +pYHN7/VX0xhqvKuyyjYmIe4quYEz9x62XeOEguaGvsCFdrQ7JJZPBDOM/x3m0vXTIOb
         OuEKIAHPBbYD2HfvN07DO2FCfQsDTcnkJuWWbUWg/j6WqGkkR1GeSxnYp8Q8AU3uJYfi
         7+D3SDzJTP30tTjveqNH4tDGGIRLIzz/xpIUs0S6x18i1YxTAAaUvSQ2qQfZGzxPONjY
         G82f/oT4c9iUB3AYoI2dOXb0R1S1VyB3o2Qn7Lz8X9rqZADYX6owbq+XpgGsz3u4bA74
         j7ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2nWoywqnN0wMdJXQe03DQ7Wm00jKkuyf9g9A/h4iNaw=;
        fh=8Mxx1paKBLL0xykYasOtZrCa9fkGidddz5kTCkBWAqo=;
        b=R3eVHURDGmy1NEfmKkYT4wWirKQN6LaXbkgZXNIEoSoRuds9iRCcb+S22djPPd0yZ/
         xtWPxg9/Yj//N16oYb/tvx8hDkispeamnSsE5FLiMd2oSXjl69xHis9pT19Q5zQpTVAS
         o9MjRTx/d+LhwMTjPzurT3rwcAY4yBuIC0m1+qyYm4QBNan4MVvN5vVJauC2U9eyFoYg
         w6aDuXDzd1ycbw9mleuZkYhFanOZoA1bjoP/VSAtet6Z3Z/VaqZNzkNL5xzxFTmwIyEh
         df4qDcNfUZMB8wgndQ4GhGphrOnyk22CIlrK8/1kBOX6UaTrbS4JnWz/dHhrbBUV8XAH
         qRDA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368364; x=1796973164; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2nWoywqnN0wMdJXQe03DQ7Wm00jKkuyf9g9A/h4iNaw=;
        b=urzPqI1bt3zWhVUc3dBwS3vmQ7SA9sdxy9oeAYvKgJBzzSss8032HGPGoPpX7aWJ4f
         bu51iPeyZ1dwErp4G4Xc/CCjpjU0GjxtB9r6h47l2wEqk1rmJNJk0tcIHTOtl4ARWJwd
         0PmH0ceLXVa7h/FOu2UDwRUwrnvJAWzOGOTlpIvVnF38JLMMVVf49AFCDtffMAx2dYwn
         mCzL0ZLQiFfT7ifLcAc3nnRduG/kl+8Hr145l/0S5omrNtS30eWzMKYGAq3Lb7NVMGvr
         9NO3FvbhH5+Co+6JlKfuPMffylD26gg+Rn+n2Myz7KnYQRakkdKeYVmEW7dwsMM0NUhC
         ISGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368364; x=1796973164;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2nWoywqnN0wMdJXQe03DQ7Wm00jKkuyf9g9A/h4iNaw=;
        b=ppxmVzPdCitxy3tnpUllsUpPmSny/8V+cUQPLOieNfMrjxDcBBWKcuQqZiBbjWRSeh
         AbtE4ypOuogGT2GTjxx4pt4mglmH42zhsS6HBiSoxvKXkbny4IkL6qL6DHtlyePxl0Cs
         FFIEmsQsaZC4/yPux4NHE1K9uBf7hqo95064VipkeaqkmhDMTF2tCoyKPd25zq1MT2uH
         BXmnxSy+Vwof/ioQXlwOOC/zrXelKJpT32KjqrqEwBScKhTIoiES0WkHPEAznoKSaOwr
         r9AmKthhyLZ0vXhnoI1c2wpFwy3noCMaqscqR4Je6FyB3GTFhNPMZGDiUlF/3oJzqac1
         pmAQ==
X-Gm-Message-State: APuU4Z+isjjhuGf/Ppaoza6PtS8RGr6tozKhBY99NtdP1QTHAvYKnNuk
	GrgGPf3VxGcFk4oMEZFW4kGCKstuAv+DtaCxxuX+Rq2SeFdJfTII8XoJmldbm8C9048+GicNUpA
	JAkWfl+umukGhWToitGZNJG+4R75pWWBdZxD0UMU=
X-Gm-Gg: AZFdTZe0YF9ItP31/Bz9aRJJCOr5QcO4NhHapYAZl4Fw/LxVZmUlTGXPPi9xAQkLie4
	KLolJe55iYpuQ14u07ZqGLUAIQ2xKTIahgOXRSMDZ78iW6jFXMvP8Gsz+yuO5wic++/pMbpVtSE
	6i4Zx7gTWjsAfW7taWtc8umR3W+lW4t2MapV7gdm2X5gEn4+MhS8OaJ4eHalrQHbA9a6ycXmtxa
	qkUf6Mi8BGlqglKb+QrfLWiROQuQvhXwlXFunABgiQe+hqCgm/osEgMgNzIvfahjY0iWbdxbg/Z
	voGqmlyl2S0sWxLCSfB/l9wSESqDh3bd0JuYL0SrYwkZ0PCwGxNFzE0thPuoJzGZDbqK0GSCyDY
	JF+FHPTubsDNfDgM0rtiNeI4p2l23OtihmGZR7hmAB4hUd/WBSeNZS0BOOGMuUeeu4IWG8N+oy/
	txoBa6CNCYMqizZlv2/oIrA+zoaxnmtT8wnfE8LdeuhsiGYjSHiBvH
X-Received: by 2002:a05:6820:1502:b0:6dc:a915:335f with SMTP id
 006d021491bc7-71bf21ac210mr829815eaf.88.1796368364488; Thu, 03 Dec 2026
 23:12:44 -0800 (PST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261103060556.55571-1-dennylin0707@gmail.com>
In-Reply-To: <20261103060556.55571-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 23:12:32 -0800
X-Gm-Features: Aa3M54ogOkgmgCjaYQgnKT4GT5FMosqMIHPp_QKyO4piu6Ogr46Cv_mWpT7KJ5s
Message-ID: <CAGEkeHd1Ov2KHrhemcJbjAvcdkjNkcUEkjrs4f-wsK7o8z=qWA@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: end trim runs at fully allocated bitmap windows
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 2, 2026 at 10:05 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ntfs_trim_fs() keeps a free run pending across bitmap windows. When
> the cached free-bit count of a window is zero, the loop skips it without
> ending the pending run. Free clusters at the start of a later window
> are then added to the old length despite the allocated gap.
>
> For example, two eight-cluster holes separated by fully allocated bitmap
> windows can be submitted as one sixteen-cluster discard starting at the
> first hole. This discards allocated clusters while leaving the actual
> second hole untrimmed.

Gentle ping. Could this be picked up?

Thanks,
Hungyu
