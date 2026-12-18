Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635794;
	b=rkck/2ZO0/GW+d57sBIlXJS0fOnUlLYEaS4pAf5N4ErpEHRW4VWu6SwNNdlJ/zUVgm3H
	 vuLg116cVHy8bK21LYkwQgVKtd1s9PdcqHtY7vsLE1F852TUHlntlAvuCuoD6OCdovxJK
	 X8oKC9Ox9z6Ygs1zlVU3+2/7p7VvuSjdyXACnK3bfmZJ1z3kWT0riypbtpk2XTHnVu39Q
	 GQ0GU80JWjhvODI5vs2RT2kEAppp4Wtc9qpl3crkqVgbi2R7HQyxOGQJ/TN0KAd0VG5GB
	 TcbJ3GuUt9R6KOVUEBKfUcREhB5G07EyUUmlUwJxxM9tOPUPfOLV7Z6ptxHdjmCyYWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
	b=aU8zfhWCGIshZyA/GK9GKfgABl0RL7DPA3dSj9BoHDPxE4OfjLf/PwUEyBt+1t1+flfz
	 nUh8ENgaGzaWgDj8aeN909K2XsEm+ittiVt7jpPG7D4febfmYdNDwNt4hR0v4W/1AwzyS
	 fTSzykzD0/LKy+48kEjbnspD/pvVis09tScRuWAg4wNTNQ3poi57e6cNBqvNR89GxgM6h
	 vneSVHjMXrX3Uuz03A4J6WaXizWxa+GJ+LaLDI0WHPnIav+3M3TpLjh2JhxuK0ziO75P7
	 qeo7q1A2RTZDplsu+B+v3UfIDq3iBGUKZqi9n7hJRh2YcDD5vveUtOgtnNGRgG4ourA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QCqxBDjg;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C84606A69C
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 23:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C84606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QCqxBDjg
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8dd58ed59so4093417b3.2
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 15:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797635793; x=1798240593; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
        b=QCqxBDjg+244XdEFGtl78xIYWKETdQ47V1AVtj65tSZ0afvFSirtL4TRnDklOlVJX+
         6NcQp6xYWJtvRbONQOe+bWLLw8/5IiyWifpesoi2U83Z/RtcRO8EQZuXMy6QAPmCftlq
         vRZWWVEXP6qmqx160+IKFRc3KgOfJE0ogAE2qdXeXS1dc5puVI2ErjiR3mzKYYFcXqW0
         lHp0tN2i3uBHXT0gnO620owQyv1Mw2N5Cs3/vtaJfU0nTfRqHtQrvY5diAHbhwFnxvDG
         Id8GxAxAY2OxtJeToglrcN40NEO+mrYCR6ux2rFGbw0fyQBl9resCQ/s6/xKe8GCFPJv
         n7BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635793; x=1798240593;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
        b=jKmRAsCjx5sh8MBMFV/waD1dPfleK2sqs2zJMH904+tmMNWT7ZOIoQMn++0TZN5fl1
         P58bsTLL96AXYLON4ijFVWjdZC7vNVwemb6f8kF5BME2yyC3DwOkZK2vYdzvLZIm6izE
         tUSTjt5+LXRmkgm0adrWn39+kcQhKjuRuHaYRl4nyndXnDGO/pfBVEQWil02SrTlc2u4
         XNa0eZFmbNBIIEQnwLbh9VCEEJlNXadt06ncM38PSDjOwnOgy6kz9D8r3KQK7BzgAELa
         /Q0Vl2AWbxtEykWOzuaONkUnn8ilQQwq+TAvb5qoWZpoRVm4Nl5P9vawF4LhE9cqS6Xr
         +X5g==
X-Forwarded-Encrypted: i=1; AL+hErGHmopMGf/Sgfr1nSyI7CWURUBS5C+Kk5JQKVkqXn/xDMwGo+Cc6HC5d21KzNHuQtdZ5jWYEQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHkMUgsQCHrgAXxf/rz/NO8m+WIA6M2oyS9BTbc3s222JffgJK1
	Of0tIRFxuHHIrd2RODCBxb/kjIzMDbDB6GY3V9B7S6Cem6aqteRTYliK30i3D2z1ON4=
