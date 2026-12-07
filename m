Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624583;
	b=aZnDyICBq0E6a+ha9iO2hxRL4r1bSKahj3Q3NWvhBWuUvvu7SqN3TrseNwF7YkI79Vem
	 i8jdgtTqIviZnJTtsZ8Ifo8H9Bv84k1mt6OVT8I22rZm+gqb4s4jIDU6wnYj1FRbFpuGh
	 z2PnEwf/9/JHQJVDPT84lGA4T5YsDVpDn/Ffbwi//3laevmAqshktWa3iPg3xNBtsktm0
	 edt9X88SMPB6z3UywXWVaFpXzSSIYx1g2265Tg0goysKl3ZEWJdqpPXj08A2YGb9+SAdw
	 p8Gv00GvxbHqT4adlb1uopfwfTsGwBzxNvpPrh/MAdW/f3KsRIJR4zbfIBZGCxXNjtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624583;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8u8RRGo2uBI/iHwk1FXgFyLuxf59i6Z/m4ijijh6PFo=;
	b=Mg83fZnKYbxq3eByV4IKugBFfyxv0hsNNnFaDYYDyTAGkd+zvd5L6xkWZcDe1vsZ37G9
	 rcwR6J/sIkgrUz3apihyDcB/ni4lIlptFdeYmmsAB+lci9tVAYBLmsJBB28Ju27SpRMYa
	 O1e3EEV3olPEKvZ23AFtMHiEnH6qZtDhOoyFEEU+GdpluK91BuexWZvHeaHeTVIMpLNlQ
	 JOC2TikIcTqKRr4KRVGHaQBB2L0kwym/YYo1aosc4M1EQIy61dncYcieSt5xJG6+Skn/t
	 SNa88l2pFgclk1VLJFDNR5Ejx4cDohW8JcQ2vQmCKjZE+l5rap9fFFl4h60LS6osd3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=hSIlOMKs;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=NoPv2yjm;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CCF606A334
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 06:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CCF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=hSIlOMKs;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=NoPv2yjm
DKIM2-Signature: i=1; m=1; t=1796624582; d=talkjune.com; mf=PGIxYXVqMjZh
	YmZ0c2JueGpncW1keXg2cmZpZGphZHp1aWhxbW5yNmdrbGFlYzI0bm5yZnFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PG50ZnMzQGxpc3RzLmxpbnV4LmRldj4=; s=cf-bounce:
	rsa-sha256:FF8RKO3SSAshyCDm7InOtVGcV8kLCq3HaYsvydO6Hog1gX/4EEz1WehNmKSql9LE
	qwzKjIdtD0h3OP61G3Mu4pVFeaO2FYK44s0MUHnDdONSCXnob9tYEqws84h1W254yKyOsQhi
	pT1ojtubjV6bop5DzLUhC6Ka8KHyK7CAOm7cwKka8xrP2FoDp4yXfUXaDTEFGlYdNmDV0Kh1
	L7gWSpISnGyAVSoPjAHgF4uMUxZM95i+1kNaLIisUNNTOW3xdmlg8e0ySi6pMSEMjCRaph1p
	Tp9/JgmPSwE1xqZgRh8ysd1qupYd3Gk2mUV2UiWkDd8NjZT/73kMNUnfDA64Kg==;
Message-Instance: m=1; h=sha256:hDkGZELBSnzV3RFchyorLXulqHCAyLrKXycmAGBR
	TRI=:8f76ySQM1VxSZcLpX6FMMn0LKtYesTEjNcxfsebPnZU=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796624582; x=1797229382; bh=
	8u8RRGo2uBI/iHwk1FXgFyLuxf59i6Z/m4ijijh6PFo=; b=hSIlOMKsc91qZnvP8atJUsZWeEZ
	sTK/tK5XdVyJjQScrE1ugfLm9n+D0kpwVWunU5NwCLOubaLdewErfgXct0uJSKlXD9pyDoxIjsV
	00yVnNQ0uPOZb8asKUNwL8RyW+ySPJmmT5CpGVZHZ7GjaoZvREt/wScREDm83rOz7neGXh1UjOR
	89UtSsajbLQ4hTvzrSyOUktHE/FqStoHJTH7W0WeU5k7PPUma67Wth//6neOUfy1yspey+TIoAi
	fTizUTUc9Y+qSdfqv/uJYB7WwuUzwMeRcxzAYqbFMfeCyVdsaI6WehmpiJ+ewdP0XVAtZjH5BTw
	gSfhvfCW6y+LkZA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796624582; x=1797229382; bh=
	8u8RRGo2uBI/iHwk1FXgFyLuxf59i6Z/m4ijijh6PFo=; b=NoPv2yjm3QiaKcxPB56SwBv80mu
	8eH5H8FteWcEuTNlSzgErEj+M32dt1xM8Bh0rRlOTZ6hPE8gjfYyqfzhtA4SH/teYhzMU24i9DA
	J7fUjwF/60RegPkTP/ju9iwSpFHfo/FwoQrVwS6F1fXsvrBHpBkvniqBO3H4q+mVBYDDd9tJgvE
	2YfUvhCitCfB6HiyDAamNdapVmjz5caLijHUxy5zk1aVaVKvwBQKsMvt70OXHULuvpnx7YuuVGp
	XrCagkTV+uUmCBZzBqlShdP58cSocifsqR98CBbLxw8FY3oAoXHf1T2tGsZgU/VMXU80tvJ23Yq
	1cIhDiQF1BMPfZA==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <9ROauMEaWamI9pkChU3rnKhgV10ghDdQwDvE@talkjune.com>
Date: Mon, 07 Dec 2026 06:22:51 +0000
Subject: [PATCH 0/3] fs/ntfs3: bounds fixes for attribute and index log
 replay
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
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
Content-Transfer-Encoding: 7bit

These patches fix out-of-bounds accesses in do_action() during $LogFile
replay at mount time.

Patch 1 is the main fix.  UpdateResidentValue, UpdateMappingPairs and
SetNewAttributeSizes accept a record_off that points at the ATTR_END
marker and then write past the 1 KiB MFT record buffer.  For
UpdateResidentValue both the offset and the data written come from the
log record.  Patch 2 stops SetNewAttributeSizes from storing total_size
into a non-resident header that has no room for it.  Patch 3 moves a
read of e->size in DeleteIndexEntryAllocation after the validation.

Each case was reproduced by mounting a crafted image: an mkntfs volume
whose $LogFile holds one transaction updating one MFT record (or one
index buffer).  The kernels were KASAN builds of ntfs3 master
(6ad211033e), x86_64 under QEMU and UML, plus 7.4-rc6 under UML.  With
the series applied, the same images are rejected during replay and
KASAN reports nothing.  A control image that replays an in-bounds
UpdateResidentValue still mounts with the update applied.  I have not
tested against logs written by Windows.

The series applies on ntfs3 master.  It does not overlap the log replay
patches already on the list (target_attr and redo/undo range checks),
except that patch 1 edits the same SetNewAttributeSizes condition as
"fs/ntfs3: validate SetNewAttributeSizes payload length", so whichever
goes second needs a trivial rebase.

Found and written with an LLM coding assistant.

Mar Dominguez (3):
  fs/ntfs3: don't replay attribute updates onto the ATTR_END marker
  fs/ntfs3: write total_size in SetNewAttributeSizes replay only if
    present
  fs/ntfs3: read DeleteIndexEntryAllocation entry size after validation

 fs/ntfs3/fslog.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)


base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
-- 
2.53.0


