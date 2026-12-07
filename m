Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662855;
	b=g+ImdNjF55NvxTOYQiEaOSPKvPiB/EPhgQSyKC5+alahmqghtXBgyYMpiMJFeW2A8QU/
	 ooG/4X1M7LTn2PuxTSIxTABmGRb0uFDaJo/EFFisd3X7LfXCha8YMbpP0WN6pEKyuHh7s
	 GLI+1AACR/w3+5OU9tQMiSH5QZNd5mA6Mub3emo+qv+0PUIqMKnWn/CkUtCprwr2Th97J
	 4Y1N6B5q7x+mvpylKEiNWaIvvwwT4sHv8KI4zwt8RPEKhSkNR23ZvR9PnwXlPKVm1ES8D
	 FEM730X9yyCSOqsumXri6Rr/UkiFn0ZPf1RmL/CYelRzpep/3P4IIaonrqHpqeCPqWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vipOmehxunOOiFnQYvhO1hFFcpnmJ9s+MuQ0yDs36XI=;
	b=zR0h4jTG/ZfRiTljgZHS7AM13LBBijyWECQwlxg6zmwT6Wx62p57X6dBy8BUlLqx1aWO
	 7ulIvBxEGvkq5BUNJ7UDTbwGYbUFpOBWd48mLdUf2W2ctRYFByHmO+Pt4+T3ASHjcK6qV
	 d4dtvbnhFvXQY4Eiu3alU/2jM2kNlcvrLj2crq+aS/FxpjS7Op2atY/AZWH0me+0H6RNG
	 PSo0wOIbgicIFycI/4owjJg/jUftB58tamyFMQlEoMiUonIV7F2I/XIYIi3maeGK2AIwA
	 YHeK/rOrvjkuyGVA1+0Cj+uKlPy69mJ08vju2hzDMujF4oBZacZP4TeTWUiSfltEVlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=TR7l1Qm8;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65B5606A31F
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 17:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A65B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=TR7l1Qm8
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so4673020c88.0
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 09:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796662854; x=1797267654; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vipOmehxunOOiFnQYvhO1hFFcpnmJ9s+MuQ0yDs36XI=;
        b=TR7l1Qm8z3SrYPR9ihRxpQTc7hdlZe7QWTEnbKa1dUyIENjEqZjQ+F/aHNt5g+1n2G
         pc9ytkmNRFGR65/FD4pmo/Bpu8KjpKv7WIWxBoxwTgX91Oue9zytQg+SgnOapBpOL6R4
         dXQSsArtFB/sT4I2DJ/7LkJVwQ7bICcjCLZhI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662854; x=1797267654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vipOmehxunOOiFnQYvhO1hFFcpnmJ9s+MuQ0yDs36XI=;
        b=sRiLhIhRvQO6Yvq9rEqHHGynvEZFBhfg1IdES0ROX8sfOBm+tEte9DMmd/m02q35+h
         C7s07oR7xgkKofTtumfn1Olv8dtcvgmFb6sS81d6Q5+15fLg1UjtwXPYJJKajz/5Xdb2
         2IOyxlW4lAVhDyhV0D+srXlhTYTkua8Niz48MO9lM2Q2yoWUan5meElwqNvNgnL1vlLc
         oQRlmHXM6ZQGZQ1zwBtP9ZQFDADik6b/kucqReUjwCkXRfkO61jZm2rq3FCcYIpP8Jen
         LeCebS2LqnLX8DagsjtKV0FvXRYJvI+FAM/wArIibozume4jfBT7XvLOm7l/sNwmUbqo
         S8GA==
X-Forwarded-Encrypted: i=1; AL+hErEY3tP43FUoeNq6jXNDj9/Y7Ya/eEilt3rqDuSTLAX0eyE3GG7AP4SFuZkOdg3ZRSv59bs/Ig==@lists.linux.dev
X-Gm-Message-State: APuU4Z/avltEFXIcGs/5IYujxkEe8Cx2hj1vzAMCHGNzdZ3C/K4uVYL+
	EDfNVNUXoqIimWyq0mADmWcvF1dQ9JAT74GGAbnZaM1ruocaXHnY6wIRa1kiGe2F/rQ=
