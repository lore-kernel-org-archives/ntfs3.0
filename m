Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208119;
	b=CrVDG70PVy/a3nyqVDp7NuZTVJX6KTrh+CouiHu8MIbM/dSGedra8pf8r16Q/8MBcSuq
	 oNxMRwOakjzu1VPhgC9kt0pHmkc+mkelAU12QVqm8zSOdYZFaR3gsh3GOQoLbOP/Dgv+M
	 t2FuAHXiQIgEOSwuAP7VM8rIZ+9/YsdgJNSmogJMoXsR1YEFoMJ4VJbsUcLEJhqCo+lNl
	 hLP+qxqshQ+v5RW23zVW5P5r+O4lwsQE41WMHasyCIW00uK5nfeLf0bZ6D3iD0HTbnRsB
	 Q0dbMsGSMKlk9s1pBke+V/4qAMKEoJPMrrmm020ncWqHeD2OJJBo2OQmzf9syulFAOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208119;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=5C462VFBuoXeotAJUTeS/hpZLXWgP6lz1NskWJv29EM=;
	b=zIWiJoDetXjdTiiIdxOQTurNScLU6bsqNpVSf6yreUW2zNadGw2L5qkdoaCgSk17DL9t
	 liMX4/IfEUdCIXr741CY4dFEYT3vm7vP/BbURjvjSyHQIf5o331wuvdaAb481pg+IVBL/
	 nYoHs6Fl6GB16VpzwcmqFc6P1o/7Jw2jqH2W9UlXttibVtXCxzkpcZYi6KhxZHuFdyrkT
	 n1rWaYIRBIa8878pDAjNXlyKZIu6eoE4wiZLbHWvQl4arDXhS4tA7W/kWcGGIAT1NtJ+u
	 7GrcB2ga8ce3K+tKPZ81MenXYQNhvmBLp+EXYXvHQIMTWDtL89SIIeahs9mUmmgKK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=MJx7iNdi;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B1D606A681
	for <ntfs3@lists.linux.dev>; Wed,  2 Dec 2026 10:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B1D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=MJx7iNdi
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id C86641D1C;
	Wed,  2 Dec 2026 10:42:35 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=MJx7iNdi;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 2741A1FDF;
	Wed,  2 Dec 2026 10:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1796208115;
	bh=5C462VFBuoXeotAJUTeS/hpZLXWgP6lz1NskWJv29EM=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=MJx7iNdivH4sTW0IWm7KG88lJjB8aRL6JiHEGBWyN4AcCD3AXhWwIyRhn94A9unp2
	 t+mVzF2hG1+KvQMRZPoDJ1mDZIwhBjIEr6EnJhNWmns9REpnQ8r2BKb7pDwZAyhfBd
	 WPzx47wkfWlEe84zyI3ISajDXhIWF1ShRKx3MYeQ=
Received: from [192.168.95.128] (192.168.211.24) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Wed, 2 Dec 2026 13:41:54 +0300
Message-ID: <38da7288-3d98-4457-a3ef-ddf62f76d187@paragon-software.com>
Date: Wed, 2 Dec 2026 11:41:54 +0100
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
Subject: Re: [PATCH 1/2] fs/ntfs3: clear FILE_ATTRIBUTE_READONLY bit when
 argument 'mode' contains write permission
To: Zhenyan Wang <maximwang110@gmail.com>
CC: Christian Brauner <brauner@kernel.org>, <ntfs3@lists.linux.dev>,
	<linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20260927180359.3867508-1-maximwang110@gmail.com>
 <20260927180359.3867508-2-maximwang110@gmail.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20260927180359.3867508-2-maximwang110@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vobn-exch-01.paragon-software.com (172.30.72.13) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 9/27/26 20:03, Zhenyan Wang wrote:

> When creating a subdirectory, ntfs3 inherits the parent's
> FILE_ATTRIBUTE_READONLY bit unconditionally, which means if the parent
> is readonly, the child is readonly by default.
>
> When argument 'mode' does not contain write permission, ntfs3 sets this
> bit to 1. However, when mode contains write permission, it does not clear
> this bit.
>
> Fix this by clearing FILE_ATTRIBUTE_READONLY when mode contains write
> permission.
>
> Signed-off-by: Zhenyan Wang <maximwang110@gmail.com>
> ---
>   fs/ntfs3/inode.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
> index 0c9bd66..6717563 100644
> --- a/fs/ntfs3/inode.c
> +++ b/fs/ntfs3/inode.c
> @@ -1273,6 +1273,8 @@ int ntfs_create_inode(struct mnt_idmap *idmap, struct inode *dir,
>
>          if (!(mode & 0222))
>                  fa |= FILE_ATTRIBUTE_READONLY;
> +       else
> +               fa &= ~FILE_ATTRIBUTE_READONLY;
>
>          new_de = kzalloc(PATH_MAX, GFP_KERNEL);
>          if (!new_de) {
> --
> 2.53.0

Hello,

Your patch was applied, thanks.

Regards,
Konstantin

