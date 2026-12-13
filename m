Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175530;
	b=TiLpNwH6HCndkiH7zRy7RAGPeL5F7wcX77lZoWBGOwrrnSRolCaQbudIKonb1otdpyg/
	 eghxWxE6EBsQRhbv5iibiMZnZMBk0W68oYPUIuGaXVamGeNTUtEflVWldI2S64eBhGRLw
	 +nYVUakjSKiZ5saXbcmt+/GkrUd3GLQ0E8Y84noy9IeVBH42zNPxEKWGsramugifb8TVK
	 MLCbIM5GXybpW1Qw5vJBVFn14MGZ0lwGNoznRDmnMJr54TskWGAmwkhURD7Dme9/WqRQ4
	 4fGkvWdIfxPmKBAs2RQOeQVHQxzvj+lBm+J62Fb30P1jRFcEIXpki0ZL8wZs2mTkNUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
	b=qNt8PlT1tgfdAEhn1YyilGzrxpG6yg9O4mmM1qyHJNTIAf/1qQyvxqnfGyAM6w9Cf8uY
	 RAs2TgZVU1681e7v6odKZP8i07a0SCVL6whWzDK5LGsGyNYh3ReRGyiFfq6n7rnII0URg
	 CEvGe3/xcFQAvSdxhWKcGdF09Pzek8jA56PjY0k4sKysmy/7//rxIGj/So3t27zTtCUlf
	 aw/KLxXJzjCKMfeQD8goW6Jryudhva/+N4lNS6nC4n6McrU5hPSkBhoWNpN0ezcV873o3
	 IU5sanLxMbiWvHoCaQH0IszRAY/S212VTJs90W5YahywyQ0+SHRPGoLkjKnBqUyk2gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lXrnFwZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43F7606A327
	for <ntfs3@lists.linux.dev>; Sun, 13 Dec 2026 15:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lXrnFwZZ
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-53b7a2ec68bso180947b6e.3
        for <ntfs3@lists.linux.dev>; Sun, 13 Dec 2026 07:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175528; cv=none;
        d=google.com; s=arc-20260327;
        b=RSWYwMIKMnBX0VgpxHWiIA4joW2zoiPTkSnQfu6np1iA4kobDSHPM46GxF9u2xP6Ga
         zIChbV3scYbhkiZJSrH1l9lyNuA+GW0WZlHD5E2D6WPwM23cUQcecH00m1XHZeCkxDR2
         flUojoiSDTgZMY5iRZctI1kpLkb3N7I7xeNnrRQmNq4BccDjDpd1UQGXCYl5Qn5beGiL
         iFLEdUy3nE66dBfyRodWvU/IVbTisuMUFHm4AilL9QWBt0Ec/YRFgni7GlRMl5qFM8Qs
         TpuHg194LWrz1S35wmUC+5PAZKQzEXQoVxwVN6mTSXlJ5+7OYFnRuz4fy5LHBjmm0e4/
         ph8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        fh=7mGc8tLqJ0Civ4xzFCuu5KkKpKC/YyEuh9gUp2W72aM=;
        b=Jbne8B48t6pCcpKXdxRxjHGKbOWMOzbg34Qq26kDQxvqt3Y7pZrbSW/5TRaRxyvrEo
         SWaGFSDbku6b9HqCdR79CwR8EWOCUfbUVNE8//p63DwpT8sW8vjf3bBoONzrefjVi6es
         AtpB0/kJSu42a4aHy+WTeiheZo2FezqCDYaFwQmQ2NYpWOEKVw0hWw0EHp2gOcoewjt/
         NM6vJRIUj+r73pq824X4QTyPakg7w+AXyX83zUIblRqAemLJ5rAof3X5PWO4IOENzVhO
         LjleR0KI5zHmEzC8cYesgQxFoQUAVMVBT8lMypShYI0coZ7nCwhsSZa+yGpbh9IrDmdn
         SK4g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797175528; x=1797780328; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=lXrnFwZZzmIPSY0y/Jv7kvwBXkGfXj7tDiHBgNXw3Kfc9AJKzfLtFrycM0w2z7s5td
         OebbAObpolwS3aDyoc/uL+fPoUDVbJ191KWJJjSxHa2maYBUzc5i9v0ZYvMpJHlcFl8/
         EaKeG1lu8bbKwfFN89t0wKTeVr0cQpgk8lxcVS3H+0bC80vmgsTT5svwrAfHDibf7vNW
         3UiIFg1SCzS+SxR8M7ju0UrRKPO5C1oehrKaiNZarN6iSuSq4CvzwVBUJIk+FxLcnGFI
         yQ2/9jlQnPdPd/JAvAFVIUZfhFFJmoCZDPuSWMWRi8o81cK6m33Ac8UJnQuAIaH+VY2y
         3TIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175528; x=1797780328;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=d8M45UuXVXvi9uC8LQj4U7H84qi1zpPKjL6O+RgLo/qZGleVfFgnFaxTKMo7eEF41j
         ILcA4QQElBffmOSo2OwP/fQpK5DWLKUJ9ktQhreD3NzvKA1+I+exRHG8SR9FSGWSiTmv
         qWAwvKKTI+qEEvUt+0BOUSB0s2q/0hK9okowwjW+4QEHHxyRT8ch7yWQVpLjA9OMUEKZ
         u8j1XjVHU0dd43RyVuGT8Aa5MmN/ENaDdrG67zml3vcYtF3wvP8khD+rzmMZ8Ewq/UhY
         vVOg7JNYj2yKQO4YlXcWG5JlAtOLW1IoCF8NjHpPxHOTfvUY5BrY3ukAjWCh/uI7uB7d
         066Q==
