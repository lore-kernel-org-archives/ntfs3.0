Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870331;
	b=mC0uShhn47FiR7aBjJ7BI7EpCXllyMlmzryWI+gymEaM96fh2x0Bq1DQGUwp5W8q8gaJ
	 V+GuW8P0GGhunOUcDzwCe8kKqDYA5atm1Jlqzk/mo0mC4rlb5oSQ6o9dY2x+gWqQPz8WZ
	 u0p6rOW+lCxwoOvu/ypchlI5LsCpFXC5dJcPt4fRf+YpfM+GGk8JSo1L67+DlL0Aez7zF
	 p0YxtDcwoErBa9S+LhHCgwWXYWmrRl5h3CzJTK5usmfMGJSzQOrWY/KxCftGygfE3WwNj
	 qdz8yXvGSZQ9x80EBlWgnxNIE/c09yzjZCWR0h18uKTydsvpJF2YleZ9IRSP+m0tgJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=hfkNIJPWbeTBZnvf/sbDiPfbURbwZi1MM55SVipzeyU=;
	b=bXHeSSqYZudZuwy4bnLWdtaLLTd87PjpO7FwFD9PBe8RvDfscmhJ2N4yShTMiA+EYATx
	 RfFtWe2WLVFzgCxHi08ELvKPbiYB+4lYr7C3zq7a9xyrt4jKyaTHPY5P8KSd21W+n8Nrh
	 a/qBadx5SxXmn+LE9FM9hGEvrP+fyqAnzko3EdDaMz3Vz9vYj0rZVZg8s+u7vtT19kavb
	 +2SJWYjfmucQ9iRckdAl4vljTS+D92KnMms+Ljt3wvzw9QR4f7dRNfTF/r5PzjCWZEnmt
	 vkZIk2a7TlEgSwCCDnEUgMVaoEaDOa74cAvPhlnT83eVsi5GpGQRpfChsldK/e0QF6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b="iw7/8SKw";
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A55606A31A
	for <ntfs3@lists.linux.dev>; Mon, 21 Dec 2026 16:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=iw7/8SKw
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 1610cb955f11951217d3a218;
	Mon, 21 Dec 2026 17:25:28 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1797870328; bh=hfkNIJPWbeTBZnvf/sbDiPfbURbwZi1MM55SVipzeyU=;
	h=Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:From:
	 Subject:Content-Type:Content-Transfer-Encoding;
	b=iw7/8SKwKnfwCgwJo2LMJ6UAcE8GD33DtLbVtynVwQKOAOMTM1/8dHA+Xt1MuMSuu
	 qu2FdKwDo26owD1ySmH7uUVbYqqkq2T5SMIcSaeul7kI7aKh0IQdl4BuMjqXQM8ByR
	 p6GOy37UZgmI1l47RO1NAuLQn4nJmP6CAqNG5UhRo5R+UzQPOYai3MfPjtTJdHRWnX
	 CTLFo7UcIRdCvWB5z39etgjrnPm812aXU44/EB5u6eU3+56as0B+Z3Nni4dVmIVFfp
	 RLOQH4wXyY/6poi4kuSHmfxLLbwrW7leNIRu5QQKOrds24ySujAqzlMq9MjCGp3agm
	 ceppyOf1HmhEA==
Received: from [192.168.1.8] (78-80-80-173.customers.tmcz.cz [78.80.80.173])
	by smtpd-relay-5dfd47847-qc47r (szn-email-smtpd/2.1.9) with ESMTPSA
	id 11c400aa-db3d-48c0-a378-e9490fabe779;
	Mon, 21 Dec 2026 17:25:15 +0100
Message-ID: <a58d9622-9a01-4036-b337-b14081ac5381@seznam.cz>
Date: Mon, 21 Dec 2026 17:25:13 +0100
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
Content-Language: en-US
To: ntfs3@lists.linux.dev
From: Pavel Nadolecki <pavel.nadolecki@seznam.cz>
Subject: [FEATURE REQUEST] NTFS3: Restore uniform permission mode for shared
 NTFS volumes
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


Hello,

I would like to request a reliable replacement for the former noacsrules 
mount option in NTFS3.

Use case
----------

A computer with Linux and Windows installed in a dual-boot 
configuration, using a separate internal NTFS data partition shared by 
multiple local users from both operating systems.

All users should be able to create, read, modify, rename and delete 
shared documents, regardless of which user originally created them.

Current problem
-----------------

Despite specifying UID, GID and permission masks in the mount options, 
newly created files can retain individual Linux ownership and permissions.

In my case, a file created by one user received permissions of 0644, 
preventing another user from modifying it.

I managed to work around this limitation by manually configuring default 
POSIX ACLs. However, this requires unnecessary administrative knowledge 
and does not guarantee uniform permissions in every situation.

Requested functionality
------------------------

Please consider introducing an optional mount mode that:
- Applies uniform ownership and permissions across the entire volume.
- Allows permissions to be controlled using uid, gid, fmask and dmask.
- Ignores individual Linux ownership and permission metadata for access 
control in this mode.
- Provides consistent behaviour for both existing and newly created files.
- Preserves compatibility with Windows and does not unnecessarily modify 
Windows security metadata.

I understand that noacsrules was removed in Linux 6.4 due to stability 
problems. However, the use case remains valid, and I would appreciate a 
reliable replacement rather than the permanent removal of this 
functionality.

The recently introduced ugm=0 option appears to address metadata 
storage, but it does not necessarily provide uniform access permissions 
across the entire volume.

Shared NTFS data partitions are a practical requirement for dual-boot 
desktop computers. Ordinary users should not need extensive knowledge of 
Linux ownership, POSIX ACLs and mount options simply to share documents 
between operating systems and local accounts. Ordinary users will 
appreciate the convenient option to easily set up a shared drive with 
Windows for the convenient transfer of shared data between systems.

Test environment
------------------

- Linux kernel: 7.0.0-48-generic
- Desktop environment: KDE Plasma 6.6.7,  KDE Frameworks 6.24.0,  Qt 6.10.2
- Distribution: Kubuntu 26.04 LTS
- Filesystem driver: NTFS3
- Shared volume: NTFS

-------------------

Thank you for considering this request.
