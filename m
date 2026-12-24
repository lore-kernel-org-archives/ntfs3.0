Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079243;
	b=YIKv6NGTGfI6RlD1LQNV9Q6jC4wUWgNrfzNuZfoUETqITcrLsZJH/HDCy5ptOctJMyJq
	 BmXjn66zL1EZxs+e1zHpspGmWMMCwwEzPLko2AkKAY9Zzjny2BO5Yt5BHfjxZk4/P2/12
	 hlGFW2QmD4x5r/g604p7IhM4HnVf4fpSD0196zJZVCv4XjiqJTDiENkjnU4axJyke7tWC
	 jm579xZG+ZgjiVS615t4XRa3t/JKV8HQ5HekyPlFs+bI0qDxG9rMBD0gPXh/Z7kpFhWzE
	 XqfArP4cnrOkdBqzs6BG1lGIAB1KrUY6qxIJQcamdVpOqfMaZj2HzcKXAFEfTXxJ1hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vEFPOWKkqaxUSpoj/H8RBq6ssZDxIL3gNHT5ejs91js=;
	b=WRXy8Tyd3QjvC4y2vqTePgwnuf34vEB+YO+OdXsBVtL8DXUOOTdni/35Zz5qwPqCsnnr
	 VPyqoWsElb8pbc4pmHzs2GOIF4pyaWLqV8vL1THE3d0sBNQtg8H1Xg4RiPSmvg2IhQCeN
	 /VVVEk3tZSYxE2it7nVJa6xSE5jLSBchKE400uJdOXLvAtcHWqUKXIYAuvFpKrge1KAhh
	 ZGae1dY8cSwyZQyBcfUuZbsBoHbmhPZ87ELBne2j5T31RywYQuxEYie2cQk58yqh1Qg9H
	 +/9TA2pKLk/UFkIp2UkNFipEMdDevKsu5n6IMr6JKnGH8VkhQJj9fpZVcktmqBG96Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIdjvqeg;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3179A606A31A
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 02:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3179A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIdjvqeg
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1267605a12.2
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 18:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079242; x=1798684042; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vEFPOWKkqaxUSpoj/H8RBq6ssZDxIL3gNHT5ejs91js=;
        b=KIdjvqegatV8gJcYnE4HzoZmlG2jYj9ajliAHyczTuzm+6hDrREpzF/wA/xkG2Im5Z
         G86DPMZS1wLaUyEDIp7a+FkBCENe6DXyAjv2Fjicr9cPmToOWSMeUORdYNSJdKwyeiZC
         qA2psaeJb+ptHtlnC8G/lbdImGYrSdVz3eN8wvpG+1t4t7lVk9mxCSeHlfOwnFhdlKWR
         nPIJkmiCbr88JSTrkr+Ap8rKUHVY3AepGhzvNlTWI+6a9ePylUHtdw7j0In3LtUF1rY5
         TwvIbf0qyEx9+Xu7nHk53WVFk3DonsDOlNspptSxgeWDJoVlLiy52FZydoEqOq2dUbya
         y47g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079242; x=1798684042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vEFPOWKkqaxUSpoj/H8RBq6ssZDxIL3gNHT5ejs91js=;
        b=KUd872bVtaIjCtupK5kE/RoxPBcnMfjcXnP3woylmaNCWve7Ezg8ClbjFWLaOIZIN4
         lnyAFZB4rH7n0KEKltlsJmzlls4xjvlt7duWVTOUJgyiWbzs29b0toX/ZhBIKvmvkStN
         CnfvkoSV4vnK0w10scw36dOvwGZIK39vpbNQthN0GODsAzhbTgYcAT7LtUjIrjtXoCND
         QncQfLFOYGQLxNo2694t0lUkPAaeWspozclc7y6KzMcxwr6gjSKeUqC2VgjsDQ4lE5Vu
         b6CXOFujgmlJl0wIvhCbLhzUOBKt5JElAkPRbODzkC2wKNuFNbbvZhS1idw2c374i82v
         earw==
X-Forwarded-Encrypted: i=1; AL+hErHbUuPjKmGfolCXkf0O5LM4kl3MQq00Hnuso0ytjE4paXZpkhA1mupvhAxOcFp2GGwaQhq6rg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGcEUFXDDBCKMebYacc1BFZd3L+WUxoICDj+DIIr+LWvzZB4rg4
	BOkX5zZ9oFKIXQYqH6E5T7NyIl57JDQpHYDv/PZetR+shtVVeKBdmwpq
