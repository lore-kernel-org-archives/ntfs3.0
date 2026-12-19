Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676793;
	b=35XZjLRBDDIRUu4543ceXloyDiOZPLZEY3//+2gFZAio+gkY5JMJX3IK0PJyRq+WS1uc
	 rAJ47z+h9oFYLpStiPA7aTdebd/Cpw1JEjy2Zw6HF/b6cr324uRIo6Xz9ZVpE47ofGkxW
	 3EeZj3IWRoAR99Co2kvWhzBbiZTv0puw1KMssJwSFuFrD4pgcYciuFVaRYCFoQE1dn8vm
	 HhovfcD4eLvh3MO4pvsWE8tFnq7cPFejlRlgVy6U5YvGwsR6qZZdn24iNCV45TB3I2jVR
	 hjXi352a1H/kXy1If1hhxCEpENbuqoD44QESzhMQpCQV/VLcbuDxHeBaLcbukUsaF0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
	b=yazAod7ZV97CExQeUUV9mjvW451yD5ZzjaH7t1wNZXhA7ecIp2w07YehFBnNji4Wod26
	 MyQSz8J8MyCTZ4Gqr1oXCL5tR0B0bAebBpy9CanpT8U8SAPYQndkwxaE+f4dqAxlg2+tt
	 rC3nbvT9EAWpkquRWXItS4pSCUnvR66ZdVRwxJcKqRYI5A8Qq+3d+KR0bC0+MSDCUud3B
	 F4JARuaNtX6oRtWilIRm01U82kY6R5UnG5/xm9DraBn4L3IRryLNhDFtG/iqsUM1VAQSv
	 pBWBh8GqrvbkXoW0XqeRNQ+ZgQSN0a86m+C8YFy3oemrwaHF/2iimRFzjSCfUoOQ5iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moYnjSU0;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F66606A32F
	for <ntfs3@lists.linux.dev>; Sat, 19 Dec 2026 10:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F66606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moYnjSU0
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f45de3b78eso5835395ad.2
        for <ntfs3@lists.linux.dev>; Sat, 19 Dec 2026 02:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676792; x=1798281592; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=moYnjSU0x+jDlRcW/gPzyrGgPidBucTDniDmCLCm66ZQVNCtK4BiLjE9YJ5KS8s7Bw
         9IQH+siISQRPI8ZhMElgu3Kbb4xSxhwU897e/o6AcNNHmvbaq5tywo2FNE8cy0+DeEH2
         fr0RikZAUCxeRiu9gGeeclgAfmQ1/iQrXNDU0jeeXRuSWZdajVcupTywheIekDnnY7kW
         oQl42DfAFbiXP8G+shOr9hXDhyypStMAPLFprHP+FxyH0i38nhXPO7zB6w1RDxnevbfR
         aNpabKX8/NwWN9IXQA7fg1IMOYjxQmYEsf3p22Hn8VYz4J/yGF14nRswylXk1hl64d5K
         0cxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676792; x=1798281592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=E27/xKaY/xiwymAQB6fkelwgny57S+dmYFY5qlmz2sxWoPRntxD5PqqfVIoEqR3Hkc
         FOH3xeQeeHYa+M3zSq/SUcG6mdvx2XTRxljh+/3rQXYigwrzSQ2TPRKR6/a1tguxcsd/
         PJOGCJ7F1zAf+qH/4uD4SH1tQ2VrblQ5bIDBgACa4CwCZnNnMdlmZ9ieReC6xlZw/hHh
         kH61jaYeUCOedKCFhq8/QPsMR9lfpT1ZK3HftVrX4eVKOFAc+ButRTUNo7PhK9pWw1WY
         elQ6Kj+TYt5Qv78b2OVOX/HIxe5JxuWgIGQNgIUJREnwxoCRARLiT+UHqagYjTzFTKyK
         QYEQ==
