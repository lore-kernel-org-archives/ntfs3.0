Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672107;
	b=E0Qa3XTlVQIQuuQO2IPcvmhoBxTXujSMe9UXBgRpX8Bb1wzDcGVC6MdDtTUXmi0QHJFq
	 epEs9lXzRFTIBPEulozWwtySOeLLhkJx/jQh+rWfTzJbLxfDfYly3WM1tnhBJZeiG7CnS
	 4hHOH/oCIpTPsm4j8dU+LthYtM2DwdQBJnVT5s5+67VOBcOHD/KpH4M5X/AZqQpjN6TZs
	 qUiUiXcILFyLmniytfgRuj6GwaTIys0COITRR4x9/6IjPBtFnaow5srBt1YqzTCq3MKHC
	 F02xcWKuQHNGOeMp0aJ80BWLou1G2Rw9CqGd5A+FOdkyvQEaM2DJ9lyB7cORlx71glA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
	b=f5FCEjRf0p5yFu4LbTeGDiKIPkCOnfnTftpNPTi0lanZ0cDOZF3EiaqUm7rE8uJUw5dw
	 Ao2049+ivpEIJ0ulF8rgkq+1da1vPGeFI1vTM19oM38GEFOIeGE3ZXy2dBulErPe9vSsb
	 X0ERqYFehRPHqDen397Q1AcSJFa36TK+U4dRM/J8Mu2zrRX8Tpo8LM+p+UbaIl+c166tZ
	 yNn8jHRu32PowJugR5ZQJESLgqOCZXO3LuuJ17iSc6sde2nCmn+uuhxtjCyoQcOD58UdY
	 545+rQ2VwPbR8GRWBRn/DlwSyvSm7Ej1Fx30/mzXUIvdEpuhvJD8pRHSeYTHc9qs8Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuiRYJHS;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB715606A339
	for <ntfs3@lists.linux.dev>; Sat, 19 Dec 2026 09:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB715606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuiRYJHS
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b812ca755cso313869a91.3
        for <ntfs3@lists.linux.dev>; Sat, 19 Dec 2026 01:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672106; x=1798276906; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=xuiRYJHS88zbSIpJ6M9VBoL55RFV/bfdU7k1SQjBALF/JibTj/WUWeEhPuie50yGFM
         2bYbbQxlzw/hiKu4c4Bp7GY9ZPjW6pvJc8Xn90q40NreWce95d2OddyVYIO0bPvFhRyZ
         uz+GlX9xqCwhGtsgg98JG7p9lfpMMfEf8CG2ROsyB5IAIggyNTnUKVcglYDHpOaYzqfa
         RR9I9wbLWDm1V1UK5EHmdxv6SieK+5pAjD/2dKUzzKRqB54pLdJtEcPtxH3G01rJL7tb
         NHmBqvWBaYFgLKIlM3D7QlsfGS4cH+gDeO36ZHuKAaLEX10EFxFkY3+nuWCtdojIVGep
         B88g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672106; x=1798276906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=zc4b+UsPDo5VC6WoIaZ3AZ35FZ5T0RCIxOuZ14Yd51xrE1GIyTC3yvodpz2Pna/8ao
         9gPYMI64k8+FSdm0Z+f+FoQBJk92q2tytkEa2JndTp6wO0MsayEme+riZXah+4llgH4m
         cdPvofY2mY/HOyDbnhbzM5CgiC+DhZCv77sY9yUEFVgpw5jQAxPfe/PqeikW7V6Uv0YA
         lYjPO+rCTFsuxuoTlFobhxWDohFyHt4Ru44yd4mZSQk7b/KPHHgZijoT8iWyW9Vf2DYP
         M5kCaoa1CeY0GfAKIKxKQ5tlViYXNPEgIiIX3sA3YuhUPdNyjjUHX93sYupA5R1T265F
         wiWg==
