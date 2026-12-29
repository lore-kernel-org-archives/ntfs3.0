Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585455;
	b=bbEYzMPtqUae9T/xwQDKenebIRSaBA6nFJZSsChBi9GQUAA7z3NQOfLeCBJQPG0DT6mm
	 M0TtBNreKLc+bvTO6L/2VRBoKqj6kMalCMznGSCH+b8U/V+K46/HGwui7iaTasL7pYLbl
	 /yHu0Jna+UbbkoQMdHUz7eFiR835b9V8udiDCJqLKw+ypsEEk9nlNPtfWe5lE6jsl1UR9
	 9BJghRpz+bg/dYL73azuQ9qHcvaQ0G2i1gVMNDqcgA8MwjWWLkHziSJl8FCmBw7NR/xL4
	 tARUJEfXehs+akEs3OWZ42o1SNYQaEfMa78ve3/65vqGkaYXzaSQgeMoOB201yXigMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585455;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=Ixw/VQ4R2B7jqi9POs9cdwnZI5GLScf4XAMcDug77nc=;
	b=UVJYsv+w/SQRkY1JcE0dJ7BerI4CsoZOl1/7N4b03qkM7Z2EFtQSJk80zLjmm26fPE7+
	 J2U7hVxGoa/yUsvCtRpcocHhtTFswZEjgORYDpwx/kBJKVAgaCwUQNciWwLUqXGMipbLG
	 WTJxGWZmMcfUPVpZuefAkADZNT88r4o3xi1ievnHLuVTSSUGO2C/45ZrP6Bd42s8/8lN5
	 KTPZ+L17XjY6pX5ClhfKDCAzjDmHMwp9JYS112UEpHltkGSYnejL1fGl3QPMo/rrSGyjG
	 MKO8l2iYmImgJqWzH+eUQl7HcTTj0u9cs+035o36ReKfR9C189T/vtj3A6gjXhrx0UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Gu1oaqGj;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4191606A31F
	for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 23:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4191606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Gu1oaqGj
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 00F94C9313; Wed, 30 Dec 2026 08:04:13 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798585454;
	bh=mu6x4Zl/zFuf/3Byq0yQQND6GnlzIBa/+mblYEBAysQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=Gu1oaqGjCyM99nQ3FVcEFSkrpUtFed1CM7bPmXCVsGCHNNtbSRF1D/r8m6wZ0E8ah
	 /j5zKJg7LNMgYYiJoFI4PvWizY6Rh7fdgmQ8XD680oXrKBnnWw2pm+5UrIciHl2sZb
	 L47+Zd0j2hgruqgaBGQ2dJYIluuH3CF1PCcsLmyIRKHst28xwO8zdmvhfsQuO3RHWy
	 xjOnIY3R9zQ/aSXTWvugubf6NJNdeKdYqIjL0EnJJbeF2KUNSjmsiSx7WY6YewIRbD
	 eUdkcA2oCaOla/gW/wrf3F2opEsbJheFMUzrN9bk245AeTUR25TVU6tqla0jA2VpVB
	 uoz346X0LxWTw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH v3 0/3] fs/ntfs3: accept later attribute segments written by ntfs-3g and ntfs
Message-ID: <20261229-ntfs3-re-extent-checks-1@snowrabbit.org>
In-Reply-To: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
References: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 30 Dec 2026 08:04:13 +0900 (JST)

Hi Ernest,

I ran into the same EINVAL with a compressed file that ntfs-3g wrote,
and compared it with what Windows does.  Two results may be of use
for 3/3.

Windows Server 2025 writes 0 into the field.  On a volume that it
made, a compressed file with 5 segments, sparse files with 10 and 12
segments and a compressed named stream with 3 segments all have a
compression unit of 0 in every segment after the first.

Windows also takes the value that ntfs-3g writes.  I let ntfs-3g
write a compressed file of 300 frames onto a volume made by Windows.
Its $DATA has two segments, and the second one has a compression
unit of 4.  Windows Server 2025 read the file back with the SHA-256
of what was written, compact showed it as compressed at 5.3 to 1,
and chkdsk found no problems.  ntfs3 on the master, 1d02cfd37283,
fails the open with EINVAL in mi_enum_attr() and marks the volume
dirty.

I have not tried your patches yet.

Thanks,
Showta

