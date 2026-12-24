Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119883;
	b=2ZZBMyafmMaBI2qJe9xyeKnWZKlbA3LoOJ7yx6shg4mh53rEuJmITgfiCsPUSJ1ECljy
	 lboEd0dWZfCyBKFAE4WEL3lFCU8MliPkv+1et+6mvP8X8CnTGtnBJU30hf1ePLIeQW8bh
	 dBe0RrB/qklEcVm+sZN3LLG9cPw1Lu/BU59Ofp3G6lJv/2TAkM3kzpt1vyJD2f4xtqjn9
	 XHW/EahnBNwpvIoPwF55JnnXh6xA2eSV3OR7IcxXS0pmBTEK/DdxI3wJxbinCuO7p9FrT
	 bWIW9vGGc/e0InB13H2VhaVIgj/BNGCxAZDdJs78zLuD087VXv9hE/WUIpSOXnWMixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119883;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=zPz6HehXItEbPwYxvgbpT5rkGUQVPmldmjys5nkp+n4=;
	b=S3z6QysvwAtXTZB7/GBKkQirA2i4V12ddwTCstzfKmlrPUzwsOP4VM82wOB/9ZfZuFuw
	 j+Qdwk20ztJDEcghXee2jhkXA6eaMGgZMfWyW6WFVyHF7Dww4eombdVxWGIyA0GgdTNcl
	 ijCND1x22RJqwPay5XAG54PsMS3z0AWMmliGZeXfBntnegizOrXFI/LFiPVqVg8zuVXtX
	 AWPiDPG4/9OHHAIw1FGuNuXuAvmBjNYePf2bv3+rfZCo4o1DVGfNGdT356JNZdPzsEex9
	 P6Wd/woDAcurn8G2xVCO4F7Sr8zue6tH8+IOJtSBZLk2qS4w45LyNidwXtgV0neZOQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=SjMpwKVb;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3E8606A31F
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 13:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=SjMpwKVb
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 43D9A1D06;
	Thu, 24 Dec 2026 13:45:17 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=SjMpwKVb;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id E1CD12182;
	Thu, 24 Dec 2026 13:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119880;
	bh=zPz6HehXItEbPwYxvgbpT5rkGUQVPmldmjys5nkp+n4=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=SjMpwKVbN9UkeLXjHx09zCsHTN2dgIZAG6HcmVb3EPDFw+hQWcQ9ywfWyXu77knc8
	 o+OTQNgOZ+qf/0QOItiviNsTT3TD65esyj4R1mrSZiILsZBSH7uoUI696F+/mT6bdd
	 hqqBiEgIYCj9aQ1wLC8fB12zfEFbDHSYt0acxkA4=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:44:39 +0300
Message-ID: <b92f8a2a-2954-40bb-a2f9-f9cf2f32d4f9@paragon-software.com>
Date: Thu, 24 Dec 2026 14:44:38 +0100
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
Subject: Re: [PATCH 3/3] fs/ntfs3: read DeleteIndexEntryAllocation entry size
 after validation
To: Mar Dominguez <mar@talkjune.com>, <ntfs3@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
References: <9ROauMEaWamI9pkChU3rnKhgV10ghDdQwDvE@talkjune.com>
 <uAPqNHSkRPp2oPkctZywgqO0ciCzxaZxUShu@talkjune.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <uAPqNHSkRPp2oPkctZywgqO0ciCzxaZxUShu@talkjune.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 12/7/26 07:29, Mar Dominguez wrote:

> DeleteIndexEntryAllocation reads e->size at ib + attr_off before
> check_index_buffer() and check_if_alloc_index() have validated
> attr_off.  attr_off comes from the log record, so the read can land up
> to 64 KiB past the index buffer that was read for the operation:
>
>    BUG: KASAN: slab-out-of-bounds in do_action.isra.0+0x7633/0x9a60
>    Read of size 2 at addr ffff888003dfb010 by task init/1
>    Call Trace:
>     do_action.isra.0+0x7633/0x9a60
>     log_replay+0xcf97/0xd9a0
>     ntfs_loadlog_and_replay+0x3f3/0x510
>     ntfs_fill_super+0x122f/0x45d0
>    The buggy address is located 16 bytes to the right of
>     allocated 4096-byte region [ffff888003dfa000, ffff888003dfb000)
>
> Read the size only after the entry has been validated, as
> DeleteIndexEntryRoot does.
>
> Found and written with an LLM coding assistant.
>
> Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mar Dominguez <mar@talkjune.com>
> ---
>   fs/ntfs3/fslog.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
> index f2859d0872..10ac25f840 100644
> --- a/fs/ntfs3/fslog.c
> +++ b/fs/ntfs3/fslog.c
> @@ -3773,7 +3773,6 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
>   		ib = Add2Ptr(buffer_le, roff);
>   		hdr = &ib->ihdr;
>   		e = Add2Ptr(ib, aoff);
> -		esize = le16_to_cpu(e->size);
>   
>   		if (is_baad(&ib->rhdr))
>   			goto dirty_vol;
> @@ -3785,6 +3784,7 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
>   			goto dirty_vol;
>   		}
>   
> +		esize = le16_to_cpu(e->size);
>   		e1 = Add2Ptr(e, esize);
>   		used = le32_to_cpu(hdr->used);
>   

Hello,

This patch (3/3) is applied, thanks. Other patches will be applied soon.

Regards,
Konstantin

