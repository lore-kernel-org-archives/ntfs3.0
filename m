Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756246;
	b=h5ErKCZPRVqRZLpqFMJlKL8LIW/Ec3ezOUuovhEyngtUD8bGnIRkIbxxHGPkVfR7JqaR
	 ogEooirD3hLMF6tYjtGjHIXpUWMsdvQWtZaz3gOo2J3GgwMfnxDrUWpInjcphdp4sS6Q0
	 CsNB7n0DJR5Wo//dDJWQv3tli6o87Jy3vAByaXRxIbVPN2uQTDbY9+jEOMFcS9RqsnGLq
	 W2iyTy9yPhbXwz7OrsS7iRov6Kh3gTAJIJHRA45YcyemCq/ZRrGP+QaWaQlhLldvIULC2
	 //pImKsyEX83abQDSGL7vdDb3jWYq58AWjEoWdv3h3vwtHe3EmP0fh1YC8GDf4amxvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756246;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4C1IUPbyMnNlr0GRgm0Xk8uIFKsMOrFmk1rg5Akjkos=;
	b=KjwZA5mUjISYj8E8iX4jspziDKh0I159ugF3QLLKdXCJoq2aP8ZtHGd9s3mNghK/ojqG
	 Q8pLEBLmAetDvnldmHz0D9se1PJaOzl9FD/4Q4xKb8n7SZIT71WqNTT4MmjRjJ+DuwIG+
	 OZ3TicbvW16blZDidevpBL5vwatyxtOlJ3D4G5Yyf/80LD5k3HWzsA69/wiE7ogDJbMWo
	 K0cLXGpPAmCWO3/91fNMO2/fg3VOz//Qt9QEbhUKHjZ/iqSaJ/BT8nuNrhKCEHZDV6kq5
	 kbG7wC6Rc3r3n8xo/XfPuhEC+N+rYNVYCuDkp02QVOzmeYdYBlMyq2mEwLPAxlGlWgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8oYebAf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D84F606A31D;
	Tue,  8 Dec 2026 18:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8oYebAf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796756246;
	b=laNjBm8deXZowTCFZujZ8+sOWSDY8vkATuyUWEIgDVg9C8SzDqcu/o1BO5laLdH4/Ewm
	 VYM/GJR3Bnq0o7KrQE8BxiHiX8GmCJ3s1cypOw2CEoQXmWDxtp4XR9v4jDDivsPjTSSjZ
	 GbgWa6Fm5GGicqwAUdCz4Cwjd3LGrND89oTjoNKwCNWCi8nYox5mlUj9T4+mEjP2C5yYW
	 9x25G8K6ErVDNoH+ZCFOvWorpN2a4nA43t3f3W44gApRs1vYBOjK8pCbdcN2vz4hDGuYg
	 D/Ydt/1SZNgvj/Thp6UtiTptwu37dgy+MKvV8/nm6tGBmGIPevLz2DF+916QUO59HKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796756246;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4C1IUPbyMnNlr0GRgm0Xk8uIFKsMOrFmk1rg5Akjkos=;
	b=MBAJ/wIFS4r0B+pVb3DjYD4b9BEk39A/fcmNsgAkvJlCps66K+9pMqoIIT/7Ona0IRbh
	 1puhLoiik3E5ff+DMiVQyc0MbDrcVSO6XV7scxZyBs6RMGr+x1aaPrSOQ4U+5C5C8rXL/
	 TgBxY+8/plhXjd9ARr4Y/PIZleqX/EcRhttO0j1viOe4KYPHxOdsY0RiNve1ou7qALtAR
	 J+LNdRgkuFAznbM9fEbHwbMurpZxLfFFZJ4ZtZeTJKKUrNgax0Sp8zCKqzI18AtR+5bnY
	 kgzdA47xeAU1LWpWjS7kTeRXrE1Qd0kBcwkTVSkrAHcEH7k2NRHkuWQ5T2joNoxAhNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E617F1F00936;
	Tue,  8 Dec 2026 18:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756246;
	bh=4C1IUPbyMnNlr0GRgm0Xk8uIFKsMOrFmk1rg5Akjkos=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Y8oYebAfr3E20AwKh5s7b/861QdZeRvm449fpFP1BKKHhKNqwylHw544r4w1nLCKj
	 OA7gZWIIxq4yWhtsqj/bPZSCEeZ1924NMuems6t6sbmqDsD0yqkDCKRck6HNX6DQPh
	 OmK6NWQz5cpHrehgqa0rti50sQ1gUJXqZtC69dCwAN90BdOuZZpaWN65tMJhhhUb/w
	 A4dddzia3Oee+qjvSVwOastKXzGsbF5udTkxMvYsx6MpTtCypk3JrK8cTtQWJMVFlC
	 hhvLfbPzAtIiz9UZSWYewpCcrC/O++yKFM/kAXDQ5xgXytX0adelJA9COwyQ/WtwJh
	 viOITOoAE+5vQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6208A514B1;
	Tue,  8 Dec 2026 18:57:25 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 12:57:25 -0600
Subject: [PATCH] fs/ntfs3: drop reachable __builtin_unreachable() in
 ni_read_frame()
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
Message-Id: <20261208-kbug-l1980-v1-1-b4191c0d8d6f@gmail.com>
X-B4-Tracking: v=1; b=H4sIABVTGGsC/yXMTQ5AMBBA4avIrDXpNH7KVcSCGgyCtIhE3F2x/
 BbvXeDIMjnIgwssHex4mT0wDMD01dyR4MYblFQJKqnFWO+dmDDTUkSRjrFNY6ORwAerpZbPb1a
 Uv91eD2S29wD3/QCVMysXbgAAAA==
X-Change-ID: 20261208-kbug-l1980-44851f75c81e
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756245; l=1472;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=osxKqrbPMjtyK5XsAA87qldhA6S445gPBPaPH33Y9CQ=;
 b=Kyutm9Dy5wxWDAKykEkUv0u6BdR72yqEMYMjJLTohxZ1hs/Qwi4nV69IItYlcLQKNFDZnhc/2
 YmDp0VQZS5hC56Gmh4LDTgZPwxH74aLdrb9hNPUKnAKeHMmEIuWeRDw
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

Inconsistent compression flags on two unnamed $DATA attributes can make
ntfs3 take the compressed read path for an uncompressed attribute.
ni_read_frame() then reaches its final else branch, which is marked
__builtin_unreachable(): undefined behaviour. With GCC 11 on x86_64 the
is_attr_compressed() test is dropped and the attribute is handled as
LZNT-compressed. Remove the annotation so the read fails with -EINVAL.

Found by a static analysis tool.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/ntfs3/frecord.o; no
  new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/ntfs3/frecord.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 5e744b994e74..5b90b96fd80e 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -2455,7 +2455,6 @@ int ni_read_frame(struct ntfs_inode *ni, u64 frame_vbo, struct page **pages,
 		}
 		vbo_disk = frame_vbo;
 	} else {
-		__builtin_unreachable();
 		err = -EINVAL;
 		goto out1;
 	}

---
base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
change-id: 20261208-kbug-l1980-44851f75c81e

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


