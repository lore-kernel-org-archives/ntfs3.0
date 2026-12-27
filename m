Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332509;
	b=uHrxMSqioAnDnfYIMYEQEslXtOI462Tl+sPRIXPpLKDw6fwQe6ZIL8aX2OMsP1NAcT5r
	 po5dEMPY9ZqS5NeOvQjWxQ6G/zC4DaGEIWZId6USulwcQ105VXEHIXhN9tjEp7g8RTEQN
	 hj4wC/fkYqWu+tVcuelADbCJ+xZnbb0fArb/nlonHwRUm44feo18fqqpsnWn4SVYp7Oex
	 PG8/6qLIfhxW8mRAxkTQXDZ35Ar+tx1SueptFTqd6UxVsmlHWOd0iYvWgG49Iy/AT0WwT
	 XhcwuRKyzp2DGzaNAkcnSKUPYrkvTwONsPCkUW+e/zxsZd7QvoyOnDAhXDpCYEHocrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332509;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zCH+4ZvRioePxm636LbiXNLpmW7e46qLdK0txCvtITo=;
	b=EqJLRuZIuMM/j++1QFNCsfk6KTTC7KbEJX8Iv0NCK+GyF6qnfd2N/xl3bGwAoaG+m0oQ
	 ndZi3hzEvcn8778FHnGjD0vOWgQQE6w0QRgG7ijgYjDmhUPNv3W+Xv4HSSAohUT8PdntI
	 JGdIvqRjO2K/Jpcui5+zUo2Dhq/Xb766RJxvJ5E0b5wuvnIzoSec0CPtmk+pEw+4Eu2xC
	 Bs9GkCfrrtbLmIUDlLNUpGRbMHCNLUikrFMJtMNVKWleXjcw64hyn4kqbpzCyqSxHHGaM
	 iXjU5daCO8O6MEf3K+dv4kAXqM3hZE/iO/FBvncLFaOIdUwiWbZ3HkuZjaZKM7T5U1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=zoAEGSKf;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 546D0606A31A
	for <ntfs3@lists.linux.dev>; Sun, 27 Dec 2026 00:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=zoAEGSKf
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C13C8C9313; Sun, 27 Dec 2026 09:48:26 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798332506;
	bh=zCH+4ZvRioePxm636LbiXNLpmW7e46qLdK0txCvtITo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=zoAEGSKfIYYIzNRtEBCF4hS6VeIhplm6HNcSptQdEylc/m/FK4HmdipDXlpR5WcA3
	 D09oAbTeMC9cOuE+wtwC9Q347OOunpHs1hrHS5HyjqHUOI6FZlltl3UJFPu1FjSL9m
	 7xmoTRXLcpvzHE1T9MBG7K8mYwGm4H4cmF4R4MhbBoc4WAd+r2eL4Cf8xXvxDa6I/8
	 SXxnZImnmKyMvD4pLa9YyZ71lbLPwKfPoaoEUiKTeR5WM+LfJEplvN4ojfg4pRh36x
	 uhK6O/K3hBD8SRsAsvklhC21EjMn/VnwAnBcsmE0gtKsDsTY0FdvUae6dORg/P3fjz
	 1fcJt//2BMYmg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Richard Varone <rich.varone271@gmail.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH 5/5] fs/ntfs3: write the MFT record when a named stream changes
Message-ID: <20261227-ntfs3-ads-re-varone-2@snowrabbit.org>
Date: Sun, 27 Dec 2026 09:48:25 +0900
In-Reply-To: <20261225220909.480334-1-rich.varone271@gmail.com>
References: <20261223111144.998658-1-rich.varone271@gmail.com> <20261223111144.998658-6-rich.varone271@gmail.com> <20261224-ntfs3-ads-re-varone@snowrabbit.org> <20261225220909.480334-1-rich.varone271@gmail.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi Richard,

Thank you for running all these cases. For the old data I had only tried
the one in my mail, so I missed the others.

Yes, please add the Suggested-by.

I will be glad to run my test on version 2, too.

Thanks,
Showta
