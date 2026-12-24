Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798121385;
	b=shkqT9iWuMqCpcrXMBD7tTT5g7VXLFkJZ3HEeW9LYdMokO0M01EMFaDb1F130MYZxM9b
	 zfbSFyRogMiQvB9bVt0fpsT5RXFkSll+ytUDYorh0Qe+NSQDgwMX8lse9Tj7xV4h4+ng1
	 iX3qK1GCWB01yUk4U7SraLzwHBtT0G2Zu6WKcornMH8gNQg1F3ajLBRgR+DG0DAkGpf3A
	 0oc2k8crFfZCCcDvOQripds2pujCQEXvXh7Osk7sYyJzG/pjJY7hopY2ScU3agIWYi+Kv
	 DScM3q2JEq4JAfttXCL94h7Z/SdLxHJn3fj+rz7+uojudrZkTevXVjo6N9gxKqt2BWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=12VPHUQD7i5erkPunfOcqMYwLG6RPvMVmWl1fQwwDuQ=;
	b=gXm+WRuFMi0Z+A9qGn1WT16GgdsBEDXgppMWLMyTjScHoEOzUPqKWnv3tc8/nsjCThEV
	 tXUVfSgkJnP2qOzjh1Pvsir9a9YGFT9Q2pZeeMm8rCS+JZPa/+alc9W8zRBxpobOtd5vk
	 0u47p8qZJjEIOhlN9Chp3UUn4VTu9aOuRF3+6BqaMe9RJA/yZj7A3EP6+34Yw9silfbm/
	 H+ESu1NFAZVKlnzZkd1An7nWmIL4wmbDmiHQG7cRspnRl2pkGbJ0URMc852cfHkzzcOIr
	 59m+eq40xYSjJvapAcejNwGMLSODQWHdxLsPXEEE8cz3xFv6JQcWBthUgrfAb1oc9gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="U/MJXcLk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59428606A31F
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 14:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59428606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=U/MJXcLk
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso2378384a12.1
        for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 06:09:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798121383; cv=none;
        d=google.com; s=arc-20260327;
        b=ifRkQOvvuHIhY2ncvv/hxqPcVjA7K/yQeLv30jCalr7BNR5a83g4SHITYANsLD0P58
         NSYL3kP15Q40MSvSvbw7Xk/4LXSLOL2Xm2lARep2wHBH4VG6XJjBwTDUcZkFNQYaA0wI
         uwlI02h0on6UmDUTiFhgDfoXV/WEhZz9ZO+QKRhqj/0XskpJWGoGl6fxLaghWS1VFfbT
         EU99f/02oSLxKim9lChTPIFTSNOaKBY2NnzKH9Gsmupr7oRXj63yuqTIXEdnVM1RkDQD
         8GYqwkhlifgLH1/841mjwKXfcy2RtQOt1AlnyDmhse+QOyZXoKb8AuUiktv4NlXbfm2Z
         6Pzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=12VPHUQD7i5erkPunfOcqMYwLG6RPvMVmWl1fQwwDuQ=;
        fh=PsbzEtaE45Uw9XJXsprNvw8RPyhSqlH/We0avIjck/k=;
        b=Pj37vn80EPtvTnl2H/D3fa+dchfnIutu0rWgWdH3hY9W5VEJxMtnKdjmLwh2va9ruN
         W7To8LR7xQ63YbhGyntUN/WHjpbMiB8mCZeSIL9cay5E2HWxRoE7DdbJG7kqXwxkcILF
         iFAogrIyv1U1avIDFCeev/l6YIuWpS5XzlJ4xHhliCABhGRNyEVw1wEMGyBlUiX1FHNO
         fJQJWTibXfUYlxSB/20kyBNrMS9GQuh+P0zbYAla05RU/v2nyCLAMfur/TsmtUPOWYIP
         oU0F6+x8TGm6k0lfiiT1KedHI5wmy+4ClwxzL5FmAoLB+/K/L3ZQo/oJ8wfLTrMd7iRR
         itEQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1798121383; x=1798726183; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=12VPHUQD7i5erkPunfOcqMYwLG6RPvMVmWl1fQwwDuQ=;
        b=U/MJXcLkPDIUfdFvYJfSoET+ivI7uASE8QVnklJydJjkzm3gxe31d9U4NXi8IUdBGr
         AOECEOOw7Bwo22mXRMU6r13tV6zw5OLFiT88tKs+8055RybSI+gcrUlHu2TREsGNyLjB
         a1Zm56ASnLP2yul2DB/QdeFhHhmkzaWd/h9MQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121383; x=1798726183;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12VPHUQD7i5erkPunfOcqMYwLG6RPvMVmWl1fQwwDuQ=;
        b=CWVfdPu23nvep2NmsjTNNBgyYHBbIkMDQMfVc1Yi3l/TFmw9ImpBP9fvQnOSfXDMdg
         susbzq6jx1uSS/pgfxopKI9UFjAOKC9E75TGidDEmZEMi3kwj0dsF8CWMdK21VanvKVB
         387qiRCngZJnbgtTuEtbv5iBo5ejtNWwwi+iOa+bdF55p7PNwUOzT0EIO5iSBvj2+s1J
         GZCvSPz6eLeU/KlcW4AehWheq4HjEDicwh5DKMC+CiHnlf6zc3JhonHqAHK9+DkiFPg/
         ijFr1BgvmYjofSzj/5YVG+rkg/DaHJVpSDldqkaRfeXlHeviuaAcpoBi36DAYFEXZcvS
         niyg==
