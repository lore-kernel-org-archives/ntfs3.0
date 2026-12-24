Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119798;
	b=2rhc6qps5+tkEJAOJEN0LUTUxtseNRcxldQ2U2A0dGbAF9llqLobe+isL6U/balekCti
	 gj0Xqf88CBKAOvWeCHWu4KdheEWwnlHdVoqE+IwJNjeHM9NjsKvDums87YSycALJgRQm6
	 pZWlgLdgitvHEWhWG/y3EjHedcF7mwSl5UDuFz1BTzUoNrKfhLr3Qn9IPPSx10g2Ykb0K
	 3AEa0KQXj2sSh6tyzdHYtULHhP46fa7GLVOEoeFZNlCxeCxhAlgGrUHGjqmaJiZ+pUfOo
	 7kTtguhDeX3S+gR73cfrhp72S2TNdpKB+uceEWq766toAgdygsWRbbkmILnx9YHx50w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119798;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=j3k3UI2E/oayIWbyuMWEpKE/5Y9LWLzu7Jk7Iw+sxYw=;
	b=ZuHcS5CMefZR3QR26QWezqcSgk1qYOtsLDTGTYBqduKahAfwfUCWbtGw5VqzgegzhGsv
	 mQZpMKz4dN7W1AgzsLq6k6gDXts7GxZyNTDC1Z6SdZw2z93PYnI4kjNg2hOqMV+68Gro2
	 VNHljJQ8qUEBaQqca6zTO+2/yXO8nkkCdglQbNX3maztPIJjbk7tn7nhBjrYfIULSkBuP
	 H4vnmjInRjONsTMO+E9kCQXdWsTJs54jn6fU2uAgVtd7XEUbYHp36YP4Y0O10+/PiyCP8
	 BtKdsWM7KytlO/XM+udXwRaNkuiOuAtErB4GT7Z4N2TettiOu8SxNPsQWNahQXctIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=enl2fbcS;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EC6606A338
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 13:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5EC6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=enl2fbcS
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 6C1C51D06;
	Thu, 24 Dec 2026 13:43:52 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=enl2fbcS;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 172891CC;
	Thu, 24 Dec 2026 13:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119796;
	bh=j3k3UI2E/oayIWbyuMWEpKE/5Y9LWLzu7Jk7Iw+sxYw=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=enl2fbcSPbz/yk1nqM8Q8iqxJxpWTqv8LYoCBmQNUkuiwBiallGVLXNkqt5puLJ2U
	 GqOKHimokgV7wZzDH6uvIB7Qai+QdBzhHK7kgls53m9rV2nGZWZcLGusR65gqXx5gm
	 L/QItseX0KrzeK6WmZfAgVoiDcWhAxT8CGhNUE6Q=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:43:15 +0300
Message-ID: <6c626c9f-e2dc-497e-9e3e-d9ad62dfef81@paragon-software.com>
Date: Thu, 24 Dec 2026 14:43:13 +0100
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
Subject: Re: [PATCH] ntfs3: set .getattr in ntfs_link_inode_operations
To: koraynilay <koray.fra@gmail.com>, <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>
References: <20261101002224.677245-1-koray.fra@gmail.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20261101002224.677245-1-koray.fra@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 11/1/26 01:22, koraynilay wrote:

> When running stat (or calling statx() with AT_SYMLINK_NOFOLLOW) on a
> symlink, ntfs3 doesn't report btime, cluster size or any other file
> attribute because it falls back to generic_fillattr() without populating
> those fields.
>
> Fix this by setting ntfs_link_inode_operations.getattr to
> ntfs_getattr().
>
> Fixes: 82cae269cfa9530 ("fs/ntfs3: Add initialization of super block")
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.4.7
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> Thanks
>
>   fs/ntfs3/inode.c | 1 +
>   1 file changed, 1 insertion(+)
>
> diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
> index 8adbdf1a7d11..0cc46c184ac6 100644
> --- a/fs/ntfs3/inode.c
> +++ b/fs/ntfs3/inode.c
> @@ -2316,6 +2316,7 @@ static const char *ntfs_get_link(struct dentry *de, struct inode *inode,
>   const struct inode_operations ntfs_link_inode_operations = {
>   	.get_link	= ntfs_get_link,
>   	.setattr	= ntfs_setattr,
> +	.getattr	= ntfs_getattr,
>   	.listxattr	= ntfs_listxattr,
>   	.fileattr_get	= ntfs_fileattr_get,
>   	.fileattr_set	= ntfs_fileattr_set,
>
> base-commit: ee1cb3443cff5a800948b662756f75b17ca63fe2

Hello,

Your patch is applied, thank you.

Regards,
Konstantin

