Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475476;
	b=nmlmGRZLYPuwE66zlAx8ae5rbZwciMeEM1Fn5dzOSq/nAunhfuQWXeM2bsxLqy2mb3Tt
	 hjqSNOrKIWbM+zNR5rtq/HVD5lanlwcfggXTzfuw2zdbW0LJGhzN2j9auGBjazSW2L2LU
	 ao2NnPVLsnNYWR9CElb5uynaGRWeWQZROXhc4OYiWsqZqIP2VU2H18neWTvEHAZP813Ah
	 JTX/e2JTImSVExgm+7AkYKyIh7tDwPI3kKyhNX1IEl73ZFnPTlUPuiDLMq71cZVFNOvSv
	 swdqZh3/PQEmbUHrO4peqWgRbqfJQBhyanairFaC73Gi+rz2JKPB3KCmg14liZ2fyqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475476;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OA91kqXeisW/rjl35wlrwefBBoym00lcaBSxV7Lc05Y=;
	b=gOrSRWQM2OlyDuJoqrxTKzg5WbrWGZwP7HJLvpx4uG9s/NmpqZjwHsL894+g2SZQFXrN
	 bE4iSeEPPoy8AU9uhgAAD4UNEWNiOb2TxV1nVvjWPuD222IZpir9G/BaIqtVXQ9WBMOFm
	 FJrNuXvhd3/t+aODOXoutq9zWEZyQayDySnG3q/OzbBgsU0Jvz0/8lZg1dZghD2DDqLsQ
	 qptX0YPOj8FOJA+YXdKzpCLeRNdG8Wvv6jK8p8CydgvFTZoXBif08awBd+KEoCH9ei/E3
	 H3AHcNtXbHUSfGjwQhZlXjPsjMfY9JbCiyVFeW3QuVZXuPWn67yLlUWFunTqHxsqPfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vvyFGmfP;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC0F1606A68F
	for <ntfs3@lists.linux.dev>; Mon, 28 Dec 2026 16:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0F1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vvyFGmfP
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 1868CC92FC; Tue, 29 Dec 2026 01:31:15 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475475;
	bh=bIZ0k/vBMUm9V08O2xF9WXzffgl4szDDenEOIP3FXp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vvyFGmfPk5ba2ciwpHIi1t3tOCyL0+LT1YwWNxo9y8v/t3epM9b3cCjVUR9Ea4q85
	 I2wqjzEcjL2hIx6YRWP/vOSdhT1s1eWrFoMXLv94jQuW+vsIp8bfFINuiWZ0XhshAa
	 nR+BzcjbPKI+um0vCZEybkbFIxovXIkZYZlv0fpfPso/aIzkInpv7ARGCwVqStYvmI
	 X1BGW3HfS6CoL7VvF6HrImIswmkdWlSg9x5Wl6h/LRq46LsEZdNURpwRk3I0+IEVUu
	 ii1oJS6fuS1swL3xPt284Ct1ziPFib1ewHQTm6nr+EVGJ5JsRnxeFhtcH/Chn79UXf
	 LQF7220XLvgaQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 03/13] fs/ntfs3: do not take a directory for a stream of itself
Date: Tue, 29 Dec 2026 01:30:51 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-3@snowrabbit.org>
In-Reply-To: <20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
	<20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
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
Content-Transfer-Encoding: 7bit

ntfs_test_inode() does not look at the name if the inode is a directory,
so the lookup of "dir:x" gave the directory and moved its dentry to that
name. "mv dir:x other" and "rmdir dir:x" worked on the directory. These
two fail now, since a directory entry is not made from the name of a
stream any more, but stat and open still take "dir:x" for the directory.

ntfs3 does not support streams of directories. ntfs_init_ads_node() has a
check for that, but the inode is always found before. Check it in
ntfs_iget5_flags(), before there is an inode to clean up.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: no change.

 fs/ntfs3/inode.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 3bb32712..f8d37db3 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -538,9 +538,6 @@ static int ntfs_init_ads_node(struct inode *inode, const __le16 *ads_name,
 	u16 roff, asize;
 	u64 svcn;
 
-	if (nb->ni_flags & NI_FLAG_DIR)
-		return -EINVAL; /* no ADS for directories. */
-
 	ni->mi.sbi = sbi;
 	ni->mi.rno = inode->i_ino;
 
@@ -709,6 +706,11 @@ struct inode *ntfs_iget5_flags(struct super_block *sb,
 		base = ntfs_iget5_flags(sb, ref, NULL, 0);
 		if (IS_ERR(base))
 			return base;
+		if (ntfs_i(base)->ni_flags & NI_FLAG_DIR) {
+			/* No ads for directories. */
+			iput(base);
+			return ERR_PTR(-EINVAL);
+		}
 	}
 
 	inode = iget5_locked(sb, ino, ntfs_test_inode, ntfs_set_inode, &ig5);
-- 
2.54.0 (Apple Git-157)

