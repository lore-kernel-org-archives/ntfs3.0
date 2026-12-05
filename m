Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469539;
	b=27fmbcczTY2088mHBZ44lLLxK9grlWNqUU7Oiv+WIFlY9XImHsj/0hfWI3H+oFFBvzR4
	 yAob3a8jiqPc/Ia44KfFo8VZSa3xJjAimD2K+wfkwfcuM48t3kzeyozX/5BRHhrjPkcsm
	 K+RYgqbfy1JqIM7LLC7MQMtHUw/r/BmDySh3FNIDW68o0v6Up96kAAPYgPEI4aRm4Xx7y
	 Ap/29ui5aDsQjlP+pnyKE5sADC6RtN3TZZPOi0MDmZsNV5sVRhojFaXWnghz99X/eVmqA
	 JVCDew28/C9vThhlnKm1XYw1cnYVqYtcrRPhbBpr62ySk5Wlv4qkQCI+Dd4eu0feCVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QNuzLu02EMw3c4wQHpiMWQu0tpSIoeou+uM+QI+2NMM=;
	b=wuMLIV3GYxq3JPtgHrqnst50qia+g9fiD0YjnshwnbTEdoQbErboGIMANB8prdhj6VIW
	 MmMSJlcV21xWcjJhyRJYqQs94xA+wVupxDY8rP0dO7oBUgoG2Husrfj97qBITfE3Udeft
	 XyXvUBUXTQvu2hlErNFdPOcNkGWOdxjHMRxuhtzhO/Aw6pf7RkydqVky/UlbdtYrHdgac
	 q7p6FCbw3CY+joUotTNZ9IXOJ2RX15SlxUzcS9Sgq3azAmQ+zaKanfgZKUYuD0EMc7uj9
	 bt/GgU1w2mpcPuHKSU7ICR32UXXOgGDEt1ZJGQTo5h5gkfTRcb9uK5CAxJvj+h+z/Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yd1LPxfm;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDE5606A322
	for <ntfs3@lists.linux.dev>; Sat,  5 Dec 2026 11:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDE5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yd1LPxfm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4024383eec.0
        for <ntfs3@lists.linux.dev>; Sat, 05 Dec 2026 03:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469538; x=1797074338; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNuzLu02EMw3c4wQHpiMWQu0tpSIoeou+uM+QI+2NMM=;
        b=yd1LPxfmkp0v+gOyS7vWdJ9xgcdxzELtT/ReqZ0GkiKIX8DYPqNzysMlLLtQM7WcSp
         Kr64a88MWjTcgANgJa0/8pgtAuK2PJncBIcBVxiFLJhM9Ctm1Wgfn+1QBXPAdkRhId80
         DgVPw7n32RrFEKf6Ij5BGo8UqdCFvdZs9uPepwAJhlEMJIfvZ+UPGxVfpTXvVReqQtEU
         5zz5+YdlhK6Dv/co6M4CKuzBMuKVsIu1o8YViqqd8pHTV6anh0BheqsshrhRGLSTfa5T
         2yWCARn/sl6CpsePsYo6W08/xMFYQfnX27uW0I7Y8xdlE2LA2KwdmwDF9fkSVY2psyWa
         rYvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469538; x=1797074338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNuzLu02EMw3c4wQHpiMWQu0tpSIoeou+uM+QI+2NMM=;
        b=LQKmGr+scx7nnHYg7OPhhwNtcdFtL/E1tmfw4MMKlfHum03ReHS1ueJhiqQ26zLcTz
         iH0rpWhLsuL9Lb0vHNuDJWKvVX7UBhRl2upmG7kzGGxga+60Yne+Wy1MhQc7RYXqrRre
         0YNoKkA+dpmm8F9JZDQWTd66cAOz8T2VmWrYbPxr2rpX5s+IAhSfxYfvi7chPKc6NARv
         IckI8gYr6bJJepjIl+g/sc0FiczASSB0un2TS7GAEqS+9dZxlMFIBRtmf70vk2NIknS4
         7EDT0KrlCybmwFFewl7SGCgXJsA9Brs6x1s/oP/n4Dc3CYrdyf1oWsUnaDxzTC/yT/GP
         kIww==
