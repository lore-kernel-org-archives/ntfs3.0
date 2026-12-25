Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798236560;
	b=V7EF3jP5FkChIcTwSO4kfwnzuIO7+fETm1qzAL6SVwYz0NZQm1U3KSGvatnv60uXWSvE
	 Qh3xTbBIA9G03Bdd5C5LJD2I1FAdWXHlcxtmlwjRYNfGEP34Pe78Pi4xpSeUdFaRIdwbk
	 ADJ6XZ52KvM8PwA6Lezqshso6D/GQAD9pmDzBsflkUBCOeGNigBlsTyBbj+yIH174gBxH
	 OE+whfKVQrh7aXYdBGiJOKnipT27LhPU+d19R92XPTQ3G3N397E/QLURrwkIMusm7chPR
	 HwMdnHqY1eiQxvH4o185vyMKv76klby1rBzyY979toBquC7mDxDBFT7VlNq3IhlTAhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798236560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gFPPgqrNTNp2cd+8mZzxcD5UTVyogXaaKRwSoqHI2w8=;
	b=z7IrmwQCmmIV4qGRqOPPbEWWtT7PTePw5P2mFgIxwPhOkOdwjt3DtJ7xQDrALXAR9HCZ
	 SI/8CD7WXxz+zq1LCDQtXSfYEROEOO1PFK+SorBNzcsiDObyOJmBX1gIQ1iv1hbC4916s
	 dfAblSb9AcI18rZw290l6VzBpYgzgv2Ud8qE/dck9QVANTuxhfIvCQwwS8llQzjK59+vF
	 T+F63/XFM1FBBahvnMTkWSdhl0HK3XKM0IBp8pGlEogCbKPYxpX8tsToTsgyUhKta+QZa
	 UF9frOEwvYXcD0FgpgO0g0oy9SMYx++olQ4nmHtJTbCa+Nq8KClL9IjPeJ7zLAuLV8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwN05QZk;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F25606A31A
	for <ntfs3@lists.linux.dev>; Fri, 25 Dec 2026 22:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwN05QZk
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56078cd1033so56250921cf.3
        for <ntfs3@lists.linux.dev>; Fri, 25 Dec 2026 14:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798236558; x=1798841358; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gFPPgqrNTNp2cd+8mZzxcD5UTVyogXaaKRwSoqHI2w8=;
        b=vwN05QZkJHjbIyZ5XjtBg+1g947ZUoM+jpPRQmualNA9GtdmOLo1y67RCDDjqAkd4+
         OAi7KH45JSEbtMQls6MFupcHHUbkch+fx52oGVZd9VD15qSZypZnJDXbLgmVC5u4g8X0
         9sCvS1MVuSA2nMpFH7SCTyh4aiBRaf6STJqLUCoJJjt1k2ULw6CCrEQ6nikb1YOYZOQH
         yTl/CmT8981CxYG/PyPyGq+66SITH+aSlLCTuApitF5jqTRslPDMeTAyYudVkgRM702D
         WNRE4kctthDMJbvhMXlDUklneZ+pZY3lNcRlpoYCDpxXWy5HQJICVGNp/cVCdVd0wg3v
         PX8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798236558; x=1798841358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gFPPgqrNTNp2cd+8mZzxcD5UTVyogXaaKRwSoqHI2w8=;
        b=z1hXDDbyEOyfn2B6w4o78d0+d19dm6l/9uooGNYlLq+dtMwYVCIg2xnochgqgTSuIB
         X1L0GRgPL1XLhPn+ZS34KolkW4d2Al5J8wilSXWlSBG4ti2ZY99SxZpqc41Qdz85zDGl
         4Delvmk1Ge3wDuffBhaeHY3cwmqPNYpZnqy7MV6kxwvofgCsccIKwHc4qJ0QEDna5e2U
         KSd2wblLQ0pTy/4EFy7RxkCpmze09+ahxH9wlOn7FSAomZGzcxHQOW25vcvPO/yEKnAe
         G+CMCPg1PW5yYXVHHsfUP3wUcZOERFXh92Yu2EWtyRXYeXcEbfkJ3lEjtnus4ZYzkH2d
         jsUg==
X-Forwarded-Encrypted: i=1; AL+hErFbk+sgMns74Odwo2TbCGWeXfB86ccrNF4pNIbef+3WGyuMATJfprBI7HuwMgS2F9BsMURn4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGI7/wibGHwWuGnRsvjF+stBcXoAUziqiGsTbR6COlEqQMITx9L
	iIKVmKKrAOg3IUjkKdDOD/OTpXM0v7NFs+Hx6bNrgyxTsOGz9V12ayxKg4iHVg==
