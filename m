Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120249;
	b=gXOTGwsXn1nQ5U3OtImtDSwzWdFGPdUxX3mdjGDWBpWjqrh37ZHS3+TjKtqTz7jhVr+N
	 An7n0GaNIdCwwuBCE1FlXYZn7Y7Tryememp0WyrAJ/LBSIS9dWLtjlvEga+v+Px+FSWnk
	 La2vd+p40fsOd06lPEPrPol2s9dNc5COON0NRa98Sgrh01Vz2m1Afy3a9qcc9RCFEwJux
	 pkSss0yeCNdGNAsmW/FsY/MkVQzNkhWRl8Nk5YVCJNdhblr8nF9/BxeDPJZuLy3twUmdL
	 GnAd6ZY5EzxCg5M04d/1sMIbk2z6HzJMfKw4ONcZk1ns8YTgeAhuAe+yx/fgF+TaCCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120249;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=fhS744cNu2vnobng8GBsVtytcqOhMlk6C/W/D6IHlsU=;
	b=qDEMMrD9XIJ/YCFsEPHo6xp8ERtYs4buYv2XkPmJwR4ux2gB8gfvRj8Z2D33TbMuY+L5
	 5a4G0JDpcrQ5Q44BRlKSHjJuMGrmCdefa9rZTsEEkx8OrZJej+jasguuEvCn+QF9qeXlW
	 hTBfR0ZilOeRZFfvQWwdYeCF38H2KddMknaY4H1Om41VPKHAg9HxXUAlfhJqOcK0mI2Cz
	 URkJVwcKcYGzvNFadl+3EKBtSwE4S0Cs3feWd6o8WbJ2PQycaI67gnvsYIFItC0ECDuFS
	 4ic0i9RMlzCFeI8GQAWTjoCPJGtI2t0Q9RAPTEmZcOZ37pbtcNz5LjijQ5myeH/rBFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=CshouVe3;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2896606A31F
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 13:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2896606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=CshouVe3
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 66A661D06;
	Thu, 24 Dec 2026 13:51:22 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=CshouVe3;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 1194F2182;
	Thu, 24 Dec 2026 13:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798120246;
	bh=fhS744cNu2vnobng8GBsVtytcqOhMlk6C/W/D6IHlsU=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=CshouVe3ZErItS/aAeuTNc3PYrMQDtreTCBspYSW4++Ypdb4fC2XmI2FGA1msyjfN
	 wQNNPxfAvGOK6g+DVQr1IyRw9fuiZTYTQyZ6zEboBSAL5HdETU7qC0budeXgq9mebQ
	 nalTQKg4S2v7drL5SIjWlHFY8IpNnYmslw8sO+m8=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:50:45 +0300
Message-ID: <005537ce-55d9-497a-a80c-59242243b000@paragon-software.com>
Date: Thu, 24 Dec 2026 14:50:43 +0100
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
Subject: Re: [PATCH] fs/ntfs3: reject overflowing replay bitmap ranges
To: sungbyeongchan <tjdqudcks0424@naver.com>
CC: <ntfs3@lists.linux.dev>, <linux-kernel@vger.kernel.org>
References: <20261004123637.587015-1-tjdqudcks0424@naver.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20261004123637.587015-1-tjdqudcks0424@naver.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 10/4/26 14:36, sungbyeongchan wrote:

> The BITMAP_RANGE bounds checks perform off + 7 and off + bits + 7 in
> u32.  Crafted journal values can wrap both checks and make the bitmap
> helper perform a word-sized read-modify-write outside the replay buffer.
>
> Check every addition before byte rounding for both set and clear actions.
>
> Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
> Signed-off-by: sungbyeongchan <tjdqudcks0424@naver.com>
> ---
>   fs/ntfs3/fslog.c | 12 ++++++++----
>   1 file changed, 8 insertions(+), 4 deletions(-)
>
> diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
> index ed50c1d0c23e..38873c02d30d 100644
> --- a/fs/ntfs3/fslog.c
> +++ b/fs/ntfs3/fslog.c
> @@ -3746,8 +3746,10 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
>                  off = le32_to_cpu(((struct BITMAP_RANGE *)data)->bitmap_off);
>                  bits = le32_to_cpu(((struct BITMAP_RANGE *)data)->bits);
>
> -               if (cbo + (off + 7) / 8 > lco ||
> -                   cbo + ((off + bits + 7) / 8) > lco) {
> +               if (check_add_overflow(off, 7u, &nsize) ||
> +                   check_add_overflow(off, bits, &t32) ||
> +                   check_add_overflow(t32, 7u, &t32) ||
> +                   cbo + nsize / 8 > lco || cbo + t32 / 8 > lco) {
>                          goto dirty_vol;
>                  }
>
> @@ -3759,8 +3761,10 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
>                  off = le32_to_cpu(((struct BITMAP_RANGE *)data)->bitmap_off);
>                  bits = le32_to_cpu(((struct BITMAP_RANGE *)data)->bits);
>
> -               if (cbo + (off + 7) / 8 > lco ||
> -                   cbo + ((off + bits + 7) / 8) > lco) {
> +               if (check_add_overflow(off, 7u, &nsize) ||
> +                   check_add_overflow(off, bits, &t32) ||
> +                   check_add_overflow(t32, 7u, &t32) ||
> +                   cbo + nsize / 8 > lco || cbo + t32 / 8 > lco) {
>                          goto dirty_vol;
>                  }
>
> --
> 2.43.0

Hello,

Your patch is applied, thanks.

Regards,
Konstantin