X-Forwarded-Encrypted: i=1; AL+hErGd4WBi1yaYtNIBKwjyoPWAOPyfh9jNUqTr5sqJWxyn8rF0s7YVshFHp8T9aAaxaZwEezkFug==@lists.linux.dev
X-Gm-Message-State: AB4q+uGV6yT42XuABRbILCgq2FOSIxYLinQRMUvy+OIgE+spI/WQtEmv
	NydsZ4HOIbHX4AJqqLIpaZkjZfVW9GeqBhHhv2ADq9P/Z6jZoL4a+hjtcansyiTRovs=
X-Gm-Gg: AZFdTZctp8F2UcZTFiWDk0clqU04CGCVJqhyaxaZewFCxxsMM/lQlwHEpVytL9dStyq
	mMXvgExIe1lBr2cAlzVjDH0KhVnoFBRBHc4T6pD69Cqp7cWkFawCY67dZU19okbE70182XlU573
	jGpom6t4FZXOLekozRkERqgj7PXyXvA9J6Ki1ke6ETgC6J/EqxZOmlNPWT9C6UFxKWkXvU3TyTC
	U/T5XVfdANrFeQ7TWu84Nt2o+1lQaqbogTZXxlAkVB7qwZQhY/538Z8aRXHs1j+8ZLxLP1T0ay7
	XcHX8hnDM2OjrkMHICcumb8Yv6EBd1dHlNBqsJWB0LEL4BHtI0uI087GHGjTwlJti85ybtYKReB
	uZDmPaiQML+sN7b/4GI/R+zVMjbmrWvVhUZRKiBCTKdxLetX+ulw+O7ObmY+uwVBQ3Ssvx6xu5L
	HcpMTk5LYOReEOLXVk7uyq8jV809hZdHWzpzxOsNiaLQfCGAashdxGNrLOkK7D1/h5t4V21oYy8
	uIpQhp/nTv2rvqS1p0uW8GUYggDRsoetET5+UbIEiExYyVzdrhZzd4pwIQhNXEG/QSg7zNfnVwK
	Y1GzZGXIXgx8kWWUleXRYHapQFECKpRvmo3/0SPRyBfOpUHGkdMaQgURMydw
X-Received: by 2002:a05:7301:18a3:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38751fc8c73mr5322143eec.1.1796469538499;
        Sat, 05 Dec 2026 03:18:58 -0800 (PST)
Received: from bridge.. ([2804:14d:ba6b:8339:2f1e:1a08:a5a5:e2a8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm18148267eec.20.2026.12.05.03.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:18:58 -0800 (PST)
From: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
To: brauner@kernel.org,
	almaz.alexandrovich@paragon-software.com
Cc: 847807867@qq.com,
	ernest.borowski.git@proton.me,
	yun.zhou@windriver.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+5c0ed4f2974a8b100ed4@syzkaller.appspotmail.com,
	Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
Subject: Re: [PATCH v3] fs/ntfs3: fix double ni_unlock() in ntfs_readdir()
Date: Sat,  5 Dec 2026 08:18:33 -0300
Message-ID: <20261205111833.54526-1-christian.aurichzm@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
References: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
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

Shuai Liu wrote:
> v1 [1] and v2 [2] of this patch received no maintainer response while
> the bug kept crashing; re-sending unchanged as v3 on behalf of the
> original author, with the syzbot report tags added.

Thanks Shuai for resending, and Ernest for testing.

Christian, there's been no word from Konstantin on any version since
October, and this is a 7.4 regression that syzbot keeps hitting. Could
you take it through vfs.fixes?
