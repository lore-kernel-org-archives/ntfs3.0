Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288276;
	b=YLt472bKAmxb4AgEd8MxRdA1X3Yf+zS4r6WAX0ZztgZvsz6WJkax4qrzLY25OUiK+Z++
	 0Z3SF4DBftN6R93R1BAuqOcMY76+cYKah+R4XD5nVrkLYBO9MBqxi682RoY/sadwtdoBm
	 ysIALZIAwTYsxp+qwv1jMAibkza4rlVL3Cv+6ts/PhccrRyOJKmycX2qLTERQqA8GSzrR
	 60PDH4Snh382s6J8NJJAw9ceWoEDa7GmDzywC2n32m27bdyk1wdJ7K/fIka9o5kp2EJs/
	 ZRsjZRI64cSVWWD/CjH91m/R9j5c0vtFLRKPc7YQx6oHIlVSCt+t4AoNfD1ccVhSO3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xowFsz7a7yHw5ii7TkeNEgJ3AhvIR1YVOkrjHgWdcCQ=;
	b=vMydjULQV1mzk20bX0Z+geW35S8tmisNf5EdoJ4yb+r90y7ZuxqB7cXumj+S+tZbb7Gb
	 6RgXm7TQaykljDYEL1DTSwAqTwP9qzY04zehBjJ5DSfQ+5hYFFbyCxUNpN/bb31dF5+H7
	 0blsnizshf1E9PNRDh8RTDK7ft84mK/gzPlDsIv4gk22Vmx5HMBvNwPgler1tdECS4D6T
	 lV9eTVr6mKYZkc+PoDKqUCVt3fPJ0/ToyBLrrJUNHN3h4FfmbKfstwwmjhPfpbf2f3VNY
	 VStB0mEgFd5JCeVUqXd3LJELw/BZeVfyelqi1j5wExVAViCmJfjPbqkEOgPlN64NdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJpxZnuC;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AD9606A31D
	for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 22:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJpxZnuC
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-53644b28706so452351cf.3
        for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 14:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797288275; x=1797893075; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xowFsz7a7yHw5ii7TkeNEgJ3AhvIR1YVOkrjHgWdcCQ=;
        b=jJpxZnuCvO1NryzLlB4T+7JDDTvfK5LStKD+/QMEEzMGWN31aCKapjQmxUvo4zV9j5
         s/W3SHmf7yj0opQSIQ2cLGp+uVhVct66Ck8DehuD/K8hS4yBCyBtNbDZWexaXdigQsWi
         NQ2RarNVJM63SjQUJNdW0sD4ZtgQiF65maKsNS8jGYj/aaJIa74Zb7sOQy2J4yTqzPyF
         xibaE4QZEq5hlLofdtLhxgoprY6rrgV9Rt3iwNLVkm2BGcm2pMCkEritqZ3/ujV3eGlq
         AG6nsF/XSKCS43ox/AllGfVwrU2T6elh4RPR66qNPcV9L9QtEGlGamIUOgZsInq5fbnP
         zJgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288275; x=1797893075;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xowFsz7a7yHw5ii7TkeNEgJ3AhvIR1YVOkrjHgWdcCQ=;
        b=RzXAY6BVL1iC6qldfRa6S22z6Pyc6yTH+lDhJxAKCBijTeT629a4jOmJFw5bUKhXMi
         GYYe1qVukiMiC6ax+9cUYYkKOPoOS3C8Pe/wuqnupU+mzHb3r0JpDXCPt/104zVqgWCF
         Vs2zsmTW0iEmqb5vp+h+AicOPRFDARsV9X6nZrXtdWOVbFAjjQt50SiyPIXrPNNnJt1S
         zpHmbw1WIijZrlk2RKmdD7W3Don1RU3P/GYp3OyWyL6ewvZLCc5k+bS4D11wG73VvRd+
         dFxCo6JfradYYDdqmqCdoBaPsXAxjHPI+jo0QS6bRr3JGp0SiycXNxPXMvyc3jRU5Dih
         0dVg==
X-Forwarded-Encrypted: i=1; AL+hErFUTAOMV1ee2BQuNQZUjfF9BWn/xjJCLfXnCvUzalCR5jiUlhySutnOGUfM5V5JbyYtJCYGlg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8ZT/UzSRu2Lq2rzBaVQktKX87je+x+WI9lppAiMbNuhE2HTP24
	AoARd5zRICO0AbKkQj3HoA4G3GRpfd8uEDSLHO1/YMiRhNs9xlmPrUxW
X-Gm-Gg: AZFdTZcopsPa8J3hXkucTaeZszZ0/WVIbaNZFz1Z4WygMVleEXKM6hbMde9D06fsHaB
	qE/PDPnctcdTMfYtX7AjkeXhLp86Z6xxkHqfY4MmqGSheVUa4okx4/t2p7sYQxI1Hz5zsaIJWem
	6WKQZkrsxQhygY9zttozwkmCmIl2rugDgjLY0ym+Va/cvuwPU6qXDzL6e8Rel907Vw+EU2fGPWm
	9g+xV7k5D44noSiIe++z9Nn7F8aF4YZQd7RN/YopjDYV5XOTluBmlkMPVMRI15UqzBpVYhFZCb0
	NnUob1VT2msEa4ANEMo/6PurUsGHskr0qHFPwGqDpHqm0hb3aE1Zn7sF8xlVfyEHT90kfNbda0S
	pLCpMTCyDyZUjE32Hufg3AblxWpDffxNuEguuZcaCRrWtJSLSmM7bcK2ltqQ2qhcAUVzSu8pVqs
	cdJCq3ADawWpvOBq/CG35bplVHcacnD2bKLF6DtXdb1no27JmjQEBKSy2oEF4rQgkolfCYuLYxP
	8AdOkzUkZdfxVlv9Yy5idvbq5ToqqITWYc2XC0gflwsalsKQx+GtNR/WqN0v5XQqctXTRjMqLTO
	Jn82ubWYlRyfVK9kotKxWOQb0p/uRJLj11Q=
X-Received: by 2002:a05:622a:4c05:b0:560:27de:3127 with SMTP id d75a77b69052e-5602fe01c81mr9867161cf.48.1797288274815;
        Mon, 14 Dec 2026 14:44:34 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-56030f5750bsm956101cf.4.2026.12.14.14.44.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:44:34 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>,
 <ntfs3@lists.linux.dev>
Cc: <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] fs/ntfs3: fix mmap i_valid and holes in page_mkwrite
Date: Mon, 14 Dec 2026 16:05:45 -0500
Message-ID: <20261214210545.49f5bc3674d44cd1@gmail.com>
In-Reply-To: <20261212220135.fadc1909921cf95e@gmail.com>
References: <20261212220135.fadc1909921cf95e@gmail.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1 has a bug of its own that can lose data, so it shouldn't be applied
as is. Without v1, both original bugs remain.

In patch 1/2, ntfs_page_mkwrite() calls ntfs_extend_initialized_size()
without holding inode_lock. On error, it can roll ni->i_valid back
past a concurrent write(). The written data is then lost after remount.

On linux-ntfs3 6ad211033e3e with Mostafa Amin's v2, I saw data loss
in 25 of 32 kill tests with this series and 0 of 32 without it.

The original bugs: munmap() after growing a mapped file can expose
stale disk blocks, and writes through a mapping made writable with
mprotect() can be lost.

I don't have a small v2. Taking inode_lock in page_mkwrite() risks
reversing the lock order with mmap_lock. When I tried a trylock
instead, an O_DIRECT read hung.

I'm happy to share a minimal reproducer privately with maintainers.

Peter