X-Forwarded-Encrypted: i=1; AL+hErEWi6c/ErPmyd5v2uAm9rI7jL/dhG+tqYTsPjmUeGQv0lMel7ukZjemtfzuWf0wWBUyOCQZfg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEXAgPhkCCXvSqQnmStvnMzaz8utrN2hlme62DiQuJC6a9mXNPB
	nrgOMzw8x16gL0wUAEaqmjoDwfjPWuM0DEj5q6XjH9iJMKDG5U3+sjU5
X-Gm-Gg: AZFdTZefNfPHqUb/sJsOFfEnJ1w89cb1HF+XR0NHgini78qtaHMd+lC6ICrwQvsUOn4
	O2aEWEaL8v5MdYoQqQLgUch31ynPTRKn2XOzkDV76VIN3c8jP7LB0mR1Brwfmh1xed0MJX6YinW
	FTteQsjU+cA1iD02Gv1/R6edcTdmOS1EZAAoLzPVNP4F3ltbjNO744C4LVeDgUJzvC9FWNKkBpZ
	oejUhLhvWKD8FRQo3CUz4/i0MsMOhCgXr1p8fp9lWXbIxUIIrkCOu0kBcqiXcc4mZ98D5aSvZXk
	ktRFnSQIzWWKcAyIH1rdJF5MecL9b9QVU0JLiS5pxFuaxkeQkwLVIP6QbsUXKPDcPbKsRk9m/ka
	2C+QtleFcZfo9mZ/t28gBuq3fkRZamS6q0wty6v4FbEDoNLDgAWB1Br+HRXdzk/QKQaaqjkTPnM
	dI5MZYmUB6F+sUTVFWiqIO0DJDjoLRLnTcMX+vhkNzL57G8LvCsv06R29hjiKvb/7kpjfMPVB5x
	e35J9arEBeOaPEfZfAb0olqb0piMpB/EpzP3WYRb5keaja1wZyQE/HkfelZB81Koam8ljqBo5Ok
	4vpU0BhGa90gkSzmw4J3wubxOha23JEmTkzD/0xSwQum0sexsKwFd13TFv1dLQKrcXd9Y8+3z5q
	mAtVpAp0YqNRzJeK5Trzp0nczlCRj+8fqv8+t
X-Received: by 2002:a17:90b:1c0a:b0:3b9:836b:c850 with SMTP id 98e67ed59e1d1-3b9b405b4e8mr1705936a91.3.1797672106019;
        Sat, 19 Dec 2026 01:21:46 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm2098650a91.7.2026.12.19.01.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:21:45 -0800 (PST)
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
Subject: Re: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Sat, 19 Dec 2026 17:21:28 +0800
Message-ID: <20261219092128.42905-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
References: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 02:44:11PM -0800, Viacheslav Dubeyko wrote:
> How did you test it? A line in the commit message, for example the
> xfs_io -c statx output on nilfs2, would be enough.

On arm64 with KASAN and lockdep, on Linus' master 93204efc930b with
and without the series. For a file on nilfs2, on a null_blk device
with 512-byte blocks and a dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 2
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
reads at that alignment work and leave nothing in the page cache. With
the buffer or the file offset at half of it, they fail with EINVAL,
with and without the series.

But Sashiko found a problem with this patch [1]. nilfs2 turns every
direct write into a buffered write, and STATX_DIOALIGN can't say
"direct reads only". When f2fs can do direct reads but not direct
writes, it reports no direct I/O, see the comment in f2fs_getattr().
And nfsd, when set to use direct I/O, splits writes by STATX_DIOALIGN
into direct and buffered parts, which is wasted work on nilfs2.

So in v2 I'd like nilfs2 to report 0, like f2fs. loop and zloop take 0
as "use the limits of the block device". The commit message gets the
statx output. That changes the patch, so I would drop your
Reviewed-by. Is that OK with you?

[1] https://lore.kernel.org/r/sashiko-outbox-277370@kernel.org

Chung-Wei
