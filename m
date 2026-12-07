Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614000;
	b=DP3Y5y7ysOzaKGfJAHWSFIBRH4kQADVk6Fbzqtz9HD8TtipiuYvYPo0r8VL6DxZNe3tc
	 YfTmU8lZGY5yQqT6XumESRh0LqXi/NjwElHMzfZRxv2MwJ/wUlmph0ORw5Srf87Mjdjb7
	 VbV++O0PD+Xxioq5+OuDSsTArJcCknZDiks0lGdH64RX2WCmzlYcENT2wj1MyFCM7w4Ag
	 IjX/3Wp0QeBfxw28+fhqSulHx5ZzJswjrVT1h4Lys2LikdWyT+GcXkAgxWeNuoI5U5go8
	 2GzpUtdbt780cj1V4GQ7B9W0WV6XHr7W3OG0j9820rDDPuL/uJD07M2E77bG61BHQyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RtKp0nSc32o8U/dUW4W1fOZY+w0jbI1yo1+po/TLSMg=;
	b=HtfZ8qO5+YsEg9Odnd8ERdCfsy8Vp1JLXgVDZdN3Quc3JkdbZL2GGnNzEEV6V6udVV6f
	 LWOj/zWqUL8PISkd/rHmZeUNQd4yd33Ydb+GZVF8mS+HUEDg6jcyPF8gGn2DVlw2JUlQZ
	 vbFJqEOzyp0YAxLL3TRgrEsiGJ4K9Ux+gICNyNslhCrrP0i7/Cqb1WQQeuC+Z/dJN/+s3
	 FRTkEYM97ep6yYxcEjIW9o/4biie2pnmBztALnq6PQwMapcXN8YDWjcDZ4QMAsm5fA3Zl
	 kY49dgetMOoSXWTKmHie55ZQ8RYcDCUz3WjNW3gOlcupxW+VLzZiaNm83cHgYUXk3VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=JKlMNiMe;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87A1606A322
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 03:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B87A1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=JKlMNiMe
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb61185057so15832675e9.1
        for <ntfs3@lists.linux.dev>; Sun, 06 Dec 2026 19:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796613998; x=1797218798; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RtKp0nSc32o8U/dUW4W1fOZY+w0jbI1yo1+po/TLSMg=;
        b=JKlMNiMeq+oPc5F2doj7KNM36AmtFAmtfQCi3GBhc04DwwIhT9gEVPDVeXjGzJKaGr
         nAy2XgIh5Wsqd7Exu/qdiaR1DK7QvQVbv4da81y2u0WutjVv6HyGtOIfO2mlFYg2nh56
         LikCuMP4oWe03hva/vgm9n3KNCNNuXnx42RM/lR/xW9LpgzWxU+HXOknsqdQqx4pbCsP
         okRxnTRDNkAoj365Lnyq8HZSQRZ1V7EegNMg5YU4h9oi432MWxEOeY7X7boULwKj/uht
         OEPcRjVKxlbDWGWOkhlM4VgFvE1NFyD7LbJgHaQZALmxkVo+5F91cfY8RVIfNtfiKZIj
         iyig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613998; x=1797218798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RtKp0nSc32o8U/dUW4W1fOZY+w0jbI1yo1+po/TLSMg=;
        b=toDk4RK/FHeCw/ClRAJoDQ0UwMN47jsuYAjdc/IB32x8J7pJ3bnOT/MVGIWn3wqFbI
         Lq5NdCZ8OJLmSNk4WZOYMXYoom2zdBonNcbiumOg8SjQjezJ4g83BGF2a6R0RCQ1KStl
         PieoPZKH6UZshz3LBJUIzJOQZltPjrSEzKHb7VB9FLq648HMul6AZYq5tJoof3e9W2qC
         NPzF3Ic/A++E2C/Y1qucPk5IAdaiG1g3MruBN55/mcEfK5u9ydmrNDdOo8tnnsg5TfOI
         lN9AS8mWCXifViq1UKdOtxHYq3EaWYXR0CvL94o+ou7qYrTNBh9gC+WEJnzovKXc9Uhd
         /HDg==
X-Gm-Message-State: APuU4Z80Io/xz6OwwSd6kPL5yh0b/0ab684HMDpqgn9g2D0MN0RmBuTe
	bYuYSOQhbmAcNmgS3Cb0gWAUlV12w7u7+51Rp3QQXncSOAqgc935eoBBSCZQgjov0MI=
X-Gm-Gg: AZFdTZeRrDJ5ltDGTr8O6ExQhb52vyrfyafQfrC+rAxA7AvYHDQpzHXHi4eeJPXLxz0
	YH3RO0jg+kq6ec0mV7XcfymL3G1NuJ7gxIkqaCuUCe5Bp8tc2+S0utNopWWiOdGkMM/XYzqPGDu
	BLw15xtYV489dENhxtOa7HClmwvsw6+kEJRfMuxukppZfZErduyteucSmVq1/hxxu4xPJpK2g8f
	o0yvsDtL7juvZDh1DQBWC3V55BRuKEuR6PqX7+Vg1UGtT9udzSG9rPJRmin3HMw8ABCmVq1udDw
	bmZ2cDkaAwF7uUxemO94Du//qovH6gpH2LZeQvlZT5qb2azB5T+FPWUKQU0MmEQDm6PgGcWKHEj
	i1gFmMmofcsC0s93iS7zW9AkTaPIoaX08gxGu8ppDp9AE0pHKcQZMqfqcaS5KKy7k8165PtkAhl
	qAec32oT0oGwXRPYhQb4Esf+CHF+pSBIKG8vLS1v5o47cdnZ2Ih4zqM0qRqKIQA+TEG4CUHEfgQ
	kcD8dypzow3UIiXtmrx+IlG9UqoGg/1vzfEiTsdnAGv+Z+A8/WEUucmG8Fx8cm+rVxs0aKwbGMZ
	HKZJDTpK2oeXB9an6xcCslYP
X-Received: by 2002:a05:600c:5027:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bbeb8be480mr191259895e9.20.1796613998290;
        Sun, 06 Dec 2026 19:26:38 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm22184819f8f.10.2026.12.06.19.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:37 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <amisiurov@cloudlinux.com>
Subject: [PATCH 0/2] fs/ntfs3: check the next index entry header before reading it
Date: Mon,  7 Dec 2026 04:26:22 +0100
Message-ID: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
X-Mailer: git-send-email 2.43.7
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

Both index entry validators in ntfs3 advance to the next entry and read
its header before checking that the header fits inside hdr->used. A
crafted index where a non-last entry ends exactly at the end of the
buffer makes them read past it.

Patch 1 fixes index_hdr_check(), where the walk was added by
98d6e5d9dc1d. Patch 2 fixes the same gap in check_index_header() in
fslog.c, which has been there since the journal code was added. They
are split because they apply to different stable ranges.

Andrey Misiurov (2):
  fs/ntfs3: check the next index entry header before reading it
  fs/ntfs3: check the next index entry header in check_index_header()

 fs/ntfs3/fslog.c | 2 ++
 fs/ntfs3/index.c | 3 +++
 2 files changed, 5 insertions(+)

-- 
2.43.7

