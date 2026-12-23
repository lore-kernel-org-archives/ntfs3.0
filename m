Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991435;
	b=frYRDiGHuR5zsNPcSiyP5DQ8SyDV9PD/Jrm3r24yJMrv8BWyMvayqoRaXB9NktWPUOf3
	 rVeNlzq3M58brNKK0YcCZWFE7B8GTivpi+InQErWgdCHyxRnOtY3F9MMbc9169O0ROCHI
	 MqiT8xMGIngEW6Nv1389dfD9BjWyA12hb8nNwDYllDx/2aPm7KsdvOdZQXNLajcYRyR5m
	 hYkXAteMQTkMOIYUO/sr1KZEVPiFFH9UgbdXH3h5gh4c5OQ6mZurMyDa6UM5Jch11fShL
	 bb8IKPeK3jjVgtoAm5LknrEda6bS5WbEMtakBE4C89e4NcxcrchbabcYF8rmW+Fi21g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991435;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=w3Sl2KZhw/7xivWBzEuUaBPOEpkZ+KKnJCyQrU+pZwk=;
	b=4lHXDxBlxDcMGF88LIzcH00Y8v94YM7BQg6uRWSc1y7tjsnC296Q3/V957Xt9oPUMi3p
	 bkUTl8jtHmatUgi1/4WL4FeWIG+h/g5w0nbO7aI+IMCd0SHxCXlkZaVipbR8yAVbgbUIg
	 nlKe1waWBH6uqeYw8W0Pc2CZKjHXG9nOZYoxdpoNQE+reIBBNG+W9tS0ZHP3XrFgJdz85
	 lU8D+lc3xHBTFYYi+hXdJNEoc6GsKz2BNDwp9Yo1k+cLieD8hFf+xg7xD/4Zf16d6nV2X
	 J+kZ5OGCx74IDctzmIAcGn4Zwliyb8We2XDzxG1HhlxRjBoNx2pJpLuhfi5ohcVqMIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=gmUga9zW;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 824A7606A68E
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 02:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 824A7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=gmUga9zW
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C6558C9358; Wed, 23 Dec 2026 11:03:53 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797991433;
	bh=t/YJvF42UpHXJi8OGAGP98QeJo7pX4OgNJO/Xcwys0I=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=gmUga9zWWjcCJM7Qlz2OJrQNGF5wodnFMN0tu471iNLJYF5BgyaYfFKJImzJhORd7
	 BghJpA49Hb633pH/UhF9ASHwJrhMjLRonlPD+KyUnCosPXZUoQopFs/qZm9HgpK4zy
	 uiC1HbQfCwu0nmFWTsTn5rQHLx1O1/lZdg0ONBjjVo694ykkrMbp1KAFV1hwzVcnzq
	 xkHSxS/wt2hBsksV6HmcTcS0Sbdskc2Nw8Ml3jaJ2AnhyRLDBMUMWp6hBih2jbhRrW
	 /lDhmvRSaJdu3RJP8scnRrdNqblW28nkW8T12Mi0pdvFaQYJsQr5CpLjJ7PPrM38i1
	 KzHyBnOh/tWMw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Richard Varone <rich.varone271@gmail.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 2/2] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Message-ID: <20261223-ntfs3-03-2-v2@snowrabbit.org>
In-Reply-To: <20261223-ntfs3-03-0-v2@snowrabbit.org>
References: <20261223-ntfs3-03-0-v2@snowrabbit.org>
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
Date: Wed, 23 Dec 2026 11:03:53 +0900 (JST)

When a non-resident attribute is truncated to nothing,
attr_set_size_ex() sets evcn to -1 and leaves the old mapping pairs in
the record.  chkdsk on Windows reports such a record as corrupt:

  Attribute record (80, "") from file record segment AD is corrupt.

Richard Varone reports that it does more than that: on Windows 11 a
program that opens such a file hangs in the open, and with this change
the file opens and reads as empty.

Leave only the zero byte that ends the mapping pairs, and shrink the
attribute to it.  mi_pack_runs() cannot be used for this, it returns
-ENOSPC when there is nothing to pack.

I tried it on two volumes, one where files were written and some of
them truncated to nothing, and one after fsstress (-n 4000 -p 4).
Without the patch all 16 empty files of the first and 3 of the 90 of the
second still had mapping pairs, and chkdsk exited 3 on both.  With it
there were none, and chkdsk exited 0 on both.  File contents were the
same after a remount.

Fixes: be71b5cba2e6 ("fs/ntfs3: Add attrib operations")
Cc: stable@vger.kernel.org
Tested-by: Richard Varone <rich.varone271@gmail.com>
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/attrib.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 19cca8c..2cb6045 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -819,6 +819,21 @@ pack_runs:
 
 			le = (struct ATTR_LIST_ENTRY *)((u8 *)le - le_sz);
 		} else {
+			u32 asize = le32_to_cpu(attr->size);
+			u32 roff = le16_to_cpu(attr->nres.run_off);
+			u32 nsize = ALIGN(roff + 1, 8);
+
+			/*
+			 * Every cluster goes.  Setting evcn alone left the old
+			 * mapping pairs behind it, and chkdsk on Windows
+			 * reports such an attribute record as corrupt.  Leave
+			 * only the zero byte which ends the mapping pairs.
+			 * mi_pack_runs() does not take an empty range.
+			 */
+			if (nsize <= asize) {
+				memset(Add2Ptr(attr, roff), 0, nsize - roff);
+				mi_resize_attr(mi, attr, (int)nsize - (int)asize);
+			}
 			attr->nres.evcn = cpu_to_le64((u64)vcn - 1);
 			mi->dirty = true;
 		}
-- 
2.54.0 (Apple Git-157)