X-Gm-Message-State: AB4q+uEogvHpcKolBj4DpV+pmQiOOb7bHf6wML3vMpmaNzS2yXmOkdqL
	Lqv0MHVWYaBOg5RUfUtLq13dKHfrnWOTC2Tx8G+e3/ZCEfV049HwUXc7ngSvKEzIL5gcpba9L41
	OPR/Eg5EcWEK9KZW729TCHZmnoATrnKb+BdZb/prhIw==
X-Gm-Gg: AZFdTZfxd4KU3qpbbMdK3C8Ff1gZeRuYkaTmLSMD3Kj91oQGKeD1Ez+Cr9siGkK1t3D
	7Srnqj6eD4qVzQp8rWFyfNMapJ1MconAZ9TpDOZrMQIThjG/IlWs8iaTreOJXOBPwh2ycHyIKKO
	zeUnMY9wEK9S2ht7I0F1fWcPh6u5Yq3Pvnm0awGeEiJeOcNLGV2cR6yLr7q+CMIxO+a4q3vCwl3
	mIJSPZDASAncEperBHotEkCEwUXdDfqiAqt0M8He2o8ZatMhlrXr8iRT/RSlVb7wmZTXkCA73ai
	f7OLYoJAT/Ie8CPV02lQ0RNtHyWcwoJfgX0y5OpQyKi9UL9XJHnDQcfD+XjgU3WEa1afXuhEuhS
	lx70ydyli8x82k/nWaeymqfh3EHhkqoiof4qoGlz4RN5uqqmDRsoqhzoMrmGSlZrm1Ato2rUg7x
	HNzDej+Gxph8CKvqRBFXQFpNsucOr+VGuq34Mw77kpI9J7az/A61oxBDXYo7/6YZ8g0PbycWCOC
	oa6dNidnw/l6Qs7Nu4YHz0d