X-Forwarded-Encrypted: i=1; AL+hErHwYctWJGNR3aRgmRnOYDkMiETmcoJkkzZyvAsQn/j48R4OL1n7Sy1XrSA+5z3DOTSK1OBGGA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+HVAIK5TbboR7BWgRLrl6tVX1PC14Dq8s2/aql+VNdVZ7pe0fc
	SxukLVmUs4Km5FwK0gwUQfYsgliFcUBTQpQT+7CdX0di3Fdaz0+V6M3iL+6F4Cr4SewP8VF9Zw5
	GQqJO99SUnMyyrAGNYjFo582dAVubMyhGCWAP72MevmM=
X-Gm-Gg: AZFdTZfcDhSa0CriFzSrPkq+1MDCJE7Zj/F1f8VUyuaRigDVQnF2v6AaEhQJSoJ2niI
	A5ZBdgr1LLuOlwELWmUkxF2M5zjfTAec5DeOM6IVCFFBeIOsEYVUgHvOkwkg2t+dZHi+1hfdKFZ
	gcXNgyW5bJJyt/E/l3jCOHRtcO6+sUHbDJgbencWJVL26BkhSdtDFIdxllmGaa+SDE2Mx4qU9r+
	Ls1FN0hcJvdTizO++4jM3d8uRpGYo4LHbXgbxoMW2F6TvtNNcpecZdQvtJ2KycStF/pAZfbYFye
	lAYlLBxb6dq5S0bZxHykUryYf7VYAQb6BTe99LoqHHShdOPlLiX2QaKat43ovxwJO5gVKWcvYkA
	jQtJ+HtOT1+yVh8wn/u95FO99lTNC9x9Inl0I6780y2xLHLB9fBjAPI9W
X-Received: by 2002:a05:6808:1a08:b0:574:6f37:6720 with SMTP id
 5614622812f47-57fe171554amr10698202b6e.2.1797175528572; Sun, 13 Dec 2026
 07:25:28 -0800 (PST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev> <sashiko-outbox-266837@kernel.org>
In-Reply-To: <sashiko-outbox-266837@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 13 Dec 2026 10:25:17 -0500
X-Gm-Features: Aa3M54o8J2O8GprsNv5T81UR7N-KstPI2ReGpYCM969Uxjv9udVlBvNwpo52zBo
Message-ID: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>, "Theodore Ts'o" <tytso@mit.edu>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
	Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Carlos Maiolino <cem@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, 
	ntfs@lists.linux.dev, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	ntfs3@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026, sashiko-bot wrote:
> [Severity: High]
> Does skipping fatal_signal_pending() here regress unaligned hole punches
> in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Yes. I missed this caller. On a sparse ntfs3 file with 640 MiB
allocated past the initialized size, a killed unaligned punch exits
3-4 ms after the kill without the series and 152-160 ms after it with
v4, having zeroed the whole range.

v5 will convert this call to iomap_zero_range_killable() in patch 2;
with that change the punch exits 4-6 ms after the kill.

> [Severity: Medium]
> Can this also make XFS realtime hole-punch zeroing unkillable across
> nearly 2 GiB of pagecache on bigrtalloc files?

It can, for up to two realtime extents. But xfs_free_file_space()
zeroes after it has unmapped the full extents, so stopping there
leaves the punch half done, like the other punch paths this series
leaves alone.

Carlos, Christoph: do you want that zeroing to stay killable?

> [Severity: Low]
> Should the Fixes tag cite d1908f52557b

I'd keep 68738d77ce86. Nothing I know of hits this before ext4 started
zeroing through iomap, and d1908f52557b would send the fix back to
v4.10.
