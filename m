Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983842;
	b=487VN45F39khCm/fkfg/9xnEjEYB2O+2NKQpL4IbymyvEQn1GNGPn9b9+Z/heG9EiWwW
	 2VPbuynNEd8zTTthsT/g7gyQVT2czljUTRQiI1Wxq+CA3mO3q0RiKUIseo75P87P8oZ/s
	 ddfMwSq4tlSZQvL5HWL8QTFDQeMFmk4uJhqWoPNM72xEm7e24NrtNynOkVzX36z1g0FU6
	 RgJ1UFN3sVc9GaILb86wlzd4zCZQKquxP7/aRBDtMvm9DIw+dxwWFllryQk2stPy2Zvtn
	 nEs14LQk0Yx+87SLuGypc62Xiiv+Uq+YuaENTyhmKky+QFwMlyCwZ2jUvrlvRcx7OWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983842;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=yB5DfBDR/bFgqsiJe4P8FXm1F8gcficwPX0E1xSPwSU=;
	b=LKndJ4zCXW10Fjb5vvvKcyg1Y7pXI+RtRhO6aZ8D038WZxvFOWVg7ISgBd6P/UXI+zPM
	 D85f7osHbE0oipqMci6nHaguXLL+OcMOpwRT82peJQH2U8A7935KYzTvlONKnFT340uff
	 Q2RioG5qbNoSUZ0Hexag628uu3hPGpZf7Ee6SRIO370K+1Fmqa/Cfkp2d1QiXlWVaOtWf
	 ln3B0y4Aw0zWwbWSg/kuQ462LnVaWyMy8fguNYl9ix/p7WwQ7scs5jzZmP58GkkQGtb+k
	 WdcsrFWQKW4Cvu6Oie/bHLAVs7NwwV5YlFMRHEyDlXWkMQTBxKjQt6/G0bK5DPkSoXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hynebVme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37297606A31A;
	Fri, 11 Dec 2026 10:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hynebVme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6E01F0092B;
	Fri, 11 Dec 2026 10:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983842;
	bh=yB5DfBDR/bFgqsiJe4P8FXm1F8gcficwPX0E1xSPwSU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hynebVmeZ9XSYhqq5npgM2m/2d+TryYkePGwHramsVRFAbwlh4Vmf3L85FCcKJDOW
	 4oTrmHutioJpqp+qAxwG+tlcBcRwbrXGUdE7VHjyLrVG/1cMEC5ys2uebBrYHpJGV8
	 qNOeUiO/cLzeqXIvGrjXbPNpuRRinB9InTXWdm85W842P5vlUCruYsAZn0cIgOvLTI
	 DnpeMss597maYaDEN0gWDmEPeyZu77q4j1SEaYaR4NYcNGZLZcFIKWG9/y/2BoCT5k
	 XUSVYODpwDQhgUGvQKiiFKLatFbQrv5NYgFfHgRgV5VdyzGTYK3TZPHXOVWj2GFTNJ
	 n3OEKDI9UvqJA==
From: Christian Brauner <brauner@kernel.org>
To: almaz.alexandrovich@paragon-software.com, ntfs3@lists.linux.dev, 
 Shuai Liu <847807867@qq.com>
Cc: christian.aurichzm@gmail.com, yun.zhou@windriver.com, 
 syzbot+5c0ed4f2974a8b100ed4@syzkaller.appspotmail.com, 
 linux-kernel@vger.kernel.org
In-Reply-To: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
References: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
Subject: Re: [PATCH v3] fs/ntfs3: fix double ni_unlock() in ntfs_readdir()
Message-Id: <20261211-messbar-korbdeckel-ungeeignet-6e1855c69026@brauner>
Date: Fri, 11 Dec 2026 11:10:38 +0100
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Thu, 03 Dec 2026 23:45:01 +0800, Shuai Liu wrote:
> ntfs_readdir() drops ni_lock before each ntfs_read_hdr() call and jumps
> to out if the call returns non-zero. As posted, the patch that became
> commit 7a5aa6c45072 ("ntfs3: release ni_lock before dir_emit in
> ntfs_readdir to fix deadlocks") used out as the label after ni_unlock().
> It was applied on top of commit fb058ccff579 ("fs/ntfs3: take ni_lock()
> once in ntfs_readdir()"), which renamed out_unlock to out, so these
> jumps now unlock a lock that is no longer held.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] fs/ntfs3: fix double ni_unlock() in ntfs_readdir()
      https://git.kernel.org/vfs/vfs/c/a373eab19c7c

