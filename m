Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272180;
	b=YW+VB9QHl8KXdKz+xXHuljQq069VMzvb3S7rxrFKGgBO0IMoPNrg0NNWp67yylwrelNJ
	 Q93xKqJcdoFPsqymIcd4FTdRQMS8eBKduumSEEUldKljd5xihQwbVpzjfuPCjuroQgcev
	 SrWpM/vGDccEcY/5mwFNa3nJJlD/De7e8u0QvfxEWuLBc1LZlrTmHogLTA/nlwjI8Fd4t
	 eRL5EHo1Yh63oVSu+zXcK3grF9sAEB27NTFY5UNJ0Vf+Ck8zxAS57O83nHTib3knwwtSn
	 Tv3IKAxO40ezqR+aJDNS29pV8ZM3PtTTM0iJSJABFln+MMRq16ykE7J4rVits+v524g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=zwTZSKJ0M3NeFnfNsA0EQZC6WYhIWXOJ9geCnGXHIao=;
	b=V0UpeuoSVt+MVcG+Oeq7FYRgW+1Z1egE7MNCnpYGiMXRRHFkd2bTfWxbf6W82OLRlQiz
	 2UHYJexIPy45bdc+TKxQk4A2wSKbKl9r/AfFNB+a5VfCPtGA3CWXZwNyMgpafkM/wt8Kr
	 4LMFgwL0geqGkr0fbk9WNUykk7u8aHOAG6MSck+tsNE+GBBIb5dgnUitOM06YB95wXPmN
	 7XfgDuLzVUyQKJQuo7YEjrlLazZClTJK0c0Nq4oQiwbsxC+dEnaeOgf8OPrxMQUGEdryR
	 iJrCWRua9KjFvtga4KbBGkXgL9ekCNmBnGeyTuVa59mS4GhogCQExvN7vlZau/JQd8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QAueMzBB;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55AE606A31F
	for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 18:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QAueMzBB
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso5210975eec.0
        for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 10:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272179; x=1797876979; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwTZSKJ0M3NeFnfNsA0EQZC6WYhIWXOJ9geCnGXHIao=;
        b=QAueMzBBdXwzrvzoeMmMs7YMZ2WlVp6ruAMAdG18eA5U70V2ZeckI3K56vUV2DKLmq
         e7vMPR93Fgm5RDbKmAbw8beYtqINszoEvlGrdQr0/Xf96pYCWsxoNV/M7rco1kxY8KuL
         +5Q6Wgs+rFvMpGDO12JeKvRZLI1+JdAzb/fhGs/G1H4F8GMfFJVoYYl9GuZ6XYeW0y+F
         20X3B564o5MPwhxIKygfaaUFsuwqzjy4A1GVaJgm3zSkReIdCyWSojztH5Dx+dY6gSPD
         2/K3wNoACOK2mqtmtiKqiW4rasHqcG9pYdvoHAOHWm5qzpnSZxNX3lVfCQ+YyewSofJ2
         UyNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272179; x=1797876979;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwTZSKJ0M3NeFnfNsA0EQZC6WYhIWXOJ9geCnGXHIao=;
        b=thsLed1LNlyuBhffL1MozOnGlKcq7h3y3faTOhOutcuHsib7JhEBZEtecd6BSottq/
         kgnP46+yOtkjxFVd2DPvei6MbzqAxfMu6IbSIX+fvxvnNAmt9jKtA3XUqtjfC7ukDSxz
         NTqJuiDfRBDtKO8sqTYmhoqrpf4hJcb2z6hDim8mQ3+101hxsMda7fUsH9pg2cqw9MuA
         X2TAzWedMRxiqHBIejhV/axYviZZB0tbpYDUPUGLYpwTDeis6j3kv16gigJXOLrk6W07
         tx/pzn5btbtf0yO5ddbOE5DXR6fXMAzdQemR0ih+krPHejC/feLkNzSMGezce8TVR8cf
         SZGw==
X-Gm-Message-State: AB4q+uGErvzIKhBk78U4X6ohZzUuf2z5lBBJjFOlBiQplyRa3sLCzmdu
	okjgca5M+AfMQG0w99a5lyFjiokq6zNHv/6MQHJ1NfWNekHX59BPk1Aq3WC9+Hm9mmy6+ohBdVQ
	4p1bVqdWB6Q==
X-Received: from dybpn10.prod.google.com ([2002:a05:7301:438a:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:2c84:b0:387:47d9:aa0e
 with SMTP id 5a478bee46e88-389f6457741mr9136906eec.31.1797272178468; Mon, 14
 Dec 2026 10:16:18 -0800 (PST)
Date: Mon, 14 Dec 2026 10:15:34 -0800
In-Reply-To: <20261020003506.1010276-1-shawnq1@163.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261020003506.1010276-1-shawnq1@163.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181534.539573-1-irogers@google.com>
Subject: Re: [PATCH] fs/ntfs3: keep the ADS run tree when reading compressed streams
From: Ian Rogers <irogers@google.com>
To: shaos <shawnq1@163.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Oct 20, 2026 at 12:35 AM shaos <shawnq1@163.com> wrote:
>
> ni_read_frame() saves a pointer to the stream inode's embedded file.run
> tree and then changes ni to ni->base.  The cleanup compares that pointer
> with the base inode's run tree and calls run_free() on the still-live
> stream inode member.  Reading a compressed named $DATA stream therefore
> produces a KASAN invalid-free in the normal NTFS3 read path.
>
> Move the run-tree pointer assignment until after the inode has been
> redirected to its base record:
>
> diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
> --- a/fs/ntfs3/frecord.c
> +++ b/fs/ntfs3/frecord.c
> @@ -2282,7 +2282,7 @@
>         char *frame_ondisk = NULL;
>         char *frame_mem = NULL;
>         struct ATTR_LIST_ENTRY *le = NULL;
> -       struct runs_tree *run = &ni->file.run;
> +       struct runs_tree *run;
>         u64 valid_size = ni->i_valid;
>         u64 vbo_disk;
>         size_t unc_size = 0;
> @@ -2292,6 +2292,7 @@
>         CLST frame, clst_data;
>
>         ni = ni->base;
> +       run = &ni->file.run;

Confirming we independently caught this exact bug via a GCC 15 x86_64
allyesconfig build with -Wfree-nonheap-object (with kfree() annotated as
a deallocator):

  fs/ntfs3/ntfs_fs.h:1047 (inlined from ni_read_frame at fs/ntfs3/frecord.c:2512):
    warning: 'kfree' called on pointer 'ni' with nonzero offset 496 [-Wfree-nonheap-object]

Initializing run = &ni->file.run before ni = ni->base leaves run pointing
to &ads_ni->file.run while ni is base_ni, which under
CONFIG_NTFS3_LZX_XPRESS causes:
- out1: if (run != &ni->file.run) to pass the interior pointer
  &ads_ni->file.run to run_free() -> kfree() (SLUB corruption / KASAN
  invalid-free),
- line 2477 if (run != &ni->file.run) to mis-dispatch LZNT frames to
  decompress_lzx_xpress(), and
- down_write/down_read(&ni->file.run_lock) to lock base_ni->file.run_lock
  while mutating ads_ni->file.run.

Moving run = &ni->file.run after ni = ni->base resolves all three
inconsistencies and eliminates the compiler warning (note that
ni_read_frame() still looks up the unnamed ATTR_DATA on ni->base, which
is a separate question for compressed ADS support).

Thanks,
Ian
