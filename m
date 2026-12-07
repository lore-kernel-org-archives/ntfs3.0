Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654554;
	b=EOhOBUbkCjxGElWu6k4UDnIk4SbWUpGuaWUWipWCZvfCotA1I0wBbIoQrCjt9O/E9XIX
	 7mOU2GAgICloI2umBFhnlAnFOSyRIXpJaBl1RaE+wVJEXsVgoTj2rufNCBDKh0v3zbKF8
	 vNaVcEZyvH7hCGG7fI4ui0cT22oy3Du6gKNKYJFMHoVldYuUJ+iEQUWJA9HthZs3bRHPA
	 7GIl5Mtd6FOzxmTqgTSZYDpA4jgkvjGUvTEWXPb/b6vyNXaM0Sak2wg9wwFC6aAVnnyUz
	 +p5LI0UavesQIfG175gHatWa1cNVje9c0kJJBcohnuYuA5Q4HPW7NafmYHzEdwLAWxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NLA1OPIvUOyFUR3sK+uLFBKKRYxho9PlWCo6gzDDqKY=;
	b=ixbViqB+62hLXtQD0YQpqcu+WPiIBgMSUdbmvINy8acSUd0p4fIPy14Qsw40UVbCcW0y
	 zmCun5/nP50W9+ppLS8N45ZsoDn8OBUXqlxnNcmWPE/aX1brwBUuBXhFsS91CbPKu9lD6
	 DeghUF06jznwgojygewPA3JOBJkFDGb60UwlclmBp25vjQKM10sNcZ2ZdCq9WhCWIh2j/
	 gka3Zt7ANDetj6uEJn4nGWuKpRSfgVJdjb0dmpFyhOc+NTnzNtUL8bcq+u57P/lBmczH7
	 LG9xK0ABvHhBeZXUx9XoeuWZEtSkaFMZMsXb67XCQmV3U1D2ObludS7bnSYtDKsxMVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="EPJf/xnj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD243606A333
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 14:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD243606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=EPJf/xnj
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso7159956a12.0
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 06:42:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796654552; cv=none;
        d=google.com; s=arc-20260327;
        b=ZcLu+qBVW24SF3JIphC8Pipyk+UfQREVQZC8zl4mLhSRqZGyM3qWOspWE+2NunLXSn
         d0OuuzH4530TYog47D7bgjQIJNLXJb41lT2tkkbU4A4cKBHM79OS7dH1tcbbyenK5/5n
         y7e4AbjVgRY6eAVjKb6N+ddrCCZ10ovHb1JlKghJ1KSt9tYTRJdn1B6iGXoC/lnxU0no
         1c7Y8eidlmQNSE8TPxCEnhpWDcNA1T+R+Hr2axhxktl4iuVo3V5lvRK8b3pv2W2SmR8d
         /YeHN61l44jZ4SNShaVveKLW1uxDCuP+U5tCzM9OSenv3n6bfuL20v0GbHJ+H+epxfj6
         PSWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NLA1OPIvUOyFUR3sK+uLFBKKRYxho9PlWCo6gzDDqKY=;
        fh=RRlZUng1rGC6O5sPy1IOYwR4rkYvxnlnH62uxt40pTg=;
        b=ZgJ5dn/IB5vGom1Tx6UszEeBhdm83hmWdQHcJ2HDvM4KXXrsRsDchyMsV8PZUhiliS
         Aj5N34T2VpgeDQCTnnCzigtjuhLbZAaIigg2hiVN7SHUJ5vKkx8rtmaLymxhsq9X7hUz
         DtQaMns63RPwaJgDuLRrVdyB2+CynH16FxpahAdGUI+f+LzW/k2xqzGGP6l5uMq/H4Kd
         +79o54OJ5A3LuyqtHIhU/XI0s5GJSbA8qUqOidp4A4IRJmEEBzKvL/2ta93rTOQSi/FB
         CGg5IXN6lPUSTiTvQOqLcpC8fRPvENUno0UAkeYoPPf94wBglNpoI8y/Lg1ZGL+lBCMe
         OWyg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796654552; x=1797259352; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NLA1OPIvUOyFUR3sK+uLFBKKRYxho9PlWCo6gzDDqKY=;
        b=EPJf/xnjAYoJshAid792NwovPHSYnO0WTDXH6bR/dBrtex5TRQ5LIs1yPqvdbs4zig
         Rz5NK/YUr2djOfTxMLke4XilcFFbvv0GPNFVxcHMFGLAS28HmbEB8JTcxs8iXjR10v/j
         jL6YIzsuuYYWifrNYn9cpyMxR5p74Gy2y9UcY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654552; x=1797259352;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLA1OPIvUOyFUR3sK+uLFBKKRYxho9PlWCo6gzDDqKY=;
        b=fHwEA0JJwxHgXCw7LID7q454u4Cw9UBtg3/xDkFR6AAdbR5tEVjFjtIu9339ouRafD
         KPnYpnmP2IDnpA6IDoaTt38MIRS2h7grlhWcOByPN0HfGdldVJUMGI8xRw79jRknQiXd
         yUEjn9dqfaGVvZ8vE86dLRdAg7vyjpyMB+jV/vKrXNkdeAlMKHbFvqwD+ZwYQDBRLQJ6
         Jlm83G5w7XIhru31y3tbQks0nrxv+U1U+O12W8b7hUIh5FtdWhNujBvoxRx0CAqwdBTy
         jM/0qhiOz4HucCecp8TwUr873R5Y4lyj264tgCIbwUWYJj8OOsh68hq5zZJn8meLlrlj
         1FWQ==
