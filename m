Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997787;
	b=UjZi/toQ8M7+5lDy9io6iPvE+rDB4A4myfJCGvG41rHD9Q59EeJlHM6G5v8WEpf3DSrz
	 0gv5rzaGSfVHWE8njb15Bx8d3q56lWvctvQZnQwVEA9RzU8/p1llkCkxJn1Kuz3xHOLNy
	 zk2KBdBpVflQ82Kx81D+XIrDx2N5nVQlOSOA9/uRRrOJynYqzNFrmTiLGml4ehSR+TysW
	 xCRkPaIQD9hVsqFBjpTsOwtqt94OROYwomsmKphpKwJtVctjksUqXTV2U3yLyMiC1vtcC
	 1XDHLAvrPTGzi294GA7Cs8C/3HFVakZ2uH0aXpmJlClgf06SuCVOSeCrI2w4gH2nwfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wAkvfmAVuRk5dtG7Sk4JqHNxNNW0teGsZWdishsh60U=;
	b=Ug+SJjmg/Tfh1AOE/w7r6khU2GYK/vKU0gNa+DAzplfvDeBISoMfsp6qcqS/TFCSVT1Z
	 RjGawuCnP9ZS6o4aTL0R0ZrsRHFUQBLWcDdRBYnkXDIA4j07fRqiMmEb4TUyli23vBlNV
	 jwhyVA2kbU7CuUC02axqMv+xvhnN84YDCeYsZrl36aog+4mHr7EF9437xoimjfwsU5/Xr
	 hk3clcYI2xx6VFjj7AKdty+ezcogj9SnTqolfq2Kk2u/JM+gBg7gWn4TqVqdmCwZpIZdx
	 57JK2f/5I+GoIyfUvsmKLY5aA/GT+KCOtNT6bVtbK2faRi6NrzXC8ykgT2HN1NvRGKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4PDMWZd;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E856E606A334
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 03:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E856E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4PDMWZd
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-95284f2cf2aso124140285a.1
        for <ntfs3@lists.linux.dev>; Tue, 22 Dec 2026 19:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997786; x=1798602586; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wAkvfmAVuRk5dtG7Sk4JqHNxNNW0teGsZWdishsh60U=;
        b=C4PDMWZdrBd6uBtVCY+aq8U7EAXWi6eh41mjQ0YNaPXaIeGeHrHRNh+MQYHIW/gNV6
         kEqew4jUDazbdn58O+XuLNqipvo3R+dh8vSSaDSgrps701hKd9RGiP7rlqCP1FLNgXUb
         jmj239ghsszxD9KrZTeKe7ZKR1Lc9molGLwIOu1+ivsG//o32VhToVPt7Xg8WPPLZDZT
         T831/Ekd3NPi8gvaWkP79gltwuok4A3J6APa6/FvTrDvg16bVcO/JcVYUH8LPyglDrF3
         0niGO3oRvEHDga+5uP9iqAEDmg2rb9oKGpcvzZESsZh2iRItGmtAwQ6Ba8/NFGtl6tl1
         xoEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997786; x=1798602586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAkvfmAVuRk5dtG7Sk4JqHNxNNW0teGsZWdishsh60U=;
        b=H6f7zoFdhSZASAFUG9mdnmLX7fq7lrzBauujwVyOaVc8Ogk3WaM5t6IPxXuwz6FGWQ
         fDWqAxJIkA7kzGdm1SfxZH68oM7xQ2m3OlAnrY9Cnf+c5ClSFxt8MWx5ZBGV4PhVY9x9
         WK77dgA4c5+t1itM/LdrtVJ6iKotB2CISEUepNy5wkOTe2QlXKHR7Zw8QeDRRm/4wHlG
         VClP/PPdvnmHBjbRZgXYo0jJC6WKeACioPg8rDZ0QzDUZkRLsw0S8QYulwhSVEp3yIe6
         8YHcd/CIISP6gIKiSb/DtWXn1ct75tS2MInxqbgTl57pxGhhwWTcly6jFO/8RQ1KMeWn
         IcjA==
X-Forwarded-Encrypted: i=1; AL+hErGLq6OuKxcV58dVhH2FL+p+F5eiI3q4162Z6HcdCjWnq5LC1cxchZJ+FUCVmYm7fqJfgYokiQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uERQJG9hwgBKi3ALCMN3/UzWk9U6bpHRvkWxVgL1s0rkn+ufLXT
	FPUKiiy1sJoXRRsOuY/hDXWasPAoD7JgIEYMnxnip4MdlIALpMxYMIvJ
X-Gm-Gg: AZFdTZfEjsX925IjvpCIaeEhxuNSCtzdCXAQBV6gm6hD9rgN1bIsKRtl4Rke4NjMOGL
	gOZWBFGcJPugBhkXuL0yLJUR1Kg0K+HEWYZS3vnC6YTclIwEpCiKAo7CExobgH23GyminrtxzXn
	Kftl/RPLfS4GQqJ7IsqAOMpcv0vNMk+FAIuMkmtiwn31QX4fIpP8nifCoH1V2B3NRuwLKjl+Vyi
	b4+B5qVRSj5hfQSwh2wb+XDQu1rSVju4fQr+WNZ1pkCPx2RdU171IhSWxgMtZix9068UVHNm2B8
	DZmaC0NwJJWT17ACFIaXvr4FHeEC7z3qEuVG7cb7/EaERLE9DYMaaSF5BrCa5OdSPPLj/lUax4Q
	Wp8o04gOPxoxY8XclDTh1XqxsziboIHkhN/NQpM3nuFQ4S/T25W0DeLe/93vs7XcjRwi1eCo8V5
	V5SxYLwVe+ZtIlrx4yutEKn4KpecwlIGAa6hVNeZFVvXnTDJyGPkz1fEE9EfhPxIyJ5BQb/evvv
	X9t2exPTaUwl6awONxWMSRdHNgdhK1rcMwks3AUqvQKvXyrVJSF8XSkX+HGt3YX9CDc18tHoIMz
	fWjMPzq1eE6S33Qb6Gkhd0JuVbj5B4qOgTu5k/xwMJwErp5i0syeVuAZgqpoZ/xaleqNuHo7/HB
	WoavCddMu3xR87V99sptbqrEgXvDw8LPcdJRk2dOytamfwDemhJ7B
X-Received: by 2002:a05:620a:28cf:b0:94e:ec0e:b508 with SMTP id af79cd13be357-9562c002ba5mr747987685a.22.1797997785816;
        Tue, 22 Dec 2026 19:49:45 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm952376785a.24.2026.12.22.19.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:49:45 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: zakinko@snowrabbit.org
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shawnq1@163.com
Subject: Re: [PATCH] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Date: Tue, 22 Dec 2026 22:49:42 -0500
Message-ID: <20261223034942.355841-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223-ntfs3-03-re-varone@snowrabbit.org>
References: <20261223-ntfs3-03-re-varone@snowrabbit.org>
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

On Wed, 23 Dec 2026 11:03:44 +0900, Showta Ishizaki wrote:
> Are you planning to send a fix for it?  If not, I would like to look
> into it.

Yes, I am working on one. It lets ni_write_inode() write the base inode
when it is called for a stream. That already saves most changes, but
fsync() on a stream can still miss some of them. I will post the patch
once that is fixed too.

My patch does not cover deleting a stream. Shawn Shao's patch of 8
December ("ntfs3: mark the base inode dirty after ADS unlink") does: with
it, deleted streams stayed deleted after a new mount in all my tests.

Thanks for the quick v2.

An AI assistant (Claude) wrote the fix, ran the tests and drafted this
mail.
