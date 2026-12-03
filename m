Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289150;
	b=huthpwJK3bAXIGIVCxYeK6NNn3ZECoUnw2Wkxe0KHrCTt60ozeREl/nDvjLC4XJ/uHbH
	 e9Ih8vXJDsNd94b5qqChKHn9LRMxD8wgiYIqpH++ot1DhJisdSUIJFABsY2TiEL7KDi86
	 bINugpxFr6dv2FyCpkUMIH0oz4hE5RoiRgYAB0qSY1lZWfFfpX9d8hUXldNdQm9h25O0H
	 z/KBVyIF2lNvJiqK46ePoJJgVdGtOUwtatp7ismvwlFREeqLzGaae9ZoRnUZS2sEjGhFj
	 UxtFW4aLCjbraf2ifweARarGaqSroEG1IffCRDz1btTJedEfB4zZzg5sDzBjzl9/HoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289150;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2rfDwD/d/DWPcUqLWSLi4MvP+I/+ltgcj9y6WBgsBVI=;
	b=ph5fF2p3p+9EngUg8JgJXIby7qtHXxZhrTwPPCZBPbfqgzVq74yliO81cLQzbkq32IKP
	 i/IFNQ+vGzFshk14FaMfV9zRo8EsVePqVhPCNJK2fSqFUn3awUpRmsq9pwbOaA6geYsDz
	 MREgVXIVQn3wR4mWLgjNWN2PVJ3tG53eXF951A2TWxSAL2LTGEEK14O4bNNjQOLXVtf6k
	 qR4reQD0ALrQdH5r5D1c+77utx9XSPfIbL8jS/jUv5KSBKSqc5Rl9hWPhfgcO/HCpKoXj
	 saci5yIDW3pnpy9boeWgXXpSIW3cXA3BdUdr+khOZJk+bgwl5WINqOsk/pD0RS/+ITA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=IkrUhW++;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CD1606A322
	for <ntfs3@lists.linux.dev>; Thu,  3 Dec 2026 09:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CD1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=IkrUhW++
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796289147; x=1796548347;
	bh=2rfDwD/d/DWPcUqLWSLi4MvP+I/+ltgcj9y6WBgsBVI=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=IkrUhW++WlWKqViPBDYcfQHwyTlPO2v4bAl2cGWNQrREckHwVIkSDDfCGlBCuHzv4
	 534gH+HrVfLke4aoWSyjMAlJWFC0clImgkFWczgKLR9yX4LxOQpDacKT0T41Wv8bG6
	 czn9koosrWfN9YEfqDFokyfycS3VeRmBe9qgudl14cXAUUAq7DLef6xJhNh9Eg4NW4
	 sIffqlatOLw9lQ5qC87M20w/UnpUGnLxAWnA5vdx+VkME3DAbWUZYFPr1s1O2P5M8g
	 9J9ICmA8Cl5VzexR/NlbS34LpuVB+5N/5ewTC4aYtS0M/5fH6pw7TufeWZ3TLSSeep
	 vT5wsHV/C0Ung==
Date: Thu, 03 Dec 2026 09:12:23 +0000
To: "ntfs3@lists.linux.dev" <ntfs3@lists.linux.dev>
From: synonym <20000l@pm.me>
Subject: [BUG] ntfs3 refuses mounts as dirty across multiple NTFS volumes
Message-ID: <PW-X3MVgl0yruKCXk-jJsTZeJa_QCngu9we4gzSUF6Kfn5q2L9gR3LqCuOWtr4smECU46RMB_fEfzt7MgAfWUst2kduDKAX7sMp1CwOryNM=@pm.me>
Feedback-ID: 220343413:user:proton
X-Pm-Message-ID: 689859f5aa31fdb8a520c2da2a62dff8e70a0b54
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

Hi,
I've hit the same ntfs3 mount error on multiple NTFS volumes across 3 stora=
ge devices and three computers. On each computer, ntfs-3g mounts
affected volumes without issues. I get the same ntfs3 error on the regular
Linux kernel and on Zen.

Windows checks found no filesystem or partitioning problems. I ran
chkdsk /f and other repair options several times. The same
Linux mount error persisted.

Here is one occurrence I have logs for:

  Arch Linux, x86_64
  Kernel: 7.3.6-zen1-2-zen (linux-zen 7.3.6.zen1-2)
  Kernel taint: 0
  Device: SanDisk 3.2Gen1 USB drive, 57.3 GiB NTFS partition at /dev/sda1

With the partition unmounted, I ran:

  sudo mount /dev/sda1 /mnt

The mount failed and the kernel logged these lines on four attempts:

  ntfs3(sda1): volume is dirty and "force" flag is not set!
  ntfs3(sda1): It is recommended to use chkdsk.

What read-only diagnostics would help determine whether ntfs3 is reading
an on-disk dirty flag or encountering a problem during mount?=20
Is this something known? Did I possibly make a mistake when trying to mount=
 these volumes?

Thanks
