Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106978;
	b=v8nEJDH6d4kQUWk899xbEQDEGgKxxCynhnQ24Kapm/1dFusCAdO0OBKBCUCvnchKj2hz
	 bNjV2IYMdHxV2gGWIJgN+4hur72ZZ7IjOBu6mpykQtDhZlH+Nn4hnNboP4/8qV6lCQYx2
	 tanX4r+NF6+i/s7Xtr0ZOi3HILfW1ZNWrP5yC8noPYu4V8XTJjuLaOGAyjAlF0w6AtQBK
	 NdcH7Zo+qubvHgS8Ves7RtPcgv4y+A6lMfuoWPp47WVsu0TZdUEXHUySK3sxoW37f6JCe
	 aPC6W182hKlLg3KqYOgikg3Ak6/YEsq24qby+QrNWnCuUZxHmNeRkdBsjFe9q5yvH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
	b=c7SITG+d10KPbUVM16EpfIYftU99ks+adtkoBCH15K4ZtO2tdZud9GsDO12WOFrvu9I1
	 JKvdj7+XpuxCTqiI69KvlgSCFW6HBOq44LryVF3TiO1br9ASLdyIu2pXOtyM0seFoXbTk
	 vjIWljd/MrQWdaYpe2RTC5uzOt4Vxw0k4/l02LXbhmosRS7fo2xJef3d75bpuCwJBk4ic
	 GUsl+YuILiBCIoxvj56d8dQnEL805h3St0ZdjwFuzldIo0HYgxgmOHLxXgU4rlxaqHyMi
	 5lkHPnKlviXCW4Qu+UFFw+QQmf7uZkfAUv9qSFzn2lxuFyM+eCyqpNt4gjHI9u41qtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCzESrLu;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FD4606A321
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 10:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FD4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCzESrLu
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b53c453402so395876a91.3
        for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 02:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106978; x=1798711778; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=tCzESrLu0wAhyEYZ0t+pw1UFp2nEknvEqg3qqQvZXa1CmlJ9IdaNJp2NDm38gN+kAD
         zHhOEjqlFYXSg3IlynefJYEPJn5QrqzcJti7/KLTJpkVGbOpyfwnPtiQtWe2PjlOnYP5
         wVQxxqueCv5IqEmrL1WeLX38agiVm7f3Fib7do12jJrkzAG95nspqu+D8Gvi8JckddO7
         gYMkJBb+enOuryb0GIM1jJJHVLeyCnsUW47BuEqrvQtUpMn5n/OzPfq7QiC9kGhilQjB
         MdOkTBxsmrbOvad8Zqk2uBIjpPRh/RwQQATMCkqepS2dJ4KaFg9AmK49RP0/GzwHOuu5
         nocA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106978; x=1798711778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=deTvwrl7rYfPd0edPkevMXVJ0tw7l5vbATVCeLZPcl2RZ5nN3WA9Nx1PyNxUrk1kg2
         eWFbjy0xO2iRNVWLPLPO+uYJYU0fKsrFCkryrnpHHKukoFJkHNJWRwvJO6VzISrFWyJp
         6hLk4xPVIvlWdwmMy/n6+RwL032u8+Ko7KOeBvqF7ycGpkw7Dej45R4CuJOl9haS3Z3W
         qkrU9/rDDA5yV+NJD8j3Q+zbMI3VJS5GhtouitJ7/M7FwdvJxUy3CfIZ6nWCZZiMsi8y
         sHmCnE1u/fuJaPURBtU2pGTvUjLIDpQpv2wMG7Mx95/zbRYuaIZqekqZ97m799pTQcN5
         QKiQ==
X-Forwarded-Encrypted: i=1; AL+hErFfeubPdMrmHkIm8WPnWmYBCMdrUA83gsytJc9Sljbv8Mkn3dNss17E8I7idEygQUPigEtQ/w==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0tlRia8U5IH4faBk/l3ZCQChZNRWJ+SSCkdVXeq4JQKz929QS
	9tBQPVcjGyzMIQFmRahY0iLvovLM0GGvw0XmHubHnUnAuqCtnFiZmHxC
