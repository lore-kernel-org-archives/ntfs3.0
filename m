Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653826;
	b=yVV8KPIyeeg39SOzNO4Ia27ISdEhChD+l/tUdjXClFiAWoWbDIu76KJAvQQtP6rEJoeC
	 4+CMmxvSs5KCUXS9t9pzKC1UXt3ErwOam7OZoPYbsaC/Sc8ZJxkbbwncx44clEg8/La8+
	 86sm5ldInTkukQ7rKhhPxFI/AQ02XXGo04ra6/4O0LRK8D8tz+hgap7ss0ggjgrscU6FT
	 b4UCnEX99rOOQsw9wuTDhP5zXzVOWWA/jx7/W+7RJMn8tpJM0YtuppUzBrnIdJ5jyHoV4
	 4hCMr6wylGpOz3m/m0kKr8W7p/Wy1UVsVxSi4Nf0R3OiNbpFnYqG/3yljbKR0xk1ydQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fr0t/m0NFxRDbeKODoJXGHpEeRQObVVr7a0GpYUVhJ8=;
	b=nI74CCj4+LMRLiDYfM2UcZVC3ljwWoEA5THG4T/9Om8fYIlfGGbyYp9RCtXe3GhWyX3Q
	 nXWEiR217ibPRK0VyRrIpABwFtbVqKARPlx67DbTrwYk7tE0oxrUdZYEvAn6gVYDCS0V8
	 R5kLBZK91PIUQDXCgWdwTYD8Hgxte4FXwQAYwe8o4ip2mwff4SpHhNR2jiROrURf5uAUb
	 WWb65LHbZGyXPRzFmBa2loQDw5cPJ7GTddEZyRp9f5P2Nh36UnKlqXWC3g3AZZ0NZ7j+2
	 8+omJ8BeaXHZ5jBaVOPE/nLnd/0uFElx915atvcsJQJsIDIo0lK2FyZxBbe3dS1ECCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=PjAqnlLz;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7B0606A31D
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 14:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=PjAqnlLz
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so2078813a91.3
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 06:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796653825; x=1797258625; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fr0t/m0NFxRDbeKODoJXGHpEeRQObVVr7a0GpYUVhJ8=;
        b=PjAqnlLztgq+OQICWv7gUUVLGZudw8j2iYKwoDZITwApGlFdC97iz2tbCdq65Vo7av
         KVIowLUzWqsRZw5WGRT87PT30SAVvLVZsk66tuRrOV87OzwW9aOB8XWs3dYo9mBzdlSl
         aee/VL32KkUFyeXOIzJtyoOfcUIMi5CPgeEJQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653825; x=1797258625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fr0t/m0NFxRDbeKODoJXGHpEeRQObVVr7a0GpYUVhJ8=;
        b=TH5wO3Vn63DXBtpt9vUQCxHJ9u3Tbw5W5K/p1oveNn10ftjqIPyR2AsHrql7FbDj9F
         i/xgg3In3dUPPFqmYibGrPQTAH7roucd0QpjK3iSkXKpM0tc0yV7cvbrC/ZGaxr9+sEO
         nOGWs1Y2xmgc3U6Dz0YS6EeJUgX1ekrlgzcfLY/OtojwoVWVCGQLsySGVtoUjs4lG2L+
         IzCi7KyztgbqQmUxdytqFcAffjhwsd26xfblAhBSKpFqH5xPxIT+RBo3vZ2EcDy5Qozp
         i22XxDMwF+4FgoG86xnsIa5O7LyIfMLeYOS6TUZhPSjGlxcy8BXOVoweJIEi0RNeLJBy
         nY+Q==
X-Forwarded-Encrypted: i=1; AL+hErE68N6ZHnmDENEAb1eIXmSnpJPP2BT31ZUz8ewByzF102j7LCIy2Q1wBnMI4IY0vJPXERZCgQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHnOS9VbqTI106v/j71kT4orH8lnCVErAgejTtyzxa5AM8fqp/8
	XRoO7sCa1hREze3wtYGLS1k3QzKXJaTLPclNljkQkK+ntCHinZx75uZjpTUuT+ZMdjY=