X-Gm-Gg: AZFdTZcel8+MJ7vi3MxCnAaKSep+uohd/8kMJ0J2Z01e4KDhRtnoR//6q9HFDF07vfk
	9MBwR6a2zFnsKTPBto+G/HrMYuPIwQ0HiuW7ErqOwy9Oj1zKKrv9qU55K8WGMVw/sPZ+UEO9Kyb
	uBY13gt54zj4JleP0sgYOL/PutldAi6hfErr3xQUR4B3HDk+NGWYcZrm0Sxm6NJzhlVgqtWLpug
	ND+U41haDlZfwjNXpBba2lJ6Qqb+6gq7dnGc7mMJIx7nFw5Lwz9d48RJ9AqoC5RkI5iggor4rGl
	nNsHZ0kUj4BNGBznBIE9YAhKUwT7YIAwt/V1DFvI+kdu6dq5bBnFhsEAPo45wfinIqdgIJ1Pg7s
	mFlP911wf5UzsQRwvOdGbfsE5b8NSbSCs9C2RVC9C1uUi0sbonqJKhTyN4gr1a2L7fhf7I7tucT
	S8DT6c3lYoHH+Z/g4wl0oDaeZTN8jnyccgHNRkP4+1/M3HXmc8IgfBV3OLmxpW6mIA84HoQuwHj
	zNvy7ua2nf8iAWwradhh4SSCdCP8zy4aSai7CRYadUraKBPmlqtKyXBCKzOAFt6zT7L8ft28oTu
	w5Kq+jQW/oBc4KrTEi4dpeDO0fwerrBfXxt5j4se0JkBZlunHGnbKtG2Mu/UGnELnnStK1K/AiU
	kdljtG2ZdacO6v1+wBqrSWJk/NJ/vXXtaOjR+xdQg3C2kgOJEiJvrOFYFLba5sB3FH8//yaOqZE
	iwHV02FQTmQg==
X-Received: by 2002:ac8:5d13:0:b0:560:36bf:21a4 with SMTP id d75a77b69052e-5608ed62fa2mr210667671cf.0.1798236558515;
        Fri, 25 Dec 2026 14:09:18 -0800 (PST)
Received: from battlestation (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265e81103asm41124086d6.22.2026.12.25.14.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:09:17 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>
Subject: Re: [PATCH 5/5] fs/ntfs3: write the MFT record when a named stream changes
Date: Fri, 25 Dec 2026 17:09:09 -0500
Message-ID: <20261225220909.480334-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224-ntfs3-ads-re-varone@snowrabbit.org>
References: <20261223111144.998658-1-rich.varone271@gmail.com> <20261223111144.998658-6-rich.varone271@gmail.com> <20261224-ntfs3-ads-re-varone@snowrabbit.org>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Showta,

Thanks for testing the series so closely.

On Thu, 24 Dec 2026 21:00:15 +0900, Showta Ishizaki wrote:
> I saw this by writing 1 MiB to a file, calling fsync() only on its
> stream, and copying the disk image right after that. In the copy, all
> 1048576 bytes of the file came from a file deleted earlier. It does
> not happen without the series.

You are right. I ran the same steps on mainline 204d9a62039b plus the
two patches named in the cover letter, with the default mount options,
five kinds of file and two sizes of stream. With the series, all of the
1 MiB came from a deleted file in 10 of 10 cases, without it in 0 of 10.

Konstantin, please do not take this version of the series.

> The diff below, on top of this patch, updates only the valid size of
> the stream in that case.

With your diff, 8 of these 10 cases show no old data any more. It still
shows up at least in these cases, and in none of them without the
series:

- The file had 512 bytes, stored in its MFT record, before the 1 MiB was
  added. In the copy these 512 bytes come from the deleted file. These
  are the other 2 of the 10 cases.
- The 1 MiB is written with two write() calls. The first half is old
  data, in 10 of 10 cases.
- After the write, ftruncate() makes the file longer, or the file is
  closed before the write() to the stream. All of the 1 MiB is old data,
  in 10 of 10 cases each.
- No fsync() at all: write() to the stream, then to the file, and close
  both. I recorded the disk writes with dm-log-writes. At some point
  during sync, or during background writeback, the disk has old data in
  8 of 10 cases each.

In all but the first, the second write(), ftruncate() or close() has
already put a larger valid size of the file in the MFT record in memory,
before its data is on the disk, and writing back the stream then writes
that record. I saw this in a trace. I have not traced the first case.

On the current ntfs3 master (3399c2334823) with the same two patches,
mounted with -o ads, the series as sent has the same fault: old data in
10 of 10 cases, without the series in 0 of 10. I have not run your diff
there.

Version 2 will keep your idea: the valid size of the file is left to its
own writeback. It also has to cover the cases above, and it is not ready
yet.

I would like to add this to the patch, if that is fine with you:
Suggested-by: Showta Ishizaki <zakinko@snowrabbit.org>

An AI assistant (Claude) ran the tests and drafted this mail.

Thanks,
Richard