X-Gm-Gg: AZFdTZen4Rvo1FDvmWXcjjbifX4nDMRZhTpkKicmG088cLIhYRgIHGOCYGTdnPqFqJ7
	KCMQFSlPj8DBxi3poPpaKGtgXIE3bPSDM16Sa/caarTItU2326YEtPlW7hckkGb7zm5jw+bsUvd
	Di8VmS57OBKG3qRYpySrEMZj3Mkw+/2l/RIXmCX1WqMo1MVBoCANmjK+Rb5ugbNTglpHdzywqdD
	s6Yju7YsN7rtzaW3KUvNhk68tWCMywLTqxjcpII69KXcPHJW02hKA/VtFbrNto1REjPNY7i+9kQ
	rP1NbJXVCTAU18ntqpC0wvF/tuyYLjKY4r0vw9lXhV/t0Q1zMM7mltmTHJRLbUi7P23/9XbsJf+
	prasu5owtxdqI80BntbTDZ5tZFcwTuINnQ84jiC7x33IRzPiodjmBrf/BxLuEshZkhXCWzW9XXI
	ktveoBbbPy95EiDrA1pSrijvPoObr37jJ88KxeF1rYNpkoizp5/wxuoeaI74zPl+zI9NMXt8QwD
	NzIHFElKR0BpKRZGDjkMxO3F24DWvdChpGHJ3gFHoeXIo84gzYoVnYi6XtGzZFvTKFHMoUZmWiF
	jNxKMQ59412h8hv0rkwbndq+h2w8aiacz8p25hRFduv5gAh4rSgKhFfPkDEokJCGAr6e6w8sj1N
	l4uYMlDzHrjppthrAH6jh2BPC8GN1jA0tPxDXLh1TWzodjAoHGBQZzpuczG1OXvUAaCCJ9KhIar
	Fm2WvHDQ==
X-Received: by 2002:a17:90b:3c02:b0:3bb:7067:14ba with SMTP id 98e67ed59e1d1-3bbbadf4261mr11906983a91.0.1798106977527;
        Thu, 24 Dec 2026 02:09:37 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm22247812a91.17.2026.12.24.02.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:09:36 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Date: Thu, 24 Dec 2026 18:08:59 +0800
Message-ID: <20261224100859.7555-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073038.GA9118@lst.de>
References: <20261218101202.241119-1-zwwe1f@gmail.com> <20261218101202.241119-2-zwwe1f@gmail.com> <20261222073038.GA9118@lst.de>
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

On Tue, Dec 22, 2026 at 08:30:38AM +0100, Christoph Hellwig wrote:
> > +	if (inode->i_mapping->a_ops->direct_IO)
> > +		stat->dio_mem_align = max(stat->dio_mem_align,
> > +					  stat->dio_offset_align);
> > +}
> > +EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
>
> This is wrong.  __blockdev_direct_IO and the ->direct_IO not quite method
> are deprecated.  I'm also not sure what the check is supposed to do in
> a function that should only be called on inodes that are supposed to
> support direct I/O anyway.

You're right, v2 drops the check. It was meant to tell the two paths
apart: __blockdev_direct_IO() needs memory aligned to the logical block
size, iomap only to the DMA alignment. A generic helper shouldn't care
about the old path.

In v2 the helper only reports what iomap needs, and only file systems
that use iomap call it. That leaves out the six from your July mail [1]
that still use blockdev_direct_IO(): affs, fat, hfs, hfsplus, jfs and
udf.

Should those six wait until they move to iomap, or report the logical
block size in their own ->getattr until then? If you have no
preference, they wait, and v2 only covers exfat, ext2, nilfs2 and
ntfs3.

[1] https://lore.kernel.org/r/20260710050744.GA6720@lst.de

Chung-Wei
