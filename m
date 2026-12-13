Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122100;
	b=xADWiC1G0mBHla1uM+7HyAebutYT0QFhLTOpx8hUAqD0APsB6kKl/ZevY0lyvRsQcOFn
	 kz/jj9NXY+Zh9aTzg5x+y1beymu8/CzYiEONNAh33C46D+tia7O78VRxw0xqgJ8UdLcZk
	 u3BZ75kzqA48LU7xtddZKHMetSMUW/CAKmFYPLr2IUC9vyxFlNkbcdFqtNRGKpPPFd8uQ
	 Xs1OYgtEgeHlBJ6j5jM8m+bucR7Iqk78tNQptdUocvYevWBnT4tlGyaqpGLuNdrzfi1j7
	 0Qsk/PhrUdKxGMcIMhIS58HwxP/VAJ1BACsnIWoK1PUhX0G2hSTML0fHNwLupi3a8EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PsluPg0AwoyfnWno5s0pHFJQz8Aq8G/Fa1go1jxdVUM=;
	b=tj589HG0XNK2xzC/sDgWUkn3lJ1l75x5rB8FxdkmptulWZaCO7rcMhC01A4nqeyP68tY
	 YevaSQgqfVrDiI/JvSpos5pX7d//wFn99wx6bODxW1XxzdyWUq0lXfCEYr5iVo4TVcJpK
	 xlwhO/hssTPMGzGCyYDnnpvHI3+iWMrxuR3prLFORAhSUAK+2sVOf2ruhGa0a/OyzdLOP
	 KIwuaR+lVNcYxGE25bVtu3ITShXfw7we5ZMnzZhS138Ir26ld49qUuTRzQ+hxuSbKEXjZ
	 EMzoTW9HkMSdLhX0903jMPSUh1HbTXsqtD+aDkCy1iEipmrGE0SQOv95JJ4lsHg/38A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbyUC540;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5A8606A327
	for <ntfs3@lists.linux.dev>; Sun, 13 Dec 2026 00:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5A8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbyUC540
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2703855a12.0
        for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 16:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122097; x=1797726897; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PsluPg0AwoyfnWno5s0pHFJQz8Aq8G/Fa1go1jxdVUM=;
        b=xbyUC540m0uV6+X6hHT7lR91ET2MW8Q663mpfwGXiiybzFZk0EZNNBLg1esNYgMYNc
         MucHDGUDW3dlTiBzakfsyhJKXOJJdccJ4MreMWv1ehSX58cdtKbtWFlxM5dZ3xRiKcRP
         3HFfAPGp5rGuHbUFTyrLvEV0TuYE99MAWOY7FtQlHUtsOppIZPQuAKGzgiXWGSlfvSGy
         FNq9VYslhk1Vzrp4p0nU80DxWARsBAN3WjyRM1Im8EOR6iNng2kGDcuIcCWKOTcZDbXX
         e9V+Wfl6I1qbNSLS5m57cbEUUbm+63U4yL+DN2DVb0v9zgu1m38FNsIbuRacoZ0c1qlb
         l72A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122097; x=1797726897;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PsluPg0AwoyfnWno5s0pHFJQz8Aq8G/Fa1go1jxdVUM=;
        b=U9mULS/ZL3wbWolqpVpN+xP056WjtXQfDrLSfXFY+/rFdozJAJnrefpGIj0pCg0KE4
         sj/Q+DwrbWSf5iURY7/acfFJaDSNZF0oYCA4IpRC6Fo7m1uobLGCjiR8FR9HZixgc3dn
         K1X1SYksNTgXv8mhM616ZezPfUy64/JV+13afEsZ+N1EQ2WBHNR+7v2bgJp1lBKALnQL
         6hXqSkImhAakce8YtX1E/uAAY3tv2f8MU9IkUFkXsikssqfqKRESCJQY/AlfGxJPF51P
         0ddaiLrDrqQhUyZmASJwISSXM8ORix+pcw7cst4vFcucoqLEASCEVG0uozkbOUrw3VFg
         LYxw==
X-Forwarded-Encrypted: i=1; AL+hErGPSkX/jTQA6O+N2ZbJGLyI12QHOw+wom2wCG+TBLgkryYNOSaLGNBp5CIdSM4UCPEAIwD1RQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHENQ4SZK5+7NOxOLxgyGWcq3zMozkV4s9p+j4p78ZvAaUbJGYT
	rx5Wr0NkjEBMjowhDs0EQ+CB5keAXdIGe3EoytAIDQgbyEtjrgKDCJdP
