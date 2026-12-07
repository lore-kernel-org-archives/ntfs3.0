Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625005;
	b=B7375sVzKXptz3wQvFtSCpREQcu8TQIptwwfAxLdM4wGUkU/YtcHI40oEGY+ByAyr8na
	 poNMY8J/HqJOJ9S4UsylP9poTqMpxDMif+0mceky8tCW/Ki1uwz+dh1iOJhuxiNa+YPVP
	 KxbaQzEt10xilzSJAGulMFBFGEMkGtiXHnbF6fyfcthkdcVnpRFc8PhMs+1YJqDcNBbTY
	 ilJLY0eHLe+ZYWI7W1XxXxwhUKP4yUoRgzzLAoHea9UrseZkKGW4Hh6H6aErXv85fmK3u
	 WU5qX+RuAtuSRdYFndaH71ptGNUW2S1WD3PZOFFov0h8G02StRBNUFnit05qM8Q90KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625005;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FINh2OomA6jDl5Gcdpz1ltLhbe2i2XKizhXXdv/xxjI=;
	b=TYnCPV2iqx2KMlfzcsqQCgkU0rth35tg8pt553UBRclsuoK06i9BdToD1jbrlRbvhn79
	 qLl4jZvQo05v4wGmSGJztB88nHUi++WNcOusEPOD8ZMkV9iO3bfNO2boFBjmBNuIOSCGU
	 2P+t8tGtBlle0k27IwV/n5aNOZNeuPllAv0GZX2D3lvSnXzQUjYnAPAhrK6eXNq7Tgw3/
	 lffYPVF4XKBl6CANNKMEODYN0I8Qv7d9py6gwg3E2TXMTnbR21I+HajB0N+lcpzFWsvf4
	 ovkkTrg7mkNSqSQ0ht7zLrpsb0whXvJsMSlF6WJkT3JgGxowhy0PxVmIGDMNLQC3hNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="U/YuNjIi";
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=HsmxPaH0;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A1D606A336
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 06:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A1D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=U/YuNjIi;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=HsmxPaH0
DKIM2-Signature: i=1; m=1; t=1796625003; d=talkjune.com; mf=PGIxYXVqMmty
	d2N6MmFraWF5cGVydXBuYjZiZ21nYWJ1bm1uNGw0Z3p0Z3Z1azJqem5menFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PG50ZnMzQGxpc3RzLmxpbnV4LmRldj4=; s=cf-bounce:
	rsa-sha256:PP68+hL931Od4xUtZuB5aJlTDs0BKvDP2qnHtCwWQ22kQR4vMXm+mUSWWiGgNnwY
	642Sdr432nXaZRKxHCR2PMr7OWRDYaTZW3GEN+D0b44HWzXLNUmXSj5AHFJ3CbwnSkDrCNVj
	tprdolKadZEwPGMm5OuMmu9fg1Qs9UUnMVCBrZ/+EdaxKj2ESnzGFeDeoc9cObCvI40n12ni
	ld01k9zTWs6/aUdACTeNgZWTUgztKeNbBwc0+Z+HyCuxbnCs7LEKJ7I+Wh2/YeZl2mrBR+52
	gNIJabbb660OLlrv93QhDgJujl2C/KrBV+kryffmwZiGWiNQAmo+eMQSKs+qnw==;