X-Gm-Gg: AZFdTZff6cmEMmqpGGicZ24/1Yu9WWMDRsEcfp0L5nQhyQwYu9CwH7MR7ZkllVXI519
	5d8IWWEnCuQ9ya6khZ8BlSNaCseTZWR859kZAzGU347XxKv5ewyWwPL9PXRw8dsu0uqjC6Lh0bm
	N6U2tjj8JgSKofY+7dL+0HBoLtEZSw6zCO3LUxA9hSBVWpjuKZZLB3Y75dHOkFoAFmRfDEWYjJ/
	gp7OtFY4eaxg0ZZKED01TEmtAxc4hppWETtxsH0NZv+GqxLShpsGyrS0sWCc7gZBThmzpHlWinn
	sjp+bEdZ4wZj0nmJUH9TWOMop04ScdCUonAdqIS/HhsH6BjPIUfwb/zhAPMcVhT2NBu0X7/RU7I
	9QtNFoS3uNmVrQSNFdRXlcpQ5j6TJ2NMxeKN2LkbvJsOPNbOdiyJNiVGsYR/xEKA8tER+dl8hHX
	6IRJkeobTGz7aXRRJM8G3zDOS16162yyDah4TmMLUjzVugpaOzDJaWkkTF/nbnc8HrRRMyDyB8v
	jLdnhHQt0zFOyJWOYaPxqhC7SJBsHW0P5+GKYjGkSKpuLCwTI5QGO0OM+TtTea/f/KA2zXWNiMU
	GHUytQCcXwWrhaJrhkRkWPM3UNcJF29Oc9JvbfOcmMB00JgWpCRPufhbgNOff8r5GaY4Kd4A/rH
	wtm8Vhw27wfjrsdM6RsctL41tvckuerbGhk83kGvxGp0gMZWnJROdIjH24uQcvRLR
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr10523955a91.5.1796653824582;
        Mon, 07 Dec 2026 06:30:24 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm17311374a91.16.2026.12.07.06.30.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:30:24 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: stop ni_query_ads() at a short copy to user space
Date: Mon,  7 Dec 2026 20:00:19 +0530
Message-Id: <20261207143019.2691260-1-piyus@iiitd.ac.in>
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

Reading "file:query_streams" returns the names of the file's streams
through ni_query_ads().  When copy_to_iter() copies less than asked,
because the user buffer faults, the loop still advances vbo by the
whole name while *pos moves only by what was copied.  For the next
stream off = *pos - vbo is negative, and the name is copied from before
the start of buf.  No crafted image is needed: a read(2) of
file:query_streams into a buffer that faults part way, on a file with
two streams, does it:

  BUG: KASAN: slab-out-of-bounds in _copy_to_iter+0x292/0xf10
  Read of size 74 at addr ffff888022bb5ffd by task h/9449
   _copy_to_iter (lib/iov_iter.c:197)
   ni_query_ads (include/linux/uio.h:228 fs/ntfs3/frecord.c:3438)
   ntfs_file_read_iter (fs/ntfs3/file.c:851)
   vfs_read (fs/read_write.c:554)
   ksys_read (fs/read_write.c:696)

There 2 of the 5 bytes of "aaaa\n" were copied, so the next copy
started 3 bytes before buf.  With hardened_usercopy=1 the same read
hits the BUG() in usercopy_abort() instead.

Stop at a short copy and return what was copied, or -EFAULT if
nothing was, as other read paths do.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to mainline
c3500c5ef648; the patch also applies to next-20261204): the read above
reported 15 of 15 times before, 0 of 15 after.  A read into a buffer
that faults at its first byte now returns -EFAULT instead of 0; a read
into a normal buffer returns the same list.  Reproducer available on
request.

 fs/ntfs3/frecord.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 16ac847de48d..d9dd05aba4bd 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -3438,6 +3438,7 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 			done = copy_to_iter(Add2Ptr(buf, off), min(used, bytes),
 					    iter);
 		} else {
+			used = 0;
 			done = 0;
 		}
 
@@ -3445,6 +3446,12 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t *pos, struct iov_iter *iter)
 		*pos += done;
 		if (done >= bytes)
 			break;
+		if (done < used) {
+			/* Short copy: *pos is now behind vbo + err. */
+			if (!ret)
+				ret = -EFAULT;
+			break;
+		}
 		bytes -= done;
 		vbo += err;
 	}
-- 
2.34.1