X-Forwarded-Encrypted: i=1; AL+hErHKhYOkXiCjcfrJu3DgrK3rtRcXay6/BoWN8n5RIsMUcq5qz7sTzVzFhoZCiJNbIv/VqdnhCA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEYW081oA+q6BOnSRbuUsWs73wYIX+QS2AGUp9JKz2xB+0+QMhz
	V45W2QW5+2uskhEYV5FLw82x6zRxyGOrIJ/dQJYbT9oI/9ecHrRevcqX
X-Gm-Gg: AZFdTZc+ZwnYyG7EgnU1liQ9LClF+FkqEDEtGcYxCD1IcAQ/+2JPnEiyKzPydTLJgbz
	LJE8w4hin6lVA6hIQOiTdVwFekuzl2FY68whzmKaK8ccHgbM8IqLzbUEob6txrMbY/4oyIyNlS2
	Nyik2Z4KDNsyaVtf2WIchoKjuAvNyDAJjP5QlEh9yLReSD4ADONM/uJfx0oOWwS42LyfLqAhL4/
	YyD5A92dRqG68+ULpq0+IXOKfttEbhNOj3h7FCAR9E4G05u02sTiV0NaI56dps57lho2eFdA9NH
	YMNAp2MNuG0Wpeft7t1gVDqAkb8E49/H1gHxsp4rQqfYeIW/9DlGJN+83lob1c8cHm7rRvipH2a
	kp7oibePSkc8D+RtYQjl3J04mP5EJGtRFIUEl9yBYmfsqDQE3/3dzZQZJ3JztTrP17r9G6aLEHk
	b/uSJmXmgtNeTt6wkKx4HvMPbNPHXDeWCioNDf/54aiEgYKIvw1MbGOeAicrTkoDYcEBrTCHJB3
	PZqXokYzpc9mxFKCXzGYQGZPKN3nRNJbqlGbiaJIUZwIEH3dPuyMzlFimIefdO38MGCRakXfScp
	W7r5VLvKl/r41t89XyBpI+82TBGqP+kH3W/1N3YCzI/98vYlFmJkB7S1q+2Iy6yuWOYPv1Lu/a/
	E4IzxF/6/zCq/9Km51sma0fb61ToEfwZFuUCl
X-Received: by 2002:a17:90b:3c8d:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b9b41b3f98mr2036514a91.4.1797676792184;
        Sat, 19 Dec 2026 02:39:52 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm4695281a91.1.2026.12.19.02.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:39:51 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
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
Subject: Re: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Sat, 19 Dec 2026 18:39:35 +0800
Message-ID: <20261219103935.44634-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
References: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 03:05:53PM -0800, Viacheslav Dubeyko wrote:
> The series moves hfs_file_operations to fs/hfs/file.c. Sop, I will
> need to align this if your series goes first upstream.

Thanks for checking it against your series.

> Have you tested your patch? Have you run the xfstests?

Yes. On arm64 with KASAN and lockdep, on Linus' master 93204efc930b
with and without the series.

For a file on hfs, on a null_blk device with 512-byte blocks and a
dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 512
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
writes and reads at that alignment work. With the buffer or the file
offset at half of it, they fail with EINVAL, with and without the
series.

xfstests -g quick (master 71641219), with 1 GiB brd devices as
TEST_DEV and SCRATCH_DEV, with and without the series:

- hfsplus: the same 156 tests run, and the same 13 fail: generic/091,
  128, 193, 258, 263, 294, 394, 465, 563, 597, 634, 740 and 760.

- hfs: the same 35 tests pass. 93 fail without the series and 98 with
  it: generic/016, 022, 032, 058, 061 and 064 fail with it and don't
  run without it, and generic/020 the other way round. fsck finds
  TEST_DEV inconsistent after generic/006 and 013 in both runs, and
  what these seven tests check before they start depends on what is
  left there; generic/013 runs fsstress with a new seed each time. On
  new devices, all seven are "not run" with and without the series,
  for the same reasons.

dmesg has no warnings in any of these runs.

Chung-Wei
