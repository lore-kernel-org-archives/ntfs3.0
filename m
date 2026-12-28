Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455005;
	b=x4YpSEedvUSolLiRKwsyNYrm7XQKpBAjqyBCPIDXvnEhMBdMLuEF0xE2SIafl933DrGi
	 K/UgI6/azE0u5hpvOW3+9Df/1/yCbNczRqDb0F0d+IVQCQHtjZ9jO08f9tNPJh9rv87dW
	 2x9xkTN5clSZ8uTtktk4Mh89ytZ7m+DCecDceKRHKWQ08buF8qNW/kIJXvAMn0Iw3JI7l
	 z89NqbN0ZhfwSGAMs3n7wxdFH4pYR+bfVdJyaF14Age97/lxk2NGsMEsT9xrVeyMHrMRN
	 wsLEu+qSRyYVzCYPHFHnCLmLKZSABHS5OELqjm9HVb7xl+RhGSJuST/97tZfof3ZUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455005;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=vNGUe+rVQG89VnxrlUkXcOHnTSmK9i3PgvVAAC2uw1U=;
	b=nTYhIvHEQNRGNDzkPkDO7OAAdzOpJhV63EkJcvbQJuTbH1lI6y6kc0h9yvZU5l4oP9zJ
	 2V7uT/Un2N1AA9QLO9ll5iaPFCcZ/rBZ033mquxN9M+rd5977MYiCaKrfT0eCSRRVmQ+1
	 NbOZ13n3Sh2ROMe7eo2YtAaYsNzm7CHXjtX6g1Ra95r2ao3V0Si02xy+3J1AV4P+deQl5
	 w/kj7NhVNGCm4TXeFw6baQpY6Eqdg/I1qUpDvLq2l8oJHGhfOqZTSbsozMELVfT0guFmE
	 gc5GeKOAIMNMuHdoip0RX7h2PXj/iv3eyCNDh0K4YOUaZoZX9v1MOisdIdsp205L7fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=joiZotIy;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3716606A685
	for <ntfs3@lists.linux.dev>; Mon, 28 Dec 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3716606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=joiZotIy
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 61CD72C7;
	Mon, 28 Dec 2026 10:50:38 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=joiZotIy;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id CE5D2D9;
	Mon, 28 Dec 2026 10:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798455002;
	bh=vNGUe+rVQG89VnxrlUkXcOHnTSmK9i3PgvVAAC2uw1U=;
	h=From:To:CC:Subject:Date;
	b=joiZotIyl/uptD00pCbRhBWxjwnLYT7J0B7qMIwNDC5oFNgk8WLREjgc0d6HVW9qB
	 nC9PCyv6YP75o/Pt4kzBM7pgleyPxyVP7bII9vVpcrQn8QmD0ZinPC27rLq4NDdj9H
	 g0rBFkt+TXUqHxF5KIW1bfolK1Pt1VLcKbnsQFAQ=
Received: from localhost.localdomain (172.30.20.198) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Mon, 28 Dec 2026 13:50:01 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, kernel test
 robot <lkp@intel.com>
Subject: [PATCH] fs/ntfs3: initialize step before the run lookup
Date: Mon, 28 Dec 2026 11:49:52 +0100
Message-ID: <20261228104952.10011-1-almaz.alexandrovich@paragon-software.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-ClientProxiedBy: vobn-exch-01.paragon-software.com (172.30.72.13) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

A successful run lookup in attr_data_get_block_locked() can jump to
out before step is initialized. The error check short-circuits because
err is zero on this path, but GCC still warns that step may be used
uninitialized when optimizing for size.

Initialize step at its declaration so all paths to out have a defined
value. The allocation and rollback logic stays unchanged.

Fixes: 45ebf3c460d9 ("fs/ntfs3: account for delayed reservations in the cluster allocator")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261225055310.bKqZ0jlW-lkp@intel.com/
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/attrib.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 15984a9bfc02..fc13a1a54f8a 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1009,7 +1009,7 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 	CLST alloc, evcn, alen;
 	u32 fr;
 	u64 total_size, total_size0;
-	int step;
+	int step = 0;
 	enum ALLOCATE_OPT opt;
 
 	if (!run_lookup_entry_da(run, run_da, vcn, lcn, len))
@@ -1029,7 +1029,6 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 	}
 
 	cluster_bits = sbi->cluster_bits;
-	step = 0;
 
 	le_b = NULL;
 	attr_b = ni_find_attr(ni, NULL, &le_b, ATTR_DATA, ni->file.ads.name,
-- 
2.43.0

