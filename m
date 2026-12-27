Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377650;
	b=T2MdLe5kz6tZqOtYOAf2Jx3+Q3mAdAZe4VWu01VTzK9W8Fi7TMKgUcDFUX5/M0nB0R3m
	 ELKmVtYuRrsBu3cOME4GnT9lpi1NYrBMh3QdJZoqnqXeSP+efFvsJdXbpfTKpLsiXA6XK
	 yB/U7VEZtNhE1UE6x5vMtRixC67ng1JlR9qMiweFeSDSoa+raCtb4A+eSjf9IA8gdcO4a
	 xAGUm0gCW0dlu5E6VvmHfIQ73qayOVVz/KvriT8Yupm15L0h69B5AZk93K2xV6mTLA2Sd
	 CEyzfnvrxH9z12wcNj5uHN4xDyAqNAZuX6il+MLCXishTbh+OC2JmhUZz0ayzZ9aTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+B/AY6jL/zRnB5QGeNykuzUheolzAp+b83L9sGdMQss=;
	b=BK9hd46nuQrAA63McGe7utsQlLGBeo9YGtTOm3cpQYgI5iDcDWsjK2hzcu3AfcZLnvyd
	 BqEKNTO23/8tvno0uBSE5pZGgN9IERiBpS8vsJLm8MQvKS4mlONN+Oqjv/rVqbRC5WIPA
	 txQYQpC0Xjsj3vQAgzwnJp69dX+v8Tb63Me4kObkh3uhFWNJ0FCbKf+n1wLBMQu1I7iPc
	 3aBjMJv6Z3VzbEA1JzXSl6S4dS4ewub6O1E9Nuj+SpvmXkMHbOVgDSISPIB5//0WqYASV
	 sKsSd0hq6iEtuw834oFVV8UhoQmKDFx4JLSa4xNqarUbpyHbT2dXOyyB+Ng3yejTW2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prfPFRQG;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2D0606A320
	for <ntfs3@lists.linux.dev>; Sun, 27 Dec 2026 13:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF2D0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prfPFRQG
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38acbc73b74so4549930eec.0
        for <ntfs3@lists.linux.dev>; Sun, 27 Dec 2026 05:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377649; x=1798982449; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+B/AY6jL/zRnB5QGeNykuzUheolzAp+b83L9sGdMQss=;
        b=prfPFRQG2KTC7ufjxTtqIvL/MZ1dnlflg/KkzPYxIiOpo5z1UOwqZA6u/IIkLtqBLU
         yTBigsxYulgCOHCZZLNQpko2ZEi3ImtWFQezrkxArwGdDeeIuHWrrsRDIfjvk9Y2wQVd
         2N6Ibs6g0xauWREtKmxHaOIYRjJsCzlXdVy13C5YdaTdgj2f/6JhT6nWzy2wOSt9TJIB
         PjZ9ZMz/nKzNbzpQ0RmuX+wAhoBHXKOsP6xFFLFpM+YtkrHAjBcjatvHGeuDjB3kItN6
         7usmN8Yst1aVh/Eb7cC7u3rR2tRKc7iFF4pl606FKt/xFPCWhFHMVJ5J+xH97AAyR+Nm
         Plhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377649; x=1798982449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+B/AY6jL/zRnB5QGeNykuzUheolzAp+b83L9sGdMQss=;
        b=rIWOR64UlS1TmArCHHSdzMqO3QCi+3/s/FGiEQ+Np5KzDJ/LSq9rtfK37aCZ4gk7nD
         jMs6INRcXcGgqjhP3TAwiLshhPQ2tlIJ5O4ehKU7s5Y4CNcW6jMk4gMqo2hUntQwwqmU
         lqF2h0OZZ1sMGmfSu6YUxHzrRYGkUoc4pGVmj9uhturSBM0C5IEv3t9SR+3vqOXyGfdr
         GnabiioizGNuCCfAoy3q2NXfFgrI6BJ/EM6Ziv0/GyPb9cMx9X8g509oSNoFqYMmXUTv
         BdostnWkP6iTsVytL9CeCfH51K2gAwIiC156dg/kZbd5lpoNp+J2E0rB+8Y6Z33paOO4
         QIvw==
X-Gm-Message-State: AB4q+uEj/oEA9qYNjqT2PBsImvZLoiezLHxtyYP4wCwj/T8ckHXSj1R1
	hUHesp7RUqQc7NRMXk/779HqtZZm/LAJb+USR8EF0J625axux7s6e6Ln
X-Gm-Gg: AZFdTZcSAdtfXfo5Ew1N6hdbJH+p/oav6uOG8+MMGBDWVOJtKGOvNY9JE4JejZMfrg2
	Bj5TZKlgJi1MujR4J/mWjhjPcgH5msCbS0gxPYzBrFs9Y6Y4sO9dHj+qtQEEa38SsjF2X8hrTnG
	BAT3kXQSstZxoU6ZxkeCG1ZMth/6XBbLtpYzPokUPhF3mzvDLHlU87kmnQOy08InmA+LzMmRCNK
	GEdPaSzb04dlHAAXiL1dN0RT+eqZeSuhNcn2jb1M4ZVXKU/iDVFXjZQ7LT8WvO5PRKdYoP+WSUM
	6lbjtPMX0HA10ZnyXV0qQx0ISaNbGO0vzq1YYSF63W2G+hKOSFWcNRiRMdVJ3rIQI60iB+SYM42
	QyOSiKYupbYS96O0fiynj6V4H5lcG3sRiaHh9qHIdGWeVv9DpuKpW/Lk4dasp9RRmPNHvkcHpWM
	wXSZVjEF1HTka5ItZd/rP3+KwZ8/ZG4c30EOhc+q1qQ/qmDZ5Wcl/Z/Uav5OXqbT09zlXsIXDsf
	drKZERaI90moB9eCBWzMutePI8+FEL61c4Q79kFFcqoYUj3CQFth6G/Tq5Eic8jtzos8X8kdasX
	mfpTfAXc9vQpAoKJNCXbRKyZv4rl5og1EONxB+uSYFjHLBkuuX2+lpyyPs+yN2/Jd4i4PdLKs4k
	3Zoj+xxax2/D26NTb+O0ybRjuGJWcOVEopg==
X-Received: by 2002:a05:701a:8155:20b0:1b5:d0f7:1ab3 with SMTP id a92af1059eb24-1c8aec7b1a9mr18751179c88.1.1798377648914;
        Sun, 27 Dec 2026 05:20:48 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm72556362c88.15.2026.12.27.05.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:20:48 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: fix endless readdir loop on a directory without a $BITMAP
Date: Sun, 27 Dec 2026 18:50:44 +0530
Message-ID: <20261227132044.1635076-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261106061004.2338569-1-wahidzk0091@gmail.com>
References: <20261106061004.2338569-1-wahidzk0091@gmail.com>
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
mainline and linux-next, and I see no other change that fixes the loop.

I am happy to resend if that is easier for you.

Thanks,
Wahid