Message-Instance: m=1; h=sha256:rZcHObGdpWwDWIKfA43DCCh5Q16JzWrOrDB5saed
	7fc=:Bfv+9h8Ij6A7J6pPhmmiONn/As+/arDDgrNoUFLnCOc=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796625003; x=1797229803; bh=
	FINh2OomA6jDl5Gcdpz1ltLhbe2i2XKizhXXdv/xxjI=; b=U/YuNjIiUPwJWa8EIES/tPUq8BA
	AZKW98544r7JdPsI3Sk5mh2qC/t8JcBJuH8PDuoPF3xdUGFJjgD3ylPq2+fIsml076tffyuKVUR
	Ic5rBEtnOmvtQGz52Lq6PXUIlRIkQ/rwpZCblf6JJ4Mtr77hTHEPsOcqDC53KQM50f1wBO6kZUC
	GWF4pCXkRGtfcn4AQtUBI2YngLHQ3cEpkdCFbLD2EXcwyz97RLTrpuKQLL9L/+MdpLi2Vkf/7GT
	OLORzTxOZy0mE2xXPSmFwyCLNXSGNXpFmM0H8TCzHqZUJR9cRBQW2W7r1oTQGkoHHlCT7wIh4H6
	URF89XZnTU7Ta0g==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796625003; x=1797229803; bh=
	FINh2OomA6jDl5Gcdpz1ltLhbe2i2XKizhXXdv/xxjI=; b=HsmxPaH0bajxFawCPLEUYrow876
	0Zve20rqOAJ2WtctMei4XqsLKH//pAgcs+OloS1yS57R5t6CVeHgqbiYVCSKXyTpCUb8LBKGRwW
	hfVikM195yNlDcf+IAOTymc5R6kRC0FjhgSqHHO6Efw92I6Qn1EqkFD8Nm3jmlSsyz+1n8EijP4
	fMnyEo67z/abLlRIkGO3RXm319/a0zNqt7I/Y+Yc9H6qyXAzhlYryHN+7EzHJWo7LEp80mAyeaO
	2SoW5bJjS0X8PtbqO6sEp2mXqMFgKwdFnYQPXznyBFg31h/2/lJ1DJ+GUqAVjuHSoVbJuRMBbQ6
	Lj/cBDzMdPpHLuA==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <uAPqNHSkRPp2oPkctZywgqO0ciCzxaZxUShu@talkjune.com>
Date: Mon, 07 Dec 2026 06:29:59 +0000
Subject: [PATCH 3/3] fs/ntfs3: read DeleteIndexEntryAllocation entry size
 after validation
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
References: <9ROauMEaWamI9pkChU3rnKhgV10ghDdQwDvE@talkjune.com>
In-Reply-To: <9ROauMEaWamI9pkChU3rnKhgV10ghDdQwDvE@talkjune.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

DeleteIndexEntryAllocation reads e->size at ib + attr_off before
check_index_buffer() and check_if_alloc_index() have validated
attr_off.  attr_off comes from the log record, so the read can land up
to 64 KiB past the index buffer that was read for the operation:

  BUG: KASAN: slab-out-of-bounds in do_action.isra.0+0x7633/0x9a60
  Read of size 2 at addr ffff888003dfb010 by task init/1
  Call Trace:
   do_action.isra.0+0x7633/0x9a60
   log_replay+0xcf97/0xd9a0
   ntfs_loadlog_and_replay+0x3f3/0x510
   ntfs_fill_super+0x122f/0x45d0
  The buggy address is located 16 bytes to the right of
   allocated 4096-byte region [ffff888003dfa000, ffff888003dfb000)

Read the size only after the entry has been validated, as
DeleteIndexEntryRoot does.

Found and written with an LLM coding assistant.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/ntfs3/fslog.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index f2859d0872..10ac25f840 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -3773,7 +3773,6 @@ static int do_action(struct ntfs_log *log, struct OPE=
N_ATTR_ENRTY *oe,
 		ib =3D Add2Ptr(buffer_le, roff);
 		hdr =3D &ib->ihdr;
 		e =3D Add2Ptr(ib, aoff);
-		esize =3D le16_to_cpu(e->size);
=20
 		if (is_baad(&ib->rhdr))
 			goto dirty_vol;
@@ -3785,6 +3784,7 @@ static int do_action(struct ntfs_log *log, struct OPE=
N_ATTR_ENRTY *oe,
 			goto dirty_vol;
 		}
=20
+		esize =3D le16_to_cpu(e->size);
 		e1 =3D Add2Ptr(e, esize);
 		used =3D le32_to_cpu(hdr->used);
=20
--=20
2.53.0


