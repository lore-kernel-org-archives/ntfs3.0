Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332603;
	b=hnWlscZyYMuM7oezow4a5wXS4HwhlVqZ9ZUxiIJBZ6/fSZBGXVdwlRfOL6WDwFNmID6y
	 Oy/SiNrauhP5sBi40TGkr9l4HwKmXtunX2o0d0hUrrueFpulG0dZTqhb4BVevL/AdsX36
	 ZI0jn57GdmCU1ez0oM3sEN6+H8lWKg+isWmu+jbWLuIquSCGKzGghrdB9xkcUsu4NsUUK
	 KTLbQKonNGRX5n8JHWA937Jkg53wFXdBZByqMEl6m3Svi6icex/cl32piZe0EV6RZkObq
	 KFSPUjvLLPJaZor2we64WytN/IbD27mfRthwHutNJ/M5DVmID4Fm+FgrscJPp/PzFAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CPSENe0kPyHBnx+3PVVEJVGHGil9wnVQ+V1eERCLWW8=;
	b=BM8Jy4NA8dXxJgPte2cA3fu22HIUfvxtGtCT5VebWqJe4I8DxwYBrwXzOzlB4pA3nJlE
	 LVtW/QzKf0woU47j545zfOSHyttbgDfmOaF0Dyib4JlqOKajBi70aUc75+yrjZ5Hqprty
	 CPcy/qumdx+Yuy9xt5Kbp6OUNR8aa4sIC0L08dUcjDP7fZZ/1pwgIznc9c5rdhVGDyzhM
	 rhebyNDj3PbgZar1bnYknZs3rZYaYoAwZV9jUZ671ez/hMmenCqSlDl4mORItvmwKbkEA
	 1HdOwrcqgLFCgnCJ+jmfuUQqCbKTKWg8WJaw/ExaUadQpjblPxpUu6ANGXnkdF3HuXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyvFJv0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BEA606A31A
	for <ntfs3@lists.linux.dev>; Sun, 27 Dec 2026 00:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyvFJv0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB8F1F000D9;
	Sun, 27 Dec 2026 00:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332603;
	bh=CPSENe0kPyHBnx+3PVVEJVGHGil9wnVQ+V1eERCLWW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GyvFJv0ZO2BSNr7DDDjPSz6pFKPRKi6lFdlN4vMKT3DXcjFWweF3YQWcZ9BWBENd9
	 6X8h60b6kQ53vkiI+xKsY45/fQjQmRg/jwjHewMQCCeY0Ec24CNNZ+4TJM8cQo2LeY
	 WT7jmfye+PI0fpQHKoLPxq+wJjEB5o1V6WnB5/YMB+feLQoQEzm9hzC+w2cfy2oDQM
	 tAFadQrDn5rDY5u4ZsEkLV9VtOKbeDcl/0X4g52IGAfip2c9IbAddfxSff4zFQ9RPG
	 rxWAGEgALCmLac1V0kAiY1r620C3uDNlK0aY0R8ZzXd/7WJluycecN3Qqck8v42O1Q
	 ucBKWJBAUF9RA==
From: Sasha Levin <sashal@kernel.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Ziheng Zhang <zyhengzhang@gmail.com>,
	Ziheng Zhang <zyhengzhang@tencent.com>,
	ntfs3@lists.linux.dev,
	Pavel Zun <pavel.zun@gmail.com>
Subject: Re: [PATCH] fs/ntfs3: do not retake the MFT bitmap lock while extending $MFT
Date: Sat, 26 Dec 2026 19:50:01 -0500
Message-ID: <20261227005001.3107404-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224022712.3568923-1-zyhengzhang@gmail.com>
References: <20261216155352.896326-1-sashal@kernel.org> <20261224022712.3568923-1-zyhengzhang@gmail.com>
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

On Thu, Dec 24, 2026 at 10:26:42AM +0800, Ziheng Zhang wrote:
> I have posted a separate series [2] protecting non-directory base NTFS
> system files as immutable and addressing the nested run_lock recursion
> (along with reservation zone replenishment and dead-code cleanup).  It
> overlaps with your bitmap locking patch in ntfs_look_free_mft() and
> struct ntfs_sb_info.
>
> Would you prefer that I rebase the series on top of your bitmap locking
> patch?

Konstantin, I think this one is yours to decide. How do you want to
take these?

The two don't replace each other. My patch fixes the bitmap lock
recursion, and Ziheng's series fixes the run_lock one and makes the
system files immutable. With only his four patches applied I still hit
the hang that mine fixes.

I'm fine either way: you take mine and Ziheng rebases on top, or he
carries it at the start of his series. His 2/4 and 4/4 don't apply to
your current master, so a respin is needed in both cases.

-- 
Thanks,
Sasha
