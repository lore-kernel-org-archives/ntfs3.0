Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120293;
	b=3noCw3/lg90WG7d6LnrGNqAncRc/V48S8USZTUiHRehfVq/NKkALpkzTHultNW/RcrcK
	 00jLgTchLBKyecD+xqdy5Fj+lXhtz1JUx1VN/Yk8AksQ1MxjeaMnhBpixgcV97sL85gpI
	 IPCXtVySUbou9wzHsX2zbuqTSWZmwBX4RHOYy9YJtIdzg0aapEThPqOjKNVWLyqaJ3RUO
	 RXJBOUnzQ+RCkwSPFqx8SR35T63xwm9FxmApHTQxnRxjwoTpdtR7ZVnEUe92BjX/JDcFy
	 QWotNSI7z2YPsU6WPGM76QRwbuyXtXlMldC8k2xduWQqFn6Ckb4Vc7fQ55ytm6Ef18Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120293;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=luRGEM9vdDUeKKsFme55TnjHCDYDKgqrs/7u4Q//HHM=;
	b=4H1xCCX9Os7/rr55/wz33Z4fARwAOtfhC8qGD7eoSYDtMnJYhFeHihbiN93dan0gu7SX
	 JsBzDlznH2c/JFqOSDouSvlLrBx8nSzGR8C/8xI60lL/n7te6OARY5x/RFsQnYL1B4Aam
	 4f01hXIdxNkTxWHvr4yIiJqIPgUAMK9tLt75mH0Xwnb8Ak36KvegR0jtTrOefeCr9PBd6
	 FIPmRKueoPoJXTPrIL3NgwZGZ+d2bnPqF2pLsuFK9aN6aTwB+XzQjiCPI8DoRO8/UsJhz
	 lGtP4g4QSQ5j65vRXYYvDAkjgtS/jEbbrq0TlMXeHR6hfmhbrgp50RfLdBpKZ11uqPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=gZENS1sv;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7B3606A31A
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 13:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=gZENS1sv
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 6106C1D06;
	Thu, 24 Dec 2026 13:52:07 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=gZENS1sv;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 0DF3D2182;
	Thu, 24 Dec 2026 13:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798120291;
	bh=luRGEM9vdDUeKKsFme55TnjHCDYDKgqrs/7u4Q//HHM=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=gZENS1svrZv4BtGDQVBWL9+zExI8s/BXnBX0T9siFvC6vKN8c/9WgFkLMbowkKwGU
	 wX7D+2TgLUGmBevHssVfrPEfoSqTMkogvzz9OMYj13ekYnTwWpxb+BaE2k8xsFFZdF
	 inO3QBBNISRO+7JZa3vetbxzzIx/o6GqVXqYkGXI=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:51:30 +0300
Message-ID: <90a8a2c3-05e3-4aa1-9576-6a8fa207fca0@paragon-software.com>
Date: Thu, 24 Dec 2026 14:51:28 +0100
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
Subject: Re: [PATCH] fs/ntfs3: validate filename replay destination size
To: sungbyeongchan <tjdqudcks0424@naver.com>
CC: <ntfs3@lists.linux.dev>, <linux-kernel@vger.kernel.org>
References: <20261004123614.586837-1-tjdqudcks0424@naver.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20261004123614.586837-1-tjdqudcks0424@naver.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 10/4/26 14:36, sungbyeongchan wrote:

> UpdateFileNameAllocation accepts a terminal index entry because the
> generic validator only requires the 16-byte NTFS_DE header. The action then
> writes the 56-byte duplicate-info field after that header without
> checking either the entry size or the remaining allocation.
>
> Require the complete destination to fit both the selected entry and the
> allocated replay buffer before copying it.
>
> Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
> Signed-off-by: sungbyeongchan <tjdqudcks0424@naver.com>
> ---
>   fs/ntfs3/fslog.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
> index ed50c1d0c23e..f95fa39e1f00 100644
> --- a/fs/ntfs3/fslog.c
> +++ b/fs/ntfs3/fslog.c
> @@ -3731,7 +3731,13 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
>                  if (!check_lsn(&ib->rhdr, rlsn))
>                          goto out;
>                  if (!check_index_buffer(ib, bytes) ||
> -                   !check_if_alloc_index(hdr, aoff)) {
> +                   !check_if_alloc_index(hdr, aoff) || roff > bytes ||
> +                   aoff > bytes - roff ||
> +                   sizeof(*e) + offsetof(struct ATTR_FILE_NAME, dup) +
> +                           sizeof(fname->dup) > bytes - roff - aoff ||
> +                   le16_to_cpu(e->size) <
> +                           sizeof(*e) + offsetof(struct ATTR_FILE_NAME, dup) +
> +                                   sizeof(fname->dup)) {
>                          goto dirty_vol;
>                  }
>
> --
> 2.43.0

Hello,

Your patch is applied, thank you.

Regards,
Konstantin