X-Gm-Gg: AZFdTZdahDKa40A6MLhJ20+2a4Ojn114bEgrek3MbVhS730SD8rRqAy8XBR5TUCH6Rc
	ftlrTfjPJigxbDWt73GD4T4rY2XiVhepnfAAYIQO66VZTnrYhrZvvDuljeLlbBM1p0LSCBZQEKo
	n/UAwtVI57ngcHvkUUN1i/jmWJ3XI3/vvg9W3B50mefqd2+JnEunrdBpZcapL8HYMGuy3hrMIWQ
	/J91c5yJDoP29gO0yBhIDjVVRWgK8T0gVfDVMKPqWcEWIgtuoVdgx/uSwguW6OzeAdYR187Suwm
	V2s8XVai/jbSaRWNiXFAwzWk3GK91efMKJGcvKtL77w/jCdob6YVVbMTCXohSmvPflFH1mJ0sjI
	gnaczKa6cYSUW2mmXguVf677Sq1AUVOdd6FxBelD2ZXzs58Sc76j3ING2dWlrx+wsSLlID27Fw6
	hO9VbH3i64nwdqNeZ6f4+Qt2TD3pCRJEMggGQU3DJpoMJYqQGpDMJdmZLLOPDVfWjaDctNF2/VW
	OZZBHawmK31Qi4/DhDzEFC6XiZHvuUtyrZzkj2YS8h+liH1bD7fdYEZKB6V3MeuN0B7ZkD62r1Q
	ONdr5Riess2XVWzhptUKUVvBZqSXbNMpkJsn4Wj67EYLIG5dlTgkMrrU+0bBP1Ee2hIS6XZX/2F
	H3A==
X-Received: by 2002:a17:907:8511:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c55ed8da033mr154697966b.3.1797122097355;
        Sat, 12 Dec 2026 16:34:57 -0800 (PST)
Received: from ehlo.thunderbird.net ([194.48.141.234])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b68b5sm9799466b.51.2026.12.12.16.34.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 16:34:56 -0800 (PST)
Date: Sun, 13 Dec 2026 03:34:52 +0300
From: test <svechnikovstanislav8@gmail.com>
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
CC: almaz.alexandrovich@paragon-software.com, ntfs3@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 zhanxusheng@xiaomi.com, Jonathan Pitre <jakeld@gmail.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_fs/ntfs3=3A_accept_=24BadCl?=
 =?US-ASCII?Q?us=3A=24Bad_one_cluster_past_volume_end?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261212120401.2070230-1-zhanxusheng1024@gmail.com>
References: <20261210195757.9654-1-svechnikovstanislav8@gmail.com> <20261212120401.2070230-1-zhanxusheng1024@gmail.com>
Message-ID: <E6A7D503-B7CD-491B-BBC8-ED3CF43CBB66@gmail.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



12 =D0=B4=D0=B5=D0=BA=D0=B0=D0=B1=D1=80=D1=8F 2026 =D0=B3=2E 15:04:01 GMT+=
03:00, Zhan Xusheng <zhanxusheng1024@gmail=2Ecom> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>Hi Stanislav,
>
>On Thu, Dec 10, 2026 at 10:57:57PM +0300, Svechnikov Stanislav wrote:
>> Allow the one-cluster overshoot for the $BadClus:$Bad stream only=2E  A=
ll
>> other attributes keep the strict volume boundary checks=2E
>
>Jonathan Pitre reported this in [1], and I sent a fix in [2] that
>relaxes the bound for all attributes=2E  Yours is narrower, so I would
>rather see it applied than mine=2E  A v2 could carry:
>
>Reported-by: Jonathan Pitre <jakeld@gmail=2Ecom>
>Closes: https://lore=2Ekernel=2Eorg/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U=
_L6T7V5Y+FNNHaGUNQ@mail=2Egmail=2Ecom/
>
>Tested on 6ad211033e3e with 64K-cluster images of 4095 whole clusters
>and $Bad forged in $MFT and $MFTMirr:
>
>  $Bad covers      before     after
>  4095 clusters    mounts     mounts
>  4096 clusters    -EINVAL    mounts, write and remount work
>  4097 clusters    -EINVAL    -EINVAL
>
>Tested-by: Zhan Xusheng <zhanxusheng@xiaomi=2Ecom>
>
>[1] https://lore=2Ekernel=2Eorg/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T=
7V5Y+FNNHaGUNQ@mail=2Egmail=2Ecom/
>[2] https://lore=2Ekernel=2Eorg/all/20261119070319=2E3803611-1-zhanxushen=
g1024@gmail=2Ecom/
>
>Thanks,
>Zhan Xusheng






Hi Zhan,

Thanks for testing and for the pointers=2E I sent v2 with the
Reported-by/Closes tags and your Tested-by, and kept the original
bitmap-based limit for all attributes other than $BadClus:$Bad=2E

v2: https://www=2Espinics=2Enet/lists/ntfs3/msg06043=2Ehtml

Thanks,
Stanislav
