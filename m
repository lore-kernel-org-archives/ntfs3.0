Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692750;
	b=S5mBQlKCCmPgXB1CBlsuGLq2iz1YfEtEhlK/fCTi1y3nSYFmLvBOMaMZaofoJGGPMZKE
	 BY1Cr+xstbr5k+FaMMYsdxyWX77cbsjsyHaA9zci+j4JmXXC6VwsKSMCHRx/UBRpwtX9w
	 7LFiaTzoCDMjmkj8RQLEoptnw9JrRwqiSjyXbD1bz+dntBVpARt/YPkJM28V4NncthIOd
	 dooU50hZWNeva6oNoLuFrnmuSiFNhY/F8MlsWe2O8SjuF8+uK2x9wCiLG6QF5A48sB/FT
	 yMUd6ObHOQyH11J7PJZY6GhmVgiJ6GSuhdlgjXYGm5tgXU9Eqbm88w+KVfqnCdJ7s5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dXlq8ABr8HZx9czzuXpm066RQq8js6irvn9hm2BpxjA=;
	b=tVQoyL4qzPRb/xgqX9hK5SfZ/CsBQWZjXAlo8yFd5tE2M5R2SSc2eRj6ZM88kGtt7oXT
	 iu+N0D89DBfXtlJ3OQztOKScgZSSnr5rrhKctYnkXXYk3YlhGJbx80HZ9a2gssDZfjxzR
	 Ga3vG4hJrLpcTZVvvnrvY6WmsOrB9oKZx2regGgPdYHJojIu6BjzRyeAAMserbvcXEYIn
	 cljaXXsuvlD/nU31PFTnmjKPYrk2fHc6c8qG00pxDsow9wO10QUoWwNbxsvqmfdRoG8gZ
	 YKXvhqO2+dT29EjWpWnsEGgCGxmQ8F84DjHHd4UuN/H5Zfw5vVW9BVPDf2ysNRI09vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QbmSNe2P;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C62606A31D
	for <ntfs3@lists.linux.dev>; Tue,  8 Dec 2026 01:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QbmSNe2P
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so320033c88.0
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 17:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796692749; x=1797297549; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dXlq8ABr8HZx9czzuXpm066RQq8js6irvn9hm2BpxjA=;
        b=QbmSNe2PfWPMNWFW32xR0ynCYGqgAc/CDWtTkBWoxHgRTPAXCrXPDFw0cpc9yqI/UN
         ktkbNyxVCJ1RgUT9wrbN6SvT29dI/W5PKnnrjL0IEfGmTMAgHW26LHnhpxZsxd00ve1w
         Vg3EZvKFXz6nFzOrXALonb0fd0C0L/RYc6tu0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692749; x=1797297549;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dXlq8ABr8HZx9czzuXpm066RQq8js6irvn9hm2BpxjA=;
        b=v3j9eAegmytELSCOkXRiIVzwvg5XBpbAQl9q5Pa5d67k3k/XqlYnmx2+FOBsuyKJjx
         D4tCcl2h885zerR7G+gBbf72LuRXoRWOwwmykAJeVMxG1xkcfZlwAZqMgTuC7OCYRTjw
         1VguZkIgnXF2Bvx2CuCXKP0C19lRFge2XTKWVFgTYrNf3DXUXEb0IhLIDtGEXvx5Y/++
         FPmdfrB2Ukq17URIo/tMKZjc+fhBfjWTjMPimMfCdRFMxD+PfPJayExZtHYvggjP9LOi
         E1cZNk5rUYFNR07MT7WN2MV1148Gi/H4EVjCGW2o+N3kdH03RPWXq5bgd8exArkwTRv+
         HBsA==
X-Forwarded-Encrypted: i=1; AL+hErESXQutXIlHuopmOYpWUxIFGay7j6NsMecLwBsGvPRkTEL1E5U9K51i17p1uxmzsYPel6kHUA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8A8xGU1dmoNn8NlvnafTZFPkJeNSD0MtBrz8wJPQnPWj0rL+aW
	jd4x8owUyxlkj77TBDN3L9Cd7RkXfcI6B0mdDUFg8AlOD8jQJiEF492BDzNHkUkgIgo=
