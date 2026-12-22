Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971041;
	b=cSXbSnRUr4+I4YmG0uOmk3KBHTI0m667gIUoGERrI7+Z141oB3JPwOu+r1Nkdkb961oh
	 Q5qRWAuRe8Hzq+Bgvo4d7TQ2PqefFnNE2Q3NX6qs5ynY2du+vMeQGt6tt+AoPuudVbRBV
	 LBVP1uOfM3oXssnjC+1uwXCTaHVZqIR8SuXWFt6uBHo6BiOHV8OEhiDj4vgtYuJFzUtQ6
	 X+n54m4lFRQnBv3xfG22wXddNJeknfjlUNps5PSo+3DD5RLi9/nuPopPFV3ZwheZQ26jb
	 qXgshznpSVn7BtIDiWhFHYBjyLF12aYlOrlCiImrjF3TJNkI/6wgjHiIZkY2lNmkr1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971041;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Uf8DtUXOIr0y5HSWf2MQNR9T69qoZjRMu6QbN3W9Qc0=;
	b=GXUUe3CdfQkxlZSVouyk0I4Uhzqc0EjzSjZoVglEbyrlyfRMmAyqrZLd4/JkT8qw5hbt
	 Ce7dT+1l1VeRf3RNhSao9cx9Ept3Gs7hzmKgSDPMnH7yZ/uMCCWj59sWGIlBieY8il+2R
	 z63AGA+8Z7Vb927Gf/Bkyfiu10CKhj6pKOtsOxnLtSg8vyCAK89mndf9LT6sr4bdoQ5Gy
	 4KuIvWb00glFgRCNk+JGlTbLyHiFbpXCI4/05kP/z+1YrnB/NCJRtDbYv2ulWyQCNthQr
	 ayhzFupa5a2YRKXcnD91TBsfpwqaVOiajZNkEi+RC1334z+N+nAeHxbMTx+2VOpN4qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=GNOC7AI2;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5058F606A31A
	for <ntfs3@lists.linux.dev>; Tue, 22 Dec 2026 20:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5058F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=GNOC7AI2
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 38601aa27161442539a3732f;
	Tue, 22 Dec 2026 21:23:52 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1797971032; bh=Uf8DtUXOIr0y5HSWf2MQNR9T69qoZjRMu6QbN3W9Qc0=;
	h=Message-ID:Date:MIME-Version:User-Agent:To:Cc:Subject:
	 Content-Language:From:Content-Type:Content-Transfer-Encoding;
	b=GNOC7AI2GKZ52R7SBvs0ntNzd99VaoFgwuXWXcsXv9yldNlOIA12uy37NKANHvnot
	 LmA8e1nKhksjWNfvNL+uHrF8trKwMp7S3Eqqwq7paLV8YT/HYfxSqRHY8Woo1j6xcr
	 hrrm+8rcQw5DmthPBBxA1Ko1gebHnhSz2LbZDd+djv8f7MeziUtgpyZOWpl2rhPmIx
	 tq5ilmZWl017N0RCIhRj2MKf6jOibjRNdB3CITYH+4JBJW/NJjd9R9AUeQ82lqL1oY
	 TK2PsajsINTZFq3I6CnK62B57R5/K/TVSuIAo7E9oQfl4AK+2HQNHytQpmtb5TYgm0
	 8umE1reRz3q/Q==
Received: from [192.168.1.8] (78-80-80-173.customers.tmcz.cz [78.80.80.173])
	by smtpd-relay-5dfd47847-5hm4h (szn-email-smtpd/2.1.9) with ESMTPSA
	id 0e68ddfd-6b53-47ea-b81a-71fb461e5c21;
	Tue, 22 Dec 2026 21:23:22 +0100
Message-ID: <89f0c8a3-d153-48ce-a62c-da7baa29db64@seznam.cz>
Date: Tue, 22 Dec 2026 21:23:20 +0100
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: borbely.szabolcs@pegazus-soft.ro
Cc: almaz.alexandrovich@paragon-software.com, ntfs3@lists.linux.dev
References: <cddbf26eacc5de22ab4681590f8e50d7@pegazus-soft.ro>
Subject: Re: [BUG] ntfs3: directories with FILE_ATTRIBUTE_READONLY lose write
 permission
Content-Language: en-US
From: Pavel Nadolecki <pavel.nadolecki@seznam.cz>
In-Reply-To: <cddbf26eacc5de22ab4681590f8e50d7@pegazus-soft.ro>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello,

I can independently confirm the same issue on a dual-boot system running 
Kubuntu 26.10 and Windows.

I use a dedicated NTFS data partition shared between both operating 
systems, including their standard user directories.

My |/etc/fstab|entry is:

|UUID=0E6441E00866788A /home/palu/Data ntfs3 
defaults,nofail,x-systemd.automount,nocase,windows_names,uid=1000,gid=1000,dmask=0022,fmask=0133 
0 0|

The partition was mounted read-write, but the following directories 
unexpectedly had no write permissions under Linux:

|dr-xr-xr-x+ Desktop dr-xr-xr-x+ Dokumenty dr-xr-xr-x+ Hudba dr-xr-xr-x+ 
Obrázky dr-xr-xr-x+ Stažené dr-xr-xr-x+ Videa|

Interestingly, other directories on the same partition were unaffected:

|drwxrwxr-x+ Projekty drwxrwxr-x+ Šablony drwxrwxr-x+ Veřejné|

All affected directories correspond to standard Windows user directories 
(Desktop, Documents, Music, Pictures, Downloads and Videos).

Attempting to create a file inside the Downloads directory resulted in a 
permission denied error, despite the filesystem being mounted read-write 
and my user being the owner of the directory.

The ACL was:

|user::r-x group::r-x other::r-x|

I restored write access using:

|chmod u+w ~/Data/{Desktop,Dokumenty,Hudba,Obrázky,Stažené,Videa}|

After this operation, all affected directories had permissions of |755|, 
and writing to them worked correctly.

I also rebooted into Windows and subsequently back into Kubuntu. The 
corrected permissions remained intact.

Unfortunately, I did not inspect the original NTFS attributes before 
applying the workaround, so I cannot independently confirm that 
FILE_ATTRIBUTE_READONLY was set. However, the symptoms and the affected 
directories are consistent with the original report.

 From a user perspective, interpreting the Windows read-only directory 
attribute as a prohibition on writing creates an unexpected 
interoperability problem, especially when sharing standard user 
directories between Windows and Linux.

I would therefore support reconsidering how NTFS3 handles this attribute 
on directories.

Thank you for maintaining the NTFS3 driver.

Best regards,
Pavel Nadolecki

Operating System: Kubuntu 26.10
KDE Plasma Version: 6.7.5
KDE Frameworks Version: 6.29.0
Qt Version: 6.11.2
Kernel Version: 7.3.0-15-generic (64-bit)



