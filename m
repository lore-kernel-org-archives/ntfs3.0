Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111335;
	b=h27gSYuw3hFcZP/i5N2WS8mDnR6UfTnkSKnNCIv/wbtlQqbO0k2y3SMncpVLB46WHEop
	 SXol3eN4BUaCy9Pq4NVkFZO3B9uXa4NTaUgjfPEyFOMGa5l42heykubgh2nYa39LUDCSR
	 DPRoo5LluL2Rpo+N/dXS+lvUSHNzXwFmejhNxJi7ROomXWENA+wNXLXLJdbBio/gsiOka
	 qCqXtMTRlLnz3U/F3r8fRkpRW2LYust/FQgluFUpRndo/TUPCpM89loT/RSk2i1wGVdNZ
	 PDZTnMMj5ru7O+EfTynWBxZAv6TIDx133KorQw47m7Sk5kbVgREdAHp5t1JPdnwxw8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111335;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O3wnEvJ5JaXltRDsAi87KHIGLKaIdmoNXFy2vPGR34s=;
	b=B8cHwTRxSiZPrT1TWP06x4TYqz8d8qcYiHk6d1OnKcKTJVCtzBuLfuFuAeFcHetSZHQ/
	 AjAEPf9FSjjtenNPJeWuMW4L88Z97H3t3RdbHQ8yJauTyM3U91AXGR67Ns8AhUsXbs+qW
	 Xcg+KzjJbSBCBUzzpwVGHvp8u8uT9auGIWZk7MuPMyLq93/ypZB6QQzdn8kpS2kgjP4uj
	 suxq9Ori4PcZSFBJK+JPOKLMp49HGtErTTDRoywH0PF7xnoxrWhGqu+ic6uzzUferM4Qa
	 Ff6IxiG9i3sbKqHt2aBu1z9eNiWDqHybAlpZul5L2MCebDBhIUAdmzfx7CdIihVmX3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=wA2XLcnM;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FF81606A336
	for <ntfs3@lists.linux.dev>; Tue,  1 Dec 2026 07:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF81606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=wA2XLcnM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=wA2XLcnM7iZz7OQNdNY3aNNqcANkiqj9+XZ979LbYUw5Y9Bzni58gX9RqnXLe75Rx3eZjYKQdmHdS
	 bVmYSjggmjSz3xD8TBsJFLUlnj5V4t/4QcoHQ+ZeRfJBl/BbFtvxKV7is2DxP+jPBS4EDThd+Cd4hG
	 UjAByn+/JkMg5jbk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b0e7be243d-2416c;
	Tue, 01 Dec 2026 15:48:51 +0800 (CST)
X-RM-TRANSID:2ee86b0e7be243d-2416c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b0e7be11d8-15ad7;
	Tue, 01 Dec 2026 15:48:50 +0800 (CST)
X-RM-TRANSID:2ee96b0e7be11d8-15ad7
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: Fix memory leak of ntfs_fnd on corrupted index root
Date: Tue,  1 Dec 2026 15:48:49 +0800
Message-ID: <20261201075300.1814-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261030085315.1814-1-laixiangwu@cmss.chinamobile.com>
References: <20261030085315.1814-1-laixiangwu@cmss.chinamobile.com>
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

Hello Konstantin,

A gentle ping on this patch, originally sent on Oct 30:

  fs/ntfs3: Fix memory leak of ntfs_fnd on corrupted index root
  https://lore.kernel.org/all/20261030085315.1814-1-laixiangwu@cmss.chinamobile.com/

indx_insert_entry(), indx_delete_entry() and indx_update_dup() allocate
one or two ntfs_fnd structures with fnd_get() before validating the index
root with get_cmp_func().  If the index root describes an unknown
collation rule, they return -EINVAL directly and bypass the "out" labels
that release the allocations, so a corrupted or maliciously crafted
image leaks the ntfs_fnd memory on each such access.

Is there anything blocking this patch, or does it just need more time?

Thanks,
Xiangwu Lai


