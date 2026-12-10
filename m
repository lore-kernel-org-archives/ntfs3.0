Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907968;
	b=pkfm8KxiUClw70ETI70i0WasAcfI8gCKu8RKV9Od3ZThvUH5frUPr01972nGvfCyi4Ru
	 Xn32prOrCQrQw3tYJqd+YhQzBHvMeVCNlMHHwVDMy1czwebbB8b5F/JZwST1JCJbqvm7P
	 AqgDmaCJM61tRkSTu3VT/selZs4yCkzCf75QBHNlnzz+kfMjPvaALqkySLzXFHLVTuDf/
	 sx9SdDHLOT7SE+tS5p3nCHfhuNK6ddZrkBSrW9/w+0EUOujMXOD59JECRaanunPH29ZXq
	 2O6BsQebrpOAOLzSAiWo4alu//sBlbCwyK87sQBB/r8Kk3yEpeUjwZA/q7nQgWK2CfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907968;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ImQHuOX3jSP+5Iemphtsh9OjZE56MU1eW00pZS5/YI0=;
	b=us+t0XfutadaHHvdx4ArcXzEzk7RnxzS/NWP4TqbxtwXdSSDXvD237fAY3ZNWQyR7d/P
	 CAqN3fsn8pc6qXfzXoaEt1MKnFFTyNR7KnlGZ8+I7qDVgNo5h9EBASyrwr1avMgsBv6Lm
	 iVjSK+JFTKSm5iG4C39Xog9QhPLxpVMryETsIuq8jEhp9aLYsPLDQym4fCRCjIfxJZSRD
	 H8icBzk2suyfZ6vJEJq1o3iBwYczH7ZlGJsiFwi8FR+n6cmgVVG/TX0eng8OnyV8H18Y7
	 ufRmYaMMIho9ZLAMZJXNzGZPugELer5br/j6VxnIZ849xpgm5RMnZlGrAMZHlZFhr9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhrfQcze;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317D3606A31A;
	Thu, 10 Dec 2026 13:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhrfQcze
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134B31F0092B;
	Thu, 10 Dec 2026 13:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907968;
	bh=ImQHuOX3jSP+5Iemphtsh9OjZE56MU1eW00pZS5/YI0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LhrfQcze5gTCh/oPiejVLt/+BfF5crlTKbm/GSSvKXUSG1nbuB9FhZMlSYcyIK01Z
	 iMmlYHKq2Y2Af+ZBfIGDBuUhs2MYK+NP0twyotrjVTUcPm0cm4esEeh/8IqTrdByr7
	 f6EadPQuEQ4UY5CN4nSgq4ZaMoIq6eNK3GKCLO3WnBwB+tRj1xen2tc9qhY9uO0k4X
	 5jZVkuIeqNtXYyUpWNnlvdBrlmfEPv8Xir6EyKI+5VF7DSaCpwRNongs6RMzqMEmwA
	 g7nf1cRp1uaemxSyWYf1iJ+bBjFAtinmtTr41z9ZRpNHV4+PYuV/Owx0mZUU+2Yuk4
	 p0sNv2pfuMGDg==
From: Christian Brauner <brauner@kernel.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
 ntfs3@lists.linux.dev, Marcin Mennemann <marcin@mennemann.net>
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261005223318.19303-1-marcin@mennemann.net>
References: <20261005223318.19303-1-marcin@mennemann.net>
Subject: Re: [PATCH] fs/ntfs3: fix SEEK_DATA/SEEK_HOLE for WOF compressed
 and dedup files
Message-Id: <20261210-neuformulierung-feigling-poliklinisch-84bad55effd5@brauner>
Date: Thu, 10 Dec 2026 14:06:05 +0100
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

On Tue, 06 Oct 2026 00:33:18 +0200, Marcin Mennemann wrote:
> Since commit c61326967728 ("fs/ntfs3: implement llseek
> SEEK_DATA/SEEK_HOLE by scanning data runs"), ntfs_llseek() finds data
> and holes by scanning the runs of the unnamed $DATA attribute.
> 
> This breaks WOF compressed files. Their data is stored in the
> WofCompressedData stream and the unnamed stream is completely sparse,
> so SEEK_DATA returns -ENXIO and the whole file looks like a hole.
> Deduplicated files keep their data outside the unnamed stream as well.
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

[1/1] fs/ntfs3: fix SEEK_DATA/SEEK_HOLE for WOF compressed and dedup files
      https://git.kernel.org/vfs/vfs/c/deec9960bdb4

