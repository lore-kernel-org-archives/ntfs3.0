Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113568;
	b=3d+/E2peshhZQuL9vWwpZbHxvK1Lr5J7hadjFxOi3V3O2geGg6K+/xwWKO/VUNSMNd7C
	 YPCBbqFa4Q+eT10NgrDmyWtNbDC1nW+u1/erPYd+ZyvvVph+IBc0y+KL2ue8Gk0/zRHGd
	 E95Yi9tDFsg5ZfioeR6gWK+24YEgcDOaSaVzGy/p4FIhqURofBo+fQHXAQ5gNfxPvX/Hm
	 atAaNUwFTCKLZsmY/jAAHJWf0XldxAg9JvwabNCX+ECaoVfjx3FG0APe2HYDnMwmfa+TI
	 yQvU1o9/YPGz5sL0HfytXuU9Sy2HGBmzrvO6lM5D5DyaVr4nK2b+enY8YdRT6jDAOgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113568;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3/1fRb7CVlEhL5WDEoqNrMjpwzyb3cht0rr/xTj/HGc=;
	b=KlSqU1SYY1u4hXmZqZGeUEmts7aKr1nvqXr3dTA8OXfM5gAX/dRp+Ta7kQAvpwah6DC0
	 oWC7bc9BnMhZ48u0Hl3CDPYD6Ig6j0qU53Oo56q+UVm9urro2jYU2gyExSy6+IuQePFam
	 lwfcK5SC1vFW4Y/UEpGO2pytpzb9zYMdIoDCTlwWtEAh0dWp6+RcTgzF4/jIaseHR1+oS
	 lbcNyPQWlK7MYpPh2UQewjhq9wfnr7NjiZnflfZSsHn4DqrTQ2kq8hgWe/5uy36f/SI9x
	 x1iJNNy+ukX2IDKNr+vwW7FP2yD9CbqLJ7TDrxeFqtSyRyfzTnXEgi3HbL+9MOIUDsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="TBTWenQ/";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BDD3606A327
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 11:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BDD3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=TBTWenQ/
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 0FFA6C935A; Thu, 24 Dec 2026 20:59:26 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798113566;
	bh=3/1fRb7CVlEhL5WDEoqNrMjpwzyb3cht0rr/xTj/HGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TBTWenQ/QLdRQ5pNjbvPyrzYpsWSOJTiWAXWuXAskIMtMP8XEBmMHqBSaabuKkHRM
	 4wuHW2vA+RkXV3tpYCLZO5yuiWtsz++370KxwS3yhvMFTCdjLghC9uVrwC/XRukpLH
	 cXhcXPHAIIFbO0u1nM8JDET1/pZXDSIGV7nvcp3oh23/6j50aX2wugV4dz85Zxvo1d
	 Rb5gFUwmBZXgOXPvcm2TZgxrK8RmCNyyuX6svUJT5jgcpIWyDFKR5jp4iJSX6kGUvk
	 8QyqMYCGy8CiPcJtUS1QQdsdR0six8RXNMR9c92aDvrK+l5i7vLeOnjIqD9S1D8yWr
	 BymCsqKyq4oIA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: FantasyKX <fantasykx10@gmail.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
    Richard Varone <rich.varone271@gmail.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH v2 2/2] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Date: Thu, 24 Dec 2026 20:59:24 +0900
Message-ID: <20261224-ntfs3-03-re-fantasykx@snowrabbit.org>
In-Reply-To: <8d5d1997-17ed-4a21-87ce-df5f1f9f9bc0@gmail.com>
References: <20261223-ntfs3-03-0-v2@snowrabbit.org> <20261223-ntfs3-03-2-v2@snowrabbit.org> <8d5d1997-17ed-4a21-87ce-df5f1f9f9bc0@gmail.com>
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

Hi FantasyKX,

Thank you for the report, and for saving the records before the repair.
I had only seen this in my own tests, so it helps to know that it
happens in normal use, and that it can end with a volume that does not
mount.

Your three records have the same state: evcn is -1, the sizes are zero,
and the old run is still there. The patch clears that run when the file
is truncated. It does not repair files that are already in this state,
so chkdsk was the right way for those.

What you posted shows it well, so I do not need the full dumps.

Showta
