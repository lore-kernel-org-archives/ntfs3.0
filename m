Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208167;
	b=X3/QFavqq2nFLAH5Gf18FnLXpxKxW4fs0ZRJfq1LKOeKQxZLvfeQ3x45/1kwrlFsYx0a
	 ClH5S/fLmN03xAb9xEv2GqToBNqk6Qu+y8FeYTOJv21JaqR3fmDlxvG7q1+kL1jREVn6z
	 x66n3r4kTwKGxz7/trLAxVaxSndT6VVYwHFgW19GRNgf04tsinqc4aYfCnbXHdNTeL208
	 99EjdLdHrLMwfA3ht8r6fYc9Q65I6HjL/H+Qu9O42PsIDtuGmN4wWtMAc6fL41rBI2KIQ
	 dHNH2ABFiEyZbqozsI4Y6OCWoTWMXkSaedn+ukBe3RYzmfceU+zPjCEUQ3cWp3fUj7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208167;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=nEu8EF9juPea7gTNEZ2MNYEIZ8unD5yubZj+g4rJGHk=;
	b=xNgBf5jnNe27TCqfYNKWJQRQquynQyMECmOdsX5UCQ3cg/6TyfI98JdCRrHR6jdCV9G3
	 LWgPsyqaPJjKvs+Z/bRJXiF+8x50j/ZZaELm5nesqylGPK78VG19XgIL0vlfy4cRvge4U
	 2CmGoMeu49kzb33iwNJWcnPylfv3oi/qezo0S7WztXdpjvQLPGq2RjFHVQlBo3OPtk6eB
	 USrxumXzyLP92ZSEn4JxEWGSJLDdTQdOWpT99z+lFIUjXPZPBfUfymIqUdbeu9mxfIFNP
	 tT2ce5XSWDDz+qYW89VbTwhk6/QZCulX613hFGTad5r6AviRQ98fyTKAWaewnhYoMWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=HZA2oeys;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1729606A33A
	for <ntfs3@lists.linux.dev>; Wed,  2 Dec 2026 10:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1729606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=HZA2oeys
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id CA8161D1C;
	Wed,  2 Dec 2026 10:43:23 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=HZA2oeys;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 1B56D1FDF;
	Wed,  2 Dec 2026 10:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1796208163;
	bh=nEu8EF9juPea7gTNEZ2MNYEIZ8unD5yubZj+g4rJGHk=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=HZA2oeysg4BYboMgfC69+AfsXGAE1AkcHIX4QuUlz/WAMnb798Quin0mqXM2l7623
	 48vMsrw1bATgQNXQVJ9EJqCIzKfvJP2qs6V8EK2bWSsTRgzzatrp1rB8zSnq5uKBXC
	 JXh/QA1Y7nEJS6BueFoPnWfHd8puO0oYNmf83UXA=
Received: from [192.168.95.128] (192.168.211.24) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Wed, 2 Dec 2026 13:42:42 +0300
Message-ID: <fd8db7bf-8702-43bc-b401-ac2d965855d3@paragon-software.com>
Date: Wed, 2 Dec 2026 11:42:42 +0100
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
Subject: Re: [PATCH] ntfs3: update iomap folio state when marking folios
 uptodate
To: <aljojobypls@gmail.com>
CC: <ntfs3@lists.linux.dev>, <linux-kernel@vger.kernel.org>
References: <CAPNiJxCDpbQNO8K=+Oh+c0mKyji-HDz0xdLZnJySG-Yuj+d_7g@mail.gmail.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <CAPNiJxCDpbQNO8K=+Oh+c0mKyji-HDz0xdLZnJySG-Yuj+d_7g@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vobn-exch-01.paragon-software.com (172.30.72.13) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 10/1/26 09:26, aljojobypls@gmail.com wrote:

> ntfs3 hands page invalidation and dirty tracking to iomap. With a
> block size smaller than the folio, iomap keeps a per-block uptodate
> bitmap in iomap_folio_state, and ifs_free() warns when that bitmap
> does not match PG_uptodate.
>
> The read past i_valid, compressed reads past i_size, compressed
> writes, resident-to-nonresident conversion, and ni_read_frame() still
> set the folio flag directly. truncate_setsize() from ntfs_setattr()
> then drops the folio and hits the warning.
>
> Mark those folios through iomap_folio_mark_uptodate() so the bitmap
> and PG_uptodate move together.
>
> Reported-by: syzbot+0e70362e1726b5a7502e@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=0e70362e1726b5a7502e
> Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Aljo Joby <aljojobypls@gmail.com>
> ---
>   fs/ntfs3/attrib.c  | 5 +++--
>   fs/ntfs3/file.c    | 6 +++---
>   fs/ntfs3/frecord.c | 5 +++--
>   fs/ntfs3/inode.c   | 2 +-
>   4 files changed, 10 insertions(+), 8 deletions(-)
>
> diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
> index b1c315206..73f059765 100644
> --- a/fs/ntfs3/attrib.c
> +++ b/fs/ntfs3/attrib.c
> @@ -7,8 +7,9 @@
>    */
>
>   #include <linux/fs.h>
> -#include <linux/slab.h>
> +#include <linux/iomap.h>
>   #include <linux/kernel.h>
> +#include <linux/slab.h>
>
>   #include "debug.h"
>   #include "ntfs.h"
> @@ -327,7 +328,7 @@ int attr_make_nonresident(struct ntfs_inode *ni,
> struct ATTRIB *attr,
>                                  goto out2;
>                          }
>                          folio_fill_tail(folio, 0, data, rsize);
> -                       folio_mark_uptodate(folio);
> +                       iomap_folio_mark_uptodate(folio);
>                          folio_mark_dirty(folio);
>                          folio_unlock(folio);
>                          folio_put(folio);
> diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
> index 2abf334bf..520b72456 100644
> --- a/fs/ntfs3/file.c
> +++ b/fs/ntfs3/file.c
> @@ -1071,7 +1071,7 @@ static ssize_t ntfs_compress_write(struct kiocb
> *iocb, struct iov_iter *from)
>                          folio = page_folio(pages[ip]);
>                          folio_zero_segment(folio, off, PAGE_SIZE);
>                          flush_dcache_folio(folio);
> -                       folio_mark_uptodate(folio);
> +                       iomap_folio_mark_uptodate(folio);
>                  }
>
>                  ni_lock(ni);
> @@ -1080,7 +1080,7 @@ static ssize_t ntfs_compress_write(struct kiocb
> *iocb, struct iov_iter *from)
>
>                  for (ip = 0; ip < pages_per_frame; ip++) {
>                          folio = page_folio(pages[ip]);
> -                       folio_mark_uptodate(folio);
> +                       iomap_folio_mark_uptodate(folio);
>                          folio_unlock(folio);
>                          folio_put(folio);
>                  }
> @@ -1166,7 +1166,7 @@ static ssize_t ntfs_compress_write(struct kiocb
> *iocb, struct iov_iter *from)
>                  for (ip = 0; ip < pages_per_frame; ip++) {
>                          folio = page_folio(pages[ip]);
>                          folio_clear_dirty(folio);
> -                       folio_mark_uptodate(folio);
> +                       iomap_folio_mark_uptodate(folio);
>                          folio_unlock(folio);
>                          folio_put(folio);
>                  }
> diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
> index bead01a95..3bf794dc9 100644
> --- a/fs/ntfs3/frecord.c
> +++ b/fs/ntfs3/frecord.c
> @@ -7,6 +7,7 @@
>
>   #include <linux/fiemap.h>
>   #include <linux/fs.h>
> +#include <linux/iomap.h>
>   #include <linux/minmax.h>
>   #include <linux/vmalloc.h>
>
> @@ -1943,7 +1944,7 @@ int ni_read_folio_cmpr(struct ntfs_inode *ni,
> struct folio *folio)
>
>          if (vbo >= i_size_read(&ni->vfs_inode)) {
>                  folio_zero_range(folio, 0, folio_size(folio));
> -               folio_mark_uptodate(folio);
> +               iomap_folio_mark_uptodate(folio);
>                  err = 0;
>                  goto out;
>          }
> @@ -2521,7 +2522,7 @@ int ni_read_frame(struct ntfs_inode *ni, u64
> frame_vbo, struct page **pages,
>   out:
>          for (i = 0; i < pages_per_frame; i++) {
>                  pg = pages[i];
> -               SetPageUptodate(pg);
> +               iomap_folio_mark_uptodate(page_folio(pg));
>          }
>
>          return err;
> diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
> index 4ac26c80b..8e4a5dd6e 100644
> --- a/fs/ntfs3/inode.c
> +++ b/fs/ntfs3/inode.c
> @@ -842,7 +842,7 @@ static int ntfs_read_folio(struct file *file,
> struct folio *folio)
>
>          if (ni->i_valid <= vbo) {
>                  folio_zero_range(folio, 0, folio_size(folio));
> -               folio_mark_uptodate(folio);
> +               iomap_folio_mark_uptodate(folio);
>                  folio_unlock(folio);
>                  return 0;
>          }
> --
> 2.53.0

Hello,

The patch was applied, thanks.

Regards,
Konstantin

