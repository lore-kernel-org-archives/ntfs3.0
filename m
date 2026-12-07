Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624889;
	b=1zAlxOjfAHObHM9OfEnX4MEOUt4YZKga/zAyQkZmFI2flooR8wCO2grjIRXACS1+Tzij
	 b5Sp8zyqXM6wmI3XeyvsnFQeldhO/T5Iu1RSy0MC6du9kdTYzkOqzgEyJHhVcGkj5wWPf
	 EW0ot2PU923l1k0sJOtF3RTBONt6YFsfVPOKGjiCS+EMTBzeF8UaPSziONXBl8vDwMhpr
	 4YPXcE1JQxGh8PgoLMhKoF6DgshKTr2+umPZi800nEr+b5fPx/qPxU6N+NJ68KryZQ0bh
	 FZDgjnUUdAVLZmVE/gdt22YjKVXgJ6vjHeDtxQzt1ZiVzthvsCqWtrWaQ4hBTOcwcSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624889;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MS1E4FGumhDXrinnmk8y9YWnCWMvDorL8pmWpPcLUVs=;
	b=ZhKGe07Rzd97xYbeeSgLSHcJtjerRxGvvzkQPG9ySFZ1Dkka68lXRdCr3t0/7DBWW3A1
	 n+34IyIziqwWlqEvsVNyC8n3nKW7Q623MWz2lJo7OEdKZzxbz+85BRdL5PqM+nlBmfhCI
	 QxeNQQhlmZSXG6kOYeWI//TU72OU7LMQb19xJjaMIZLQq65GesOfwOlazx65Nj+wmISJt
	 QNGcJRV0i4P1VywnDYcfTAMDeNe0S/0uv11MZ89c38Bwa4jg1TjhUQyaPgt1Dn0AfNukb
	 If5bI7k8JnOt9Eo2/F9LMDDSM4nf9l1QOZNKHMwhJPzG5qJNLH1WSiLKob58TItWRnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=YGDRti5s;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ibHOVRQc;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD85606A31F
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 06:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=YGDRti5s;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ibHOVRQc
DKIM2-Signature: i=1; m=1; t=1796624889; d=talkjune.com; mf=PGIxYXVqMjNr
	cGlzeXI0d3Ftamc2enphdmJrM2J3aTJ1cG5iMmN2anI0NGVoM3Zpb2ZxZXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PG50ZnMzQGxpc3RzLmxpbnV4LmRldj4=; s=cf-bounce:
	rsa-sha256:aU+1D4k+pkGOCSq26pMI5Jkx0m9AbXBHyNxuNJJm7Lxgu8cZub18T3oVoeIH1gi+
	OW7EshK2k5uoYsdhEsn7eabUffwxnsqAt+f4qOvbJQCOcuzO0smBNaysbWX2bLRD1J+m2kzG
	EPw4AdNMrVU26ZI+wgHwx6QG/dCY7V9ddWYPJhlM8O5H4R5g6PxEm56mLat8htuWp0MQYYAq
	KHnSMrdY2tn36vDfbqVdDS2a6suqyx/+0pLs7oNEOHXN82fjk3YvKn8EzWcxxoUiu1QSogCs
	+KKK4cdyMXkMeiWmOhvRS1IP9equsd6IENuXXeZNq/7MtB/RJ/OnUpTgBBN9dw==;
