Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924644;
	b=vBtFud2tqdZH+ynagWQiNJna/kALu/TdMRw22RJUy2YyOjAc9L26AT8a+pKlVXTZTj1V
	 Lp2SZg52qzt1L6n+SGd2KP1i0iLrFrNHCVKdDqGp5e+wv18qYPrEkjm+udhd16iwgZ5Vo
	 /ggFJUtALUkFqHDjJk2WgsB481oEceoQ9bCXfiogH34xWa5XFAqcE7+oPKPNcxtZtx7o+
	 rtZvpeOvWEQlgnZRb1xZ3aJ0Y2aVzSF6ucs3BlP47EvYj+hX/+yfDyUmTBdst9RnLr2Gv
	 l6RWgItsJxSt7GRFfVuYp2k7O4IiuhIfCwveXjjdKhO0BedgBlFL1GhIPfxsiFK+Rgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924644;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=mjbkvNwREqBaxILDaHoMFIyVY0KuBHl2sZu7P0ok7Bw=;
	b=fnRjxw1WMWlr2v0z6SfNJofC9ZSz2IjjdaXSqrQ6uZJDdFsbMliDr1y9HlnVQA0PnHDv
	 vuwKoqgdyedR4teiKodiA8qZ8zCcSatKNoGWnR50s/xSCYpZZmulK3uMmC/oP5nYejrgd
	 /ld66LZGA3HKFfO6/4DjaRpGZmN1VLEqo6X0ykbT3PV/b0yUM7Cg64MY1m4oN37PGHCvg
	 UzUw8QwZVnlrh2Q1mbiuCjuWyfg4cPC+XHzsGy6eTUh7eTULvLJCZ3v5UCJahVpt8GFVX
	 x4Ka6oEnNee7G8jek/qmVkce0YNPzB1ju1ZAL2hxdRD60UexKKl1Y78vhLz8CjIfsww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F285606A31A;
	Tue, 22 Dec 2026 07:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F285606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 86B4B68D1C; Tue, 22 Dec 2026 08:30:39 +0100 (CET)
Date: Tue, 22 Dec 2026 08:30:38 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>, Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org, exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org, jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org, ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Message-ID: <20261222073038.GA9118@lst.de>
References: <20261218101202.241119-1-zwwe1f@gmail.com> <20261218101202.241119-2-zwwe1f@gmail.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218101202.241119-2-zwwe1f@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 18, 2026 at 06:11:52PM +0800, Chung-Wei Lan wrote:
> + * File systems that do direct I/O through ->direct_IO use
> + * __blockdev_direct_IO(), which needs the logical block size for memory too.
> + */

> +	if (inode->i_mapping->a_ops->direct_IO)
> +		stat->dio_mem_align = max(stat->dio_mem_align,
> +					  stat->dio_offset_align);
> +}
> +EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);

This is wrong.  __blockdev_direct_IO and the ->direct_IO not quite method
are deprecated.  I'm also not sure what the check is supposed to do in
a function that should only be called on inodes that are supposed to
support direct I/O anyway.

