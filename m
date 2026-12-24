Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119935;
	b=ZpyP7mvtkBOVjg+qFnwxHV7maXDL0W5M4a4DjfV9tZZXjyhVhYgGHxPwgcX1eVk2cyOL
	 2UC2LXVyAP5KsFnJoZOYBRX0Rc1BePcxWUaFRLVHnQB1j5N3oEhAj1PdwCK3ZAyRsDj1g
	 f65TMYSHtCJxHxaxtrdBPqe/s7metP6fo2BjrSPku+gQMeKK2NtA7WSmqkgUrUGByut/d
	 JQKDD4fWjm5W/T6zBs60hwlWRSvIGwYCzXtwyFz4qYF1sxPnB8CS8wpFPnOxIq6cDpOaA
	 YF7F3zCAAE1EKVqJtrH1ycsDkOoSi0VOUv2xRPMY597j+R23xeKAqnZrR92XRc581Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119935;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=mjStzx21S5IPJ4ceIc4NV2t28/xjinV/IIJ+i4jOdhg=;
	b=NFL84NK7KpenE5PnrTtpKlD6fdMtOg0mPXBZE6AI978/QSSSovvTVM9x6V/g5TbMt+CH
	 XU01cPuVdZU0mtsIGApdVkue1rW3IF7OZJjbLJz2axyOmp9HO7ZFsRaUCLzBGOx0ZoT3U
	 73lgtjwS4L5f2nwu//VUeXidSCgGm439wKJrmXq5vyCGoZdZCjqn1wBPSGqu1mpjmkRID
	 LLNTRcIokedPKC0K9gpQDNjYI9uoEJsOOX/AUNKYEX7N4xdIt8BthsbiQyza0yJ3EFnKf
	 VDY3IrINGM8UUFVkW7eZWJpGIWllQai4X942Acm1Q6k5leAEQ9qjFk9lJCygUuzeUhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=h2LU5NlY;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0A3606A31F
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 13:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=h2LU5NlY
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id A24F41D06;
	Thu, 24 Dec 2026 13:46:09 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=h2LU5NlY;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 4D3F62182;
	Thu, 24 Dec 2026 13:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119933;
	bh=mjStzx21S5IPJ4ceIc4NV2t28/xjinV/IIJ+i4jOdhg=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=h2LU5NlYrjZxmnVQg5Taqd81z5ecFwP0RV/ZJnUL104lPOvbHRpZ5/O/pXipzbeHV
	 Rv8/qTihpksImY0eGKEMO0vx/A0ZZmwOQpPvLkrXSg0XNb5HLdhUuOPkFuIJ8q3LaI
	 r9bCQ56ETffx7ZQq+MXc7XTe1sU0UYrh3IXuuAFI=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:45:32 +0300
Message-ID: <8758f2d1-8d16-4e08-bc1d-e3df80ec6b83@paragon-software.com>
Date: Thu, 24 Dec 2026 14:45:30 +0100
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
Subject: Re: [PATCH] fs/ntfs3: clear an open attribute's name_len when it has
 no name
To: Piyus Kedia <piyus@iiitd.ac.in>, <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, Kapil Vaswani <kapil@presceralabs.ai>
References: <20261208084525.3879597-1-piyus@iiitd.ac.in>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20261208084525.3879597-1-piyus@iiitd.ac.in>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 12/8/26 09:45, Piyus Kedia wrote:

> log_replay() keeps the name of an open attribute in oe->ptr and its
> length in oe->name_len.  For a version 1 log it takes the entries as
> they are in the log, name_len included, and sets ptr to NULL: for the
> open attribute table and for an OpenNonresidentAttribute record without
> undo data.  Only the version 0 conversion clears name_len as well.
> Unless the attribute names dump gives the entry a name, the loop that
> reopens the attributes then passes the NULL name and the name_len from
> the log to ni_find_attr() and attr_create_nonres_log().  Mounting a
> crafted image whose OpenNonresidentAttribute record has name_len 4 and
> no undo data:
>
>    BUG: KASAN: null-ptr-deref in log_replay+0x779e/0x8c30
>    Read of size 8 at addr 0000000000000000 by task hunt/9470
>     __asan_memcpy (mm/kasan/shadow.c:105)
>     attr_create_nonres_log (fs/ntfs3/fslog.c:3091)
>     log_replay (fs/ntfs3/fslog.c:4926)
>     ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
>     ntfs_fill_super (fs/ntfs3/super.c:1470)
>
> If the file has an attribute of that type and name length,
> mi_find_attr() calls memcmp() on the NULL name first and the mount
> oopses.
>
> Clear name_len together with ptr.
>
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
>
> Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Needs a crafted image.  Tested with KASAN on d70570cf8003 (fs/ntfs3 as in
> mainline c3500c5ef648) and with next-20261204's fslog.c on it.  Before,
> on each: this report from the image above (3 of 3, 2 of 2) and from one
> with name_len 4 in the open attribute table (1 of 1), and the memcmp()
> oops from one that opens the root directory's $INDEX_ALLOCATION (1 of 1).
> After: 0 of 14 and 0 of 7, all mounts succeed.  With name_len 0 the image
> mounts on every kernel.  Reproducer available on request.
>
>   fs/ntfs3/fslog.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
> index bb8d40bb5869..0136f3d5a05b 100644
> --- a/fs/ntfs3/fslog.c
> +++ b/fs/ntfs3/fslog.c
> @@ -4492,6 +4492,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
>                  }
>
>                  oe->is_attr_name = 0;
> +               oe->name_len = 0;
>                  oe->ptr = NULL;
>          }
>
> @@ -4809,6 +4810,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
>                  } else {
>                          oe->ptr = NULL;
>                          oe->is_attr_name = 0;
> +                       oe->name_len = 0;
>                  }
>
>                  goto next_log_record_analyze;
> --
> 2.34.1

Hello,

Your patch is applied, thanks.

Regards,
Konstantin