Message-Instance: m=1; h=sha256:GRIbjBzB6CF4jsDd8xYGDEB4Ev1myUYWbZwELAGc
	uEc=:M53/OHo6FlJ7W89OIh3yIKeTeYxkjkZdQhD7h3qBvro=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796624889; x=1797229689; bh=
	MS1E4FGumhDXrinnmk8y9YWnCWMvDorL8pmWpPcLUVs=; b=YGDRti5sR+RPLOBfOkidhcYQ2XZ
	1jvCtsD70HEdnDTh4Qk45QPkNBTKPq9elddwAOiw+AGey+LD5y2sc8vBTK3HiPuQqRSQRyWOw4n
	EeaR4ilmzXIb4gJaMAzjKbhwFYl5iRDObXZoDo4BD0i7GxkoCAes/ChMaNUT1LLLVCTGth3o7om
	AZIF0+nniUSB3DItpOGmAZjp49oWxrc0PuzOoJp9Hu+5uhlOY+hdlaZ8LJiYuicASw7EJHrt2BY
	YZmS76QN2RScGZB15cPO9IhM1RBqPNrtj0txmc4hVo7DMSyyo94ty4ZOxu7Sq505gnQol0V3jpg
	vcEhf9uEOOL7Ing==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796624889; x=1797229689; bh=
	MS1E4FGumhDXrinnmk8y9YWnCWMvDorL8pmWpPcLUVs=; b=ibHOVRQcvTUNyj5+f52UQ0kfah+
	7pekuyy+MZZzk2uPT96CO+RlM6JdvIThFaVNHffYZzgqZwgSk3J39IPudCvhlVW2srY4iDyhPAF
	uYQqCA+eI+lMTbUJmifRQo378wBVW4tz9AEjeR4OTRgKjpZo9oofrj/oeE93/CoKBFHs0QK9jAx
	dD9xJJ60PoPltOKBT0LEYZrs+seKa2X/EaFoxuL0Qr6+sGe0wivbqdA5ymLfJFsNkPLzlxNZjRd
	QI1XzLFh442SLGQk92uqRFQjAqRCvXNU48EPJ6AiGreESz6SEneLZXyLAXXC8L9R79NvhkNayPH
	2v6JhpP/EKLLVDQ==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <LWV1HoSELQM79j71nIE08lV09CG1xKwT4fNy@talkjune.com>
Date: Mon, 07 Dec 2026 06:28:06 +0000
Subject: [PATCH 2/3] fs/ntfs3: write total_size in SetNewAttributeSizes
 replay only if present
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <9ROauMEaWamI9pkChU3rnKhgV10ghDdQwDvE@talkjune.com>
References: <9ROauMEaWamI9pkChU3rnKhgV10ghDdQwDvE@talkjune.com>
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

SetNewAttributeSizes stores total_size whenever the log record carries
it.  total_size is at offset 0x40 and is only part of the extended
non-resident header (SIZEOF_NONRESIDENT_EX) that compressed and sparse
attributes use, while check_attr() accepts any non-resident attribute
of at least SIZEOF_NONRESIDENT bytes.  For a plain header the store
lands in the next attribute or, when the attribute is the last one in
the record, up to four bytes past the end of the MFT record buffer:

  BUG: KASAN: slab-out-of-bounds in do_action+0x1691/0x2806
  Write of size 8 at addr 00000000809cebfc by task uml-init/1
  Call Trace:
   __asan_store8+0x76/0x78
   do_action+0x1691/0x2806
   log_replay+0x5699/0x6256
   ntfs_loadlog_and_replay+0x228/0x318
  The buggy address is located 1020 bytes inside of
   allocated 1024-byte region [00000000809ce800, 00000000809cec00)

Only store total_size when the attribute is large enough to hold it,
as mi_enum_attr() requires before it reads the field.

Found and written with an LLM coding assistant.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/ntfs3/fslog.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index 6d40dc26df..f2859d0872 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -3561,7 +3561,9 @@ static int do_action(struct ntfs_log *log, struct OPE=
N_ATTR_ENRTY *oe,
 		attr->nres.data_size =3D new_sz->data_size;
 		attr->nres.valid_size =3D new_sz->valid_size;
=20
-		if (dlen >=3D sizeof(struct NEW_ATTRIBUTE_SIZES))
+		/* total_size is only part of the extended non-resident header. */
+		if (dlen >=3D sizeof(struct NEW_ATTRIBUTE_SIZES) &&
+		    le32_to_cpu(attr->size) >=3D SIZEOF_NONRESIDENT_EX)
 			attr->nres.total_size =3D new_sz->total_size;
=20
 		oa2 =3D find_loaded_attr(log, attr, rno_base);
--=20
2.53.0