X-Gm-Gg: AZFdTZcW/kdj1Wjo2NQ05VwBAlVxkBEYKuYBEhUnLzEZAMw4YENSimevPQsEKJ/eBPI
	kBZTnn1V9ScnD2+rvQJvyu8gVTkD6SKQYMlwvqUy7xdLNBw3c/3oA53gUZetE/N15B+7Y1WsNJT
	hmcr4FBJafOIgS8PAbfW0kjgHAf7UrqQAAJNdJZ9JAl00LNZ5gJKDjzUfGdhE8AKsKrhUlvn0sI
	xVVL6oZT5jcD7izuwFYnBzGNAszFGuf4r+/ll4MpZiFM8t15sN5ilYudRS6BGzxhHgwsM6fKxR9
	muIdAlPkYxNtW5n/NCAgnj3cxmKESTemKRUqONyqWve+h1YZh+uJtA/hRE1+q6J608xWgVNQY/Y
	e7gl1WxTGOF0hqr+lkDnnRVdxlslxPXn4DI6S0ioL8F5KHKZzixJaGj1+35WStT3aL4Fbd/135L
	pb1BMmt738T6RnB3zfehhLU4zINx7KIcRKuMABveMOkm85y0plgtB2lMVBq1uJPlIWTWbsriQyO
	86DDMUXIvSmNSgVmtt2AUF8jkGdzeJ0j27KnD6hpoYtQ0VdryNnVRps3ccNCmfBLynRynZpFHRx
	d47nAGKKFDbCIqYyoYz6xsy5YY6rn54WLC8X28wHfgjqOIA0DGGGXv/BrfVFeTxtrk970eCzT+9
	L/+Bs4B4lyZkD7/clEFTqT7Y2b90ysqAVwQP6i2ApBAFXn/bKOOeRmjWylgg2xUVX
X-Received: by 2002:a05:7022:ea8d:b0:1b5:6e28:a2a6 with SMTP id a92af1059eb24-1b5f380078cmr1028398c88.9.1796692749026;
        Mon, 07 Dec 2026 17:19:09 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm39794343c88.1.2026.12.07.17.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:19:08 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: hold the base inode's lock while setting up a stream inode
Date: Tue,  8 Dec 2026 06:49:04 +0530
Message-Id: <20261208011904.3084222-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

ntfs_init_ads_node() walks the attributes of the base inode to find
the stream and, for O_CREAT, inserts a new $DATA attribute into the
base record and its attribute list with ni_insert_resident(), without
the base inode's ni_lock.  The other writers of the base record and
list (setxattr, unlinking a stream, writes) and its readers hold that
lock, so they race with a stream lookup or create: al_add_le()
reallocates the attribute list under them and the record is changed
under their pointers.  One thread creating streams of a file while
another set and removed xattrs on it got, on a plain volume:

  BUG: KASAN: slab-use-after-free in al_find_ex+0xea/0x310
  Read of size 2 at addr ffff88804b835004 by task p/9515
   al_find_ex (fs/ntfs3/attrlist.c:162)
   ni_find_attr (fs/ntfs3/frecord.c:223)
   attr_load_runs_vcn (fs/ntfs3/attrib.c:1492)
   ntfs_set_ea (fs/ntfs3/xattr.c:353)
  Freed by task 9518:
   al_add_le (fs/ntfs3/attrlist.c:336)
   ni_ins_new_attr (fs/ntfs3/frecord.c:438)
   ni_insert_resident (fs/ntfs3/frecord.c:1514)
   ntfs_iget5_flags (fs/ntfs3/inode.c:569)

with slab-out-of-bounds reads in ntfs_set_ea() after it, and once a
general protection fault on an address made of the xattr value bytes.
Two threads creating streams through two hard links of one file hit
the same use-after-free in al_add_le() and ntfs_cmp_names().

Take the base inode's ni_lock around ntfs_init_ads_node().

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to c3500c5ef648;
applies to next-20261204), with our two other stream fixes applied so
their crashes cannot hide this one: the xattr test above in
4 of 5 runs before, 0 of 5 after; the two-link create test 3 of 3
before, 0 of 3 after.  No lockdep report.  Reproducer available on
request.

 fs/ntfs3/inode.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d182dd..18f3dd2b83aa 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -727,10 +727,16 @@ struct inode *ntfs_iget5_flags(struct super_block *sb,
 		}
 
 		if (ads) {
-			/* base record is loaded. Init ads node. */
+			/*
+			 * base record is loaded. Init ads node.
+			 * It walks and may extend the base record and its
+			 * attribute list: hold the base inode's lock.
+			 */
+			ni_lock(ni);
 			err = ntfs_init_ads_node(
 				inode, (__le16 *)&name->name[name->len + 1],
 				name->ads_len, flags);
+			ni_unlock(ni);
 		} else {
 			err = ntfs_read_mft(inode, name, ref);
 		}
-- 
2.34.1

