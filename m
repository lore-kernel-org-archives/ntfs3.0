Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120072;
	b=fwo8TH4FOkm1Gwcg/kHvjqvdGJs9hssrLds0OA2MtH3oVbTMTWhb2x6ter5D40/EjMI9
	 /bq3nVvZnp/eiRc3JwgUaEd3EMBVLR9VYhSc7u3vq2FjRdO7zikTi+qcVks2BGc2i+8UX
	 0giMYEXdsL5eNp4w40D1ynYbwiBOdgpDxtTvfJ63fq4ZCT3Ei5Xj15FgjhWycaVaCZmTA
	 FuGZsjr+yTZ4DqtF103lQEVzzinydZjPl09uLWOe1xwb3E0xWO3PaFP0FZJiVK06dGQwT
	 KwWE/1jebeQHfELIxRQEJ/ofMUgf4bvS7Ithy9wXL3vk3ewMJ+LQYObneu5YfnjKUcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120072;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=WV/O392EWeto4QowyP1fFGJRc8/fawK5WVLOPHuM/1o=;
	b=lsruZEvjH3GYH4Gh1+iLyLRNvmc8yZu9i2s9/wLgiU8Xo0NzdNz7mRu+rdxqLEumsoUe
	 Bo6r1C//2nUa0u7JajnPvNsg68KdvhseoOOiV3d1edjuydffCn0FPrBUSmu6/YPjvMMay
	 UTyt/ZvtBi/ML+pvuuONzdYSFQyb7Pi9d3E3CXRxfi+EN8eOrO8PLBhVWa5gTKL+P3X3J
	 kb56QKUaeB0bfxPYJTm+L4hy+lNmIU1AewtCPKCxo7tOty/GIv5rjs7ggx9T//QW/VzQe
	 eRg4rT+gS0khlEtrteWmSKq3bMJa4byEw2Tr+ee7r8PKQzYRSImXwloUbSQK0+oJywA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=i99K+nCq;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAA5606A31F
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 13:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=i99K+nCq
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 875751D06;
	Thu, 24 Dec 2026 13:48:26 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=i99K+nCq;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 35D302182;
	Thu, 24 Dec 2026 13:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798120070;
	bh=WV/O392EWeto4QowyP1fFGJRc8/fawK5WVLOPHuM/1o=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=i99K+nCqXhQFhUVWqVNErfyBbfd3UWU+WOgIxt/LcrxbFFUNdS6oq+JL+p9PqmS5i
	 4sfDDRfiegTAbpdIwvTJApE7TZ1+enPUMe3zxsV1n1isj+QzwiED+cJqfAOW75EGI2
	 2Aa6lPVmbnU+Y73lZavAq9aDlDXS4ie0IQ3wRUXo=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:47:49 +0300
Message-ID: <455ab3e3-d9a9-4880-85c8-0398712641e1@paragon-software.com>
Date: Thu, 24 Dec 2026 14:47:47 +0100
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fs/ntfs3: disable the 'ads' mount option by default
To: Hungyu Lin <dennylin0707@gmail.com>
CC: <ntfs3@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	=?UTF-8?Q?Cl=C3=A9ment_Smagghe?= <cle.smagghe@gmail.com>
References: <20261115103845.56074-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20261115103845.56074-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 11/15/26 11:38, Hungyu Lin wrote:

> Since commit be310476e886 ("fs/ntfs3: Add basic support for alternative
> data streams") the 'ads' mount option is enabled by default, and
> ntfs_nls_to_utf16() treats a ':' inside a name as the start of a stream
> name. Existing files and directories whose names contain ':' are still
> listed by readdir but can no longer be looked up, and such names can no
> longer be created.
>
> Make 'ads' opt-in, so that volumes mounted without it behave as before.
>
> Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
> Reported-by: Clément Smagghe <cle.smagghe@gmail.com>
> Closes: https://lore.kernel.org/all/CAJ6F8CFgkgksyk6YM3NdMkQNhSFWV4depC4c-mHvpDHpnjhM-Q@mail.gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>   fs/ntfs3/super.c | 1 -
>   1 file changed, 1 deletion(-)
>
> diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
> index 29aabdc8a801..0c317cda836b 100644
> --- a/fs/ntfs3/super.c
> +++ b/fs/ntfs3/super.c
> @@ -1949,7 +1949,6 @@ static int ntfs_init_fs_context(struct fs_context *fc)
>   	opts->fs_gid = current_gid();
>   	opts->fs_fmask_inv = opts->fs_dmask_inv = ~current_umask();
>   	opts->prealloc = 1;
> -	opts->ads = 1;
>   	opts->ugm = 1;
>   
>   #ifdef CONFIG_NTFS3_FS_POSIX_ACL

Hello,

Your patch is applied, thank you.

Regards,
Konstantin