X-Received: by 2002:a05:6402:3554:b0:6c5:54d3:abee with SMTP id
 4fb4d7f45d1cf-6d2ff01b7a5mr4525053a12.10.1798121382493; Thu, 24 Dec 2026
 06:09:42 -0800 (PST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208084525.3879597-1-piyus@iiitd.ac.in> <8758f2d1-8d16-4e08-bc1d-e3df80ec6b83@paragon-software.com>
In-Reply-To: <8758f2d1-8d16-4e08-bc1d-e3df80ec6b83@paragon-software.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Thu, 24 Dec 2026 19:39:31 +0530
X-Gm-Features: Aa3M54pUFrTCPnQAdKKs2-IXONCvZk6rUWsyJNwYc4dPJvCpIHmvBqh4rf6g1z0
Message-ID: <CADq=QSwPfVB4Ni4f-qNnht48febEu+9u6=tyzPgyLOdkCRz9aw@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: clear an open attribute's name_len when it has
 no name
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you!

Best,
Piyus

On Thu, Dec 24, 2026 at 7:15=E2=80=AFPM Konstantin Komarov
<almaz.alexandrovich@paragon-software.com> wrote:
>
> On 12/8/26 09:45, Piyus Kedia wrote:
>
> > log_replay() keeps the name of an open attribute in oe->ptr and its
> > length in oe->name_len.  For a version 1 log it takes the entries as
> > they are in the log, name_len included, and sets ptr to NULL: for the
> > open attribute table and for an OpenNonresidentAttribute record without
> > undo data.  Only the version 0 conversion clears name_len as well.
> > Unless the attribute names dump gives the entry a name, the loop that
> > reopens the attributes then passes the NULL name and the name_len from
> > the log to ni_find_attr() and attr_create_nonres_log().  Mounting a
> > crafted image whose OpenNonresidentAttribute record has name_len 4 and
> > no undo data:
> >
> >    BUG: KASAN: null-ptr-deref in log_replay+0x779e/0x8c30
> >    Read of size 8 at addr 0000000000000000 by task hunt/9470
> >     __asan_memcpy (mm/kasan/shadow.c:105)
> >     attr_create_nonres_log (fs/ntfs3/fslog.c:3091)
> >     log_replay (fs/ntfs3/fslog.c:4926)
> >     ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
> >     ntfs_fill_super (fs/ntfs3/super.c:1470)
> >
> > If the file has an attribute of that type and name length,
> > mi_find_attr() calls memcmp() on the NULL name first and the mount
> > oopses.
> >
> > Clear name_len together with ptr.
> >
> > This was found with syzkaller driven by an AI agent; the fix and this
> > changelog were drafted with Claude Code and reviewed and tested by us.
> >
> > Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> > ---
> > Needs a crafted image.  Tested with KASAN on d70570cf8003 (fs/ntfs3 as =
in
> > mainline c3500c5ef648) and with next-20261204's fslog.c on it.  Before,
> > on each: this report from the image above (3 of 3, 2 of 2) and from one
> > with name_len 4 in the open attribute table (1 of 1), and the memcmp()
> > oops from one that opens the root directory's $INDEX_ALLOCATION (1 of 1=
).
> > After: 0 of 14 and 0 of 7, all mounts succeed.  With name_len 0 the ima=
ge
> > mounts on every kernel.  Reproducer available on request.
> >
> >   fs/ntfs3/fslog.c | 2 ++
> >   1 file changed, 2 insertions(+)
> >
> > diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
> > index bb8d40bb5869..0136f3d5a05b 100644
> > --- a/fs/ntfs3/fslog.c
> > +++ b/fs/ntfs3/fslog.c
> > @@ -4492,6 +4492,7 @@ int log_replay(struct ntfs_inode *ni, bool *initi=
alized)
> >                  }
> >
> >                  oe->is_attr_name =3D 0;
> > +               oe->name_len =3D 0;
> >                  oe->ptr =3D NULL;
> >          }
> >
> > @@ -4809,6 +4810,7 @@ int log_replay(struct ntfs_inode *ni, bool *initi=
alized)
> >                  } else {
> >                          oe->ptr =3D NULL;
> >                          oe->is_attr_name =3D 0;
> > +                       oe->name_len =3D 0;
> >                  }
> >
> >                  goto next_log_record_analyze;
> > --
> > 2.34.1
>
> Hello,
>
> Your patch is applied, thanks.
>
> Regards,
> Konstantin
>