X-Gm-Gg: AZFdTZeQANgcEDZ8iJUFendk6MpHfMdHZjrARrnGGS4F0nBaDA7MzA52uqLxOgYbqfn
	kpDpFNjwOF2ZJJ2vH3vS2lgdh4f3wb25htIx/xUFg7y1HwUB5ZQDeRrmV/SFe5BABIUK3h8mT+9
	/7W0i696B9JgVaAY1IzKat2zfyDEjbKoKhYJPnJTu/QfylDaZ4NfVMZ9pY1zHHR/d45syx0AB1c
	vk7AdI8zGU+LmebyEqzN+16+BI9kkuZKJ9fzFX4UJKPlNoDQFTpiIt4cONjbfzXgv4i+ph4WIBx
	GG3qWH6AVhLLcPZUJiBHLjZ9A+7yrasHThcakK+ehG+Zae+PsFXqf+gKD+QVhrYfzWvn6rIxzeF
	Q2+xHP9DswHoVYq93f76oTbX5V21pL7JEa2JfL88YlxsQuonyIuA77i1GZAM1siIdM+4+LRytJ5
	bZsMDvuyVuiwUodvRQDezBaDIwkrs3sol6UcGD1PjUgcDqbYxgsbHZk57+aRdBa85YB3y5L68Tc
	8F7Xr9qJCjSuIjGBSC35Z9jYGevXbLPNH5oSUtf5z7VKVImCB2b+WkWEqBWnEvRj1mg8uQFdRTe
	pHUG+zZqangP/f6Cuo9okj4rTllI46eo3AGCzOCnG5OrWmrt1UwZN5ycqhQ8aXYV1APyVVCWOOw
	OPJoqbajrlP+zLPhViPJ3chmBx+5KsoHhwQ0dMG6zEBdYYJXW6AFjg7Nm8s+y8HgD
X-Received: by 2002:a05:701b:4213:20b0:1b5:888a:a1a4 with SMTP id a92af1059eb24-1b5d70e42b3mr11348789c88.19.1796662853194;
        Mon, 07 Dec 2026 09:00:53 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm34132672c88.12.2026.12.07.09.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:00:50 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: do not free the base inode's attribute list with a stream
Date: Mon,  7 Dec 2026 22:30:45 +0530
Message-Id: <20261207170045.2895105-1-piyus@iiitd.ac.in>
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

al_destroy() works on ni->base, and ni_clear() calls it for every
inode it clears, stream inodes included.  So evicting a stream inode
frees the attribute list of the base inode, which stays in use, and
does it without the base inode's lock.  Any failed stream lookup does
this: open("file:nosuch") sets up a stream inode, ntfs_init_ads_node()
returns -ENOENT and iget_failed() evicts it.  A reader of the list at
that moment uses freed memory.  One thread opening a missing stream
while another opened and read an existing stream of the same file got,
on a plain volume:

  BUG: KASAN: slab-use-after-free in ntfs_cmp_names+0x19d/0x270
  Read of size 2 at addr ffff88802a9770bc by task p/9427
   ntfs_cmp_names (fs/ntfs3/upcase.c:47)
   al_find_ex (fs/ntfs3/attrlist.c:225)
   ni_find_attr (fs/ntfs3/frecord.c:223)
   attr_data_get_block_locked (fs/ntfs3/attrib.c:1048)
  Freed by task 9424:
   al_destroy (fs/ntfs3/attrlist.c:34)
   ni_clear (fs/ntfs3/frecord.c:110)
   evict (fs/inode.c:829)
   ntfs_iget5_flags (fs/ntfs3/inode.c:741)

Without a reader the file loses its list: its other streams are no
longer found, and after later stream creates and a remount it showed
no streams at all.

Let al_destroy() free the list of the inode it is given; a stream
inode has none of its own.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to c3500c5ef648;
applies to next-20261204): the test above reported in 3 of 3 runs of
300 rounds before, 0 of 3 after, where the reader then succeeded in
900 of 900 rounds (8 to 24 of 300 before).  After one failed lookup a
file keeps all its streams across creates and a remount (it lost them
before).  Reproducer available on request.

 fs/ntfs3/attrlist.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/attrlist.c b/fs/ntfs3/attrlist.c
index 8710560cf294..674cf7f4b938 100644
--- a/fs/ntfs3/attrlist.c
+++ b/fs/ntfs3/attrlist.c
@@ -29,7 +29,10 @@ static inline bool al_is_valid_le(const struct ntfs_inode *ni,
 
 void al_destroy(struct ntfs_inode *ni)
 {
-	ni = ni->base;
+	/*
+	 * Not ni->base: ni_clear() calls this for stream inodes too, and the
+	 * base inode may still be using its list.
+	 */
 	run_close(&ni->attr_list.run);
 	kvfree(ni->attr_list.le);
 	ni->attr_list.le = NULL;
-- 
2.34.1