X-Forwarded-Encrypted: i=1; AL+hErGbXg1iTkp16GdCSQckJG71nGnpvKQyoXex9BxeuPwnqx2TrLnSru4pFI4Y9mqUGdf2DJJXQg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG6ZNrD3cxDYtbYotuTv/qE77IIPv5ubCTi6bfdXxMovMizfMb+
	sfLZT6SKsNhEg1EPejmkEkkbz9YpQpm++oBtOyKaOq2dX+NK2ULVHhd7u2IYB8WsqQLOiCprN/V
	xCaYzYGKaCvXBwuDWls65hYk0k+jWn0UpK+NURX7UsQ==
X-Gm-Gg: AZFdTZco8Gy5yeg4YFAj8zoVAE37c6PSa2M19yQ1CE2BI5LS5fhwPlVpFzTLFaDCIrf
	f7D7MNelBO1eJO2DYQuF0wTmg9/Oivtl61/Cb4G2q+tillW+eUdZjNKZBnKSweJE21D1C3isOJY
	WjwvWlN8Xe7urVw1TQddNFk4hTEaNnyEA8nTAAJ+FqLoYPEqZwBPZqY2XpZ3bJ8fAPXSLHQRUQm
	2n+Wyd2q4o4ejbnTxcnvO8WUh4ZsVe0qjtYXGn6lTfEvie5yNCV9GVuclFzGVW5z8jnD9K83hQG
	NO8rXH31Y4TGeO0eNrJBlV5zp1Ks+coBgp0wxoR1Jo5/vXwBueEe1VL2ftm6QZrVy7nFmzG2mnS
	6bUV2zG06pq1Rugq38TTcaSWU40OH6pkPQUnnE+4RD9SN5jCSuDBiahVw/rT9EjFP/qWOBcrV7x
	oyKxRqt8wEyJp3kZaIM9rLIUkqS75WOtFXcdlb34yux+t24809cEbbg3FD
X-Received: by 2002:a05:6402:94a:b0:6bb:1279:574c with SMTP id
 4fb4d7f45d1cf-6bc9c692784mr5734428a12.11.1796654552150; Mon, 07 Dec 2026
 06:42:32 -0800 (PST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207143019.2691260-1-piyus@iiitd.ac.in>
In-Reply-To: <20261207143019.2691260-1-piyus@iiitd.ac.in>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 7 Dec 2026 20:12:19 +0530
X-Gm-Features: Aa3M54qsfWzHjk86CKVPy--rixIx1miydCE7W0IZPTcTEo0R0OsKRNwG2A1FPB0
Message-ID: <CADq=QSxbMTk1bMaPE75y2GCDmkSfxk_fapTYSgo_BD2oN_Hsow@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: stop ni_query_ads() at a short copy to user space
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Withdrawing this patch because another patch that fixes the same
problem is available. Sorry for spamming.

Best,
Piyus

On Mon, Dec 7, 2026 at 8:00=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wrot=
e:
>
> Reading "file:query_streams" returns the names of the file's streams
> through ni_query_ads().  When copy_to_iter() copies less than asked,
> because the user buffer faults, the loop still advances vbo by the
> whole name while *pos moves only by what was copied.  For the next
> stream off =3D *pos - vbo is negative, and the name is copied from before
> the start of buf.  No crafted image is needed: a read(2) of
> file:query_streams into a buffer that faults part way, on a file with
> two streams, does it:
>
>   BUG: KASAN: slab-out-of-bounds in _copy_to_iter+0x292/0xf10
>   Read of size 74 at addr ffff888022bb5ffd by task h/9449
>    _copy_to_iter (lib/iov_iter.c:197)
>    ni_query_ads (include/linux/uio.h:228 fs/ntfs3/frecord.c:3438)
>    ntfs_file_read_iter (fs/ntfs3/file.c:851)
>    vfs_read (fs/read_write.c:554)
>    ksys_read (fs/read_write.c:696)
>
> There 2 of the 5 bytes of "aaaa\n" were copied, so the next copy
> started 3 bytes before buf.  With hardened_usercopy=3D1 the same read
> hits the BUG() in usercopy_abort() instead.
>
> Stop at a short copy and return what was copied, or -EFAULT if
> nothing was, as other read paths do.
>
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
>
> Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data st=
reams")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to mainline
> c3500c5ef648; the patch also applies to next-20261204): the read above
> reported 15 of 15 times before, 0 of 15 after.  A read into a buffer
> that faults at its first byte now returns -EFAULT instead of 0; a read
> into a normal buffer returns the same list.  Reproducer available on
> request.
>
>  fs/ntfs3/frecord.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
> index 16ac847de48d..d9dd05aba4bd 100644
> --- a/fs/ntfs3/frecord.c
> +++ b/fs/ntfs3/frecord.c
> @@ -3438,6 +3438,7 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t =
*pos, struct iov_iter *iter)
>                         done =3D copy_to_iter(Add2Ptr(buf, off), min(used=
, bytes),
>                                             iter);
>                 } else {
> +                       used =3D 0;
>                         done =3D 0;
>                 }
>
> @@ -3445,6 +3446,12 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t=
 *pos, struct iov_iter *iter)
>                 *pos +=3D done;
>                 if (done >=3D bytes)
>                         break;
> +               if (done < used) {
> +                       /* Short copy: *pos is now behind vbo + err. */
> +                       if (!ret)
> +                               ret =3D -EFAULT;
> +                       break;
> +               }
>                 bytes -=3D done;
>                 vbo +=3D err;
>         }
> --
> 2.34.1
>