X-Gm-Gg: AZFdTZcm3c0Iy/G1me49tU0JcYLnq/ozsNTIMv+ayOlQ4WDQGjhJ2YDWArIK4Qi6r2y
	ILs+qt68TYjh4e0izs4nA6P36WjQcZPuED+fl00Bjkv5/ZM4ktDZkUF2eiw7FkBg/pv5RMKm4k8
	k46CM/BQzotjGsKBAYtolicTEB7fLI5Fb8wdELYeaQgkZxOnVbH3hWKfxvuZx7xaJynk0+xXbAV
	KHdC+MNfW3ec2B+1Wp2tJp/uOVjhwd9GGlIAW4NwVjYKS/cLrLLn38J46MmMwD82d0r/tMkfq6S
	gkukcUGdWdmCCoOVQqBi1iMsm62JPs1Vpclp/INw6DOYRz/Vk7m7W5zf9DZ4gcyODHFPkgX8aE1
	suPxYVkCdpF7I7qMZ/kuv15IYeOZlNX0F0pXm1xbSX9+93s9YergrOrj4vckCeBbR9A2QJDbZhR
	/KdOIYb4D57y9bpo5kjwfZJdYUFlgAakLhe14338NzeO+NGPc/WFH+YbXvibsNCzbNFAm7HF2Ts
	7NNKOi5LSIaFV9ugD/xs1Q7ncoKLTNcHJupFWnRq4AMBN5RzT+IRLLreRxjly4s38nFPK8mBBhi
	teYvuUrzHVreq2xYIVELgIp34CJBzcRZXRtRngJ/qgE2Q6k1dCa2iTYAZMRm0YShxyseSBkucvV
	hgZ2oRTy5w2cZ7UlJfogCzk8Df5ZEgoAn8gGcGcvV1eRmOvrXatrTWQ9Q4iL/KUCbmHTQzrFU+P
	N7C3X3DUC+4ayOzFyAXh4DtprJ6F5+WYQv5eAr0r2nEYHXC5f97tII/AQf
X-Received: by 2002:a05:690c:6991:b0:8b5:ef4e:98b0 with SMTP id 00721157ae682-8b8e3440991mr687257b3.84.1797635792844;
        Fri, 18 Dec 2026 15:16:32 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm1391847b3.2.2026.12.18.15.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:16:32 -0800 (PST)
Message-ID: <2105b88987149626bb652e371e2ad4159ded562c.camel@dubeyko.com>
Subject: Re: [PATCH 07/11] hfsplus: report the direct I/O alignment
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Chung-Wei Lan <zwwe1f@gmail.com>, Christian Brauner
 <brauner@kernel.org>,  Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara
 <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, David
 Sterba <dsterba@suse.com>, Namjae Jeon <linkinjeon@kernel.org>, Sungjong
 Seo	 <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, OGAWA
 Hirofumi	 <hirofumi@mail.parknet.co.jp>, John Paul Adrian Glaubitz	
 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, Dave
 Kleikamp	 <shaggy@kernel.org>, Ryusuke Konishi <konishi.ryusuke@gmail.com>,
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 linux-fsdevel@vger.kernel.org, 	exfat@lists.linux.dev,
 linux-ext4@vger.kernel.org, 	jfs-discussion@lists.sourceforge.net,
 linux-nilfs@vger.kernel.org, 	ntfs3@lists.linux.dev,
 linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 15:16:29 -0800
In-Reply-To: <20261218101202.241119-8-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
	 <20261218101202.241119-8-zwwe1f@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-18 at 18:11 +0800, Chung-Wei Lan wrote:
> hfsplus does direct I/O with __blockdev_direct_IO() to the block
> device it
> is mounted on.=C2=A0 Report the alignment that needs with
> generic_fill_statx_dioalign(): the logical block size of the device,
> for
> memory and for file offsets.
>=20

The values are right. hfsplus_direct_IO() calls blockdev_direct_IO(),
which needs file offsets and memory aligned to the logical block size
of the device.

The same applies as for HFS: my iomap series converts HFS+ file I/O to
iomap_dio_rw() and removes ->direct_IO from hfsplus_aops. The helper
then reports the DMA alignment of the device for memory, which is what
iomap checks, so this patch keeps working without any change. It also
applies cleanly on top of the series.

> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
> ---
> =C2=A0fs/hfsplus/inode.c | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
> index aed0866499b2..13837b4cb7ef 100644
> --- a/fs/hfsplus/inode.c
> +++ b/fs/hfsplus/inode.c
> @@ -358,6 +358,7 @@ int hfsplus_getattr(const struct mnt_idmap
> *idmap, const struct path *path,
> =C2=A0				 STATX_ATTR_NODUMP;
> =C2=A0
> =C2=A0	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
> +	generic_fill_statx_dioalign(inode, stat, request_mask);
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0

Looks good.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
