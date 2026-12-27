Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377644;
	b=5uCWjaRpOUN1oZyyNiaFBN8wLKndw7tvYS3fuymTcZh384zLK7K8B4pl7QP7lRS/DZv0
	 CKTdcVs5NGRJKJ/6DCCztXCWGT3eOclXUIVKLPbh1xePf4dgpKA1vrRzMrOfVXfdZJssP
	 PavZbuOJh4E8Ny3GGK9AMun4zyGLavKjStAcxm2Wi6uoXtfyGTJ80P6Ei/qTxkKfiQZCB
	 6aFC6DJu3qHJtLjcPplY0N4UeK5U8JrRmalzpZhd15xecEn1q05piJARjP+jrCaF53ECM
	 2msXhWgO4vrfhGT1xrdk03dyNaZkYhoSHBs5AHql8vqkxN9d6GwAfjMUu0kA9I+1Pxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pjPpSgsw2BDBExDSB2xQRfXDDld1kjr/N51jmFzexdI=;
	b=WyYftdK4TmCoQGJVU/H/Py+yoQDD3i3TYPj0lo3Fo4pAe9e8yD4nPGK2UHfuPcGQJEpw
	 uYaA6xLO5fFPejZQPf/6X8sEO9kMHYCtDB+H9WtZxf6mHUi/NLS19BW5br336PuEfWi2y
	 +SZMNms7LlvMj3pXZbvLFfFFrmoUZzPIHS5s92Dcxbs9UhO+o49ZTwQ50JpYVU8ntKX6r
	 AURKS3nrdsWceOkM66CCLObLGT4DH0dPvW2Yq9YKXgZLbsxvRfjnn4Y85D09mO1ujRK3U
	 952BPVLrB31oobo8BzIih96sBohV+9DkkaccpZUwPfN/46nPx2Q5U4Ql98pS1CZuWyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bbi9109M;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD140606A31F
	for <ntfs3@lists.linux.dev>; Sun, 27 Dec 2026 13:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD140606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bbi9109M
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab8092b33so7109118eec.1
        for <ntfs3@lists.linux.dev>; Sun, 27 Dec 2026 05:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377643; x=1798982443; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjPpSgsw2BDBExDSB2xQRfXDDld1kjr/N51jmFzexdI=;
        b=Bbi9109MqQJgYsKBgTjasXsA6e1tokaIx9Nt1Z56FbvOmPPw0Sqb8tk3MCFliswMBi
         nDzC8n5tUHTY1ty5hb5bjyeHGE3PSMm1n64OQmfNZ7MZgJxIHFsn2/75I4lxFrpOV8qq
         hWLWY6AJp+2euoeal2rkhZemOMVJDt8EV5CE5uWlDQIDcNzvGLCOW2aEL1EyUD+sUU0v
         ceXYTAPM/PPCAUQ5tIf/V/Xa6fn3krdjfNHQaSHGTR2kgm5VB5E4JN8VJCfsC+FHW2ZW
         M794MIkgonBiuJ9v2e7hAyazzoeMAmC5ykqL/WAAUQlgeoXsSGCaj2njKir6OfnuOMcn
         itow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377643; x=1798982443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjPpSgsw2BDBExDSB2xQRfXDDld1kjr/N51jmFzexdI=;
        b=tj/ghnKLGLP5ntLwVk3HHKqmcImxpj0u9sBGns2GthXFK+vzNlGLGrJxWFhfGt0ZJ+
         cVz+hpy399hTofKn8hh4ZYH02riUpTvKxteIwkIZ38ikYpSF/DQ0/fTp8SEq99uyDBwq
         S+ZwYfM9XdgzDPb60NULttZxgHFBFXqvQS30Wcgbz0mbtWNVynwn8keZ4FfOGe0nQe8H
         V1eVITfiAD6RDeoO8DNF0eRMiM3tz2a0uA+8iKVCRlhRSFA32bLz9uP4/IdIuEEQX4Q/
         dd6J8sf3Y3w0z1NLbCqWlUTCORyfeZn7STRVkGyFRLvjgDjPyTqj2jFZNE5CgDnwFuzz
         223Q==
X-Gm-Message-State: AB4q+uGoYdwDjnaQwv3VSG0SZbnwP9WaJjLXhYLB7xTQpEeK2RPSVw6w
	YzvQiKwLtuV0hs3SvsIkySsyx6P8jBk+AM5eu1LYnCDcQoD9c2NJGVIk
X-Gm-Gg: AZFdTZeXrzwrQJ5h6rIoJaEySWAt1tOXFgyCg8SPWK49jUbOTV7Fkw8hQMn57jQIuhi
	HDI5IBq6vlI7jrJcwx/HLPcXzo5rHsJmNQ5aUWE/YvMaNy3jNyB/6aWvGDW5gMo5XXlFhGRqh00
	/nRaXZMbKE4rl7qUP5Cx0GoOPJuegOJWzLOKKjAeHGY4aOd8spiem78cq8ns84c+BQuD7EDC0Lq
	5dQluF5SlkxAa1QZPT9P5SF4osG9dqfrZ9Fu4ZnIfKOTccdBxvY2Fq6CeOYcsT+t8FcWh23DMmg
	M5qH+mre3DbkK7XbeG+tbQATsVFtSsgeuR2gIDBF6g4bmpNxVapBk+fuIWYnEIAa6km6UOsBsiV
	Bgp0GPufATrR1mknkZmHkvXr/eKlkUd4/e8tQ1/cpgg+6isU6A/8MZfZoPrhGJju8H9D7ukv/mn
	TcY63wERIY0w0Co3pmexNoK7371usv9PFRVuUvJtl5RngU/q+p7o87OhJrvLBsK6xfw4SnznHxg
	WFpcV6V84zGP4u/3E/Co5NmlBpKh4kCpdHTNXo8HptI3ICB8c5Ejj4vnLpB/qiTsfUB6t4Uo0yE
	AaamH9ew5u5boAmhGPWOzlImw+y8Irg44MPG9N6gkCTfnAK1uNESZ4wxl8OrHFDlmd2N6dHRxFY
	Y7SXknq0Hdi+D
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr21232008eec.24.1798377642649;
        Sun, 27 Dec 2026 05:20:42 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm50567924eec.16.2026.12.27.05.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:20:42 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: merge overlapping free extents in wnd_add_free_ext()
Date: Sun, 27 Dec 2026 18:50:37 +0530
Message-ID: <20261227132037.1634956-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261105082550.1503111-1-wahidzk0091@gmail.com>
References: <20261105082550.1503111-1-wahidzk0091@gmail.com>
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

Hi Konstantin,

Gentle ping on this one. It still applies to your master (3399c233482),
mainline and linux-next, and syzbot's "WARNING in wnd_add_free_ext (4)"
has no other patch and was still hitting it earlier this month.

I am happy to resend if that is easier for you.

Thanks,
Wahid