X-Gm-Gg: AZFdTZcttYqKmKLhklXOt5wXJ7FPbhPDSi6yT8X+uGQ1clHVd93XQ7adoXW3PEvtUuE
	vxx7UDa5+lCnGPNU9rLQkhIK/fP5JgZZ5sXMXDPlvmNaQvBlJlsGwMKwqM5QnTngETBMGS9nbwu
	aCSllIzOrRbRGdjVoT681N3sKiLc4Sqo5zs0Ewl1KI83Dx+v+zdh3QVfdObR8I2oonz8X8K6GO1
	SBEEbs7wzF95RT/hBYI1za7Tfdl+YCWQ2x5rxxvXynlfYhl1dFswhvRN7lvwEG8T17An8geIBi/
	/o5LKNGTMHbqGVzCCzpmYQtk5NO2GsSGjhLBzloozatK1BCTfCE+wGToz9Yx3mYa7ADeh1Rm6dJ
	prLEhT9YIObzCu8F1b2yUXyXb48aCYkg64+D6nJICDPL2J9ExU2OKTL7VD8fO6no5f9wZU6+x6t
	gyhkb/AUbi6HioT0NsvwsIkuK3NGUSnzg5a8N//sRE+5H4OKKnGenWHd/SqZynurdGIe17f7XI4
	JX6tl6HKjmS2jXG2Wve6RbPpcDbKZOPVcNpwdGAFuqtEyVO+XNpi3SbEW/tXBRLKkblbm8g9h2x
	QRti2Ikn6wLkGgAEDMBYkX7NtcGBMBXYQrUXr9G0qdnodfV5NOXWm6y4wRnCrezBJZmMSxI02y3
	fRhf3ozKm
X-Received: by 2002:a17:90b:4b89:b0:3b9:6402:1e5d with SMTP id 98e67ed59e1d1-3bbbb49da5fmr6702489a91.34.1798079242438;
        Wed, 23 Dec 2026 18:27:22 -0800 (PST)
Received: from localhost.localdomain ([14.22.11.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm16535407a91.2.2026.12.23.18.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:27:22 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Sasha Levin <sashal@kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Ziheng Zhang <zyhengzhang@tencent.com>,
	ntfs3@lists.linux.dev,
	Pavel Zun <pavel.zun@gmail.com>
Subject: Re: [PATCH] fs/ntfs3: do not retake the MFT bitmap lock while extending $MFT
Date: Thu, 24 Dec 2026 10:26:42 +0800
Message-ID: <20261224022712.3568923-1-zyhengzhang@gmail.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261216155352.896326-1-sashal@kernel.org>
References: <20261216155352.896326-1-sashal@kernel.org>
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

From: Ziheng Zhang <zyhengzhang@tencent.com>

Hi Sasha,

We also observed this MFT bitmap lock recursion on a 6.6 kernel under
concurrent file creation.  Pavel Zun (Cc'd) posted an earlier RFC
addressing the same issue in November [1].

> Knowing that the inode is $MFT is not enough to skip the lock:
> ni_ins_attr_ext() also adds attributes to $MFT from link(), setxattr
> and named stream creation on "$MFT", and those callers do not hold it.

Regarding userspace modifications of $MFT without
sbi->mft.bitmap.rw_lock, two allocation paths are also worth considering
when $MFT is not immutable:
- write()/fallocate()/truncate() on /$MFT can reach
  attr_set_size_ex($MFT, ATTR_DATA) -> ni_ins_attr_ext(...,
  is_mft_data=true), where with your proposed change mft_locked is still
  true regardless of bitmap_owner;
- setxattr()/link() on /$MFT can reach ni_create_attr_list() on $MFT,
  which unconditionally calls ntfs_look_free_mft(..., is_mft, ...)
  without holding bitmap.rw_lock or run_lock.

> If the MFT zone is empty and no MFT record is free when the nested call
> runs, it recurses into ntfs_extend_mft() and blocks on the $MFT
> run_lock instead, as the unnamed $DATA case already can. This patch
> does not fix that case.

We have been looking into this case as well.  The reservation zone can
shrink to a single record after a lower-numbered record is freed, and a
subsequent MFT extension may need more than one additional record.

I have posted a separate series [2] protecting non-directory base NTFS
system files as immutable and addressing the nested run_lock recursion
(along with reservation zone replenishment and dead-code cleanup).  It
overlaps with your bitmap locking patch in ntfs_look_free_mft() and
struct ntfs_sb_info.

Would you prefer that I rebase the series on top of your bitmap locking
patch?

[1] https://lore.kernel.org/ntfs3/CADEvP=2NtUENNJyNeE3i1jqV56tTtL5x14fwE=1tFu_qqozBzQ@mail.gmail.com/
[2] https://lore.kernel.org/ntfs3/cover.1798077277.git.zyhengzhang@tencent.com/

Thanks,
Ziheng
