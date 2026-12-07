Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614007;
	b=ByVMjkiD8ZaA0nW0pMC+YMsYgLhvXt4R8tEXFyeGDzROyl6Gnzxf//GUoUgN7vJywzrH
	 WvUy4f02X4WjMW4K2Bc3ICMwCZ2MBE6Kh97cbEIXqdkqAnxzuwBypirram8XwBuZf4OuY
	 JQFTqyCLLpqQOvqSKxX2KG41Gg2VQ0JY3kOtTAl4PK6Aq6V8kIbH3N3lIwjxBH7XD1FCW
	 BgN9u3YatBAiYsfxts0cRZuEbvJA8sHA7sycDCm8McInos6NkiN7gM6svaDk9ZVIS2+wN
	 5VRoKEbWke+13v507Oz6DjkF0eZFGDI8ditxtrg2tOBJE7Wf3AaUFmDWiEA4qgL8D/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6cU6IhOVZjiuRM8IwcxDPbo3SvgTvGobAlsaq4w8YN8=;
	b=htJUesRrlMTba7/kv5GFNbmpSDtidGg/qUY4Bp4UiRUoY1U7+TIBVWoLyVX8ScXcGc01
	 IfEkqMIHJ1gRLSqT1rXVdhGqfrbM1RyNsgnNEMF2cD5b20DTEwrctdikVd6rULm6Jn0Mw
	 5n4A2mOc4lFHYEqLQyFWKprPGQVcJUC1xjHPIkUn515qN7g9YL1+MbkfXxumtrl8RMdcX
	 tiaFPwEZiQLf3dYnOjZ3hErEAIr2+WlXKLInLuJXacI9gsHW+uKKvKOaRTOoGgBciuOON
	 hZ0t5oU7PEP05FkalmBxN7jUQbTSaIIEzs4+DwPvGV5oMWE74M7W2nnJVlRrea13hqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=IvnHIWOK;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB4B606A31D
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 03:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=IvnHIWOK
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492690dd5daso2060308f8f.1
        for <ntfs3@lists.linux.dev>; Sun, 06 Dec 2026 19:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796614006; x=1797218806; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6cU6IhOVZjiuRM8IwcxDPbo3SvgTvGobAlsaq4w8YN8=;
        b=IvnHIWOKgd9YhlWcFjhhqaMNLi6bZtbuPHBTVyRMOect6NBYR0dpmopxaaiBrCB0Z8
         e+ivV2u3srpq5QlE/KWhd94yXqvY85KiIQooklbhuS5lDeNXGQm6A0XLmyEV/KyR681A
         bnq8W1t3Ddo3dYFwoEraUtaGKMkgW7YZbU1/q//rictnp/CGImP+79RngkA//V53fWsJ
         HwicDUdomroSmo1yitqbQYFLJeGwaJ+Vs4LgDX5RiHmQXCdNM4aLo7C5fFYSq4166Xd8
         6O/7FLSc8l/fbUeJHws1dveNDBFUVzXy+fVUNGV4twAeUMYSFSYBrsupjreAsfvhetux
         CgwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614006; x=1797218806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6cU6IhOVZjiuRM8IwcxDPbo3SvgTvGobAlsaq4w8YN8=;
        b=jHZ+rmdfD0ofEeqiderhPl0451NfN8mUhs9K2roPaBvJNM2BoGGZ6uubiT4o6eHn+w
         +/3lTQlRyR8NxiGkGopzwVZIDrNrNtF7gr5JcSdSka/T7VM4Ile2aTYqUsKBgVy3mfKa
         S2T+zIix+CrF+qLjxBOUPQCalD9H8lKMHsn4RZT6UStpEj+ZeiLP1/p8ghA03KCa96QC
         Fh7nPJt7qjiPBVjvNxDpYVH8Teosf6Yb4VWxRsWj4mvHan5xfXfs8LnDpSQAFIvkz73h
         4bBaC2+4TNMtMhvoxeTWBnXpnp1dtms/qY8e0ptAaV0gAVvQoVhKZ62uVXom5ktpBi/n
         +bPQ==
X-Gm-Message-State: AB4q+uE/DIrzkRgmhMloUc5pBYcmQlkHOJSRUTb+szZnJH2mG423MyTJ
	O0HMJSy+6puZRPknW27lBTzkBwosDZMNruGEKCUGduVVZOuBxDPriAm+yzORcgDLqF8=
X-Gm-Gg: AZFdTZfpO8Fn2JQs78pVMmkdkGTaX56pnDC64j19xgDizsQNr4mLINlxiVIhZD5rTix
	WLBsFgOj4Wp0OjxPB8c7ifydkjyXFfWd/QbJbw21oNf0cty1uVyHTpQvo3IPOuXiGHG2Fiv0jtk
	g0M7QLKQ+Gmh6LUr03JB3LDA+F32YIerYLB1tl2Z3JLYwkiqeMDodcObvuvis4IA1BeJYN7u48m
	XVVnWdADAqmWyI3y68GRMgwLzE38O1kNWyv/EA8uw+dULDBcZJuxKHao+zXPvUMRv4ZG+CbuP2A
	Y/B1HOoWqWUVIRjd6ylA6knxOk9RP+zqhwf2gFphe7Rpu/+NgOX3iwxFTD7WKFrAqFxGvF7pS/+
	pRezQ0YYp87XVpHa2dbbSimO4OBIX6cy+iJMtpoEYibKw4r6vOsEgE67sPm9UbJXvnBKs3jZSM1
	ynOviRkWh4KlqH38sYxthsb5g/+F8KeSQGkWRzy69VtXRBhGAu3ia6MsovwQihqYakjDieArCDs
	JRgwBSHqJ0QVf0yOD+UHcU9tKFluRz6jRdpWNVRJPtvWfKzTW8FniTYNwXMMfkTmMH1BLAkpxAY
	pKLTG64tMUQdpW5sa8WubjgC
X-Received: by 2002:a5d:5f46:0:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4d1ec0764bbmr18286672f8f.42.1796614005793;
        Sun, 06 Dec 2026 19:26:45 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm22184819f8f.10.2026.12.06.19.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:44 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] fs/ntfs3: check the next index entry header before reading it
Date: Mon,  7 Dec 2026 04:26:23 +0100
Message-ID: <20261207032624.2697939-2-amisiurov@cloudlinux.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
References: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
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

index_hdr_check() walks the index entries and reads e->size and
e->key_size of each one. It checks that the current entry ends inside
hdr->used, but after moving to the next entry it reads that header
without checking that it fits. If a non-last entry ends exactly at
hdr->used and hdr->used equals the buffer length passed in, the next
iteration reads past the allocation.

A 4 KiB leaf index buffer with used = total = 0xfe8, de_off = 0x40 and
one non-last entry of size 0xfa8 hits it on readdir:

  BUG: KFENCE: out-of-bounds read in index_hdr_check+0x9c/0xf0 [ntfs3]
  Out-of-bounds read at 0x00000000a411196b (4104B right of kfence-#114):
   index_hdr_check+0x9c/0xf0 [ntfs3]
   indx_read_ra+0x35c/0x400 [ntfs3]
   ntfs_readdir+0x1fb/0x570 [ntfs3]
   iterate_dir+0xb9/0x2c0
   __x64_sys_getdents64+0x76/0x110
   do_syscall_64+0x105/0x580
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
  kfence-#114: 0x00000000d0a8493c-0x00000000e98b60a2, size=4096, cache=kmalloc-rnd-14-4k
  allocated by task 20030 on cpu 1 at 76.568440s (0.000516s ago):
   indx_read_ra+0x1b3/0x400 [ntfs3]
   ntfs_readdir+0x1fb/0x570 [ntfs3]
  CPU: 1 UID: 1000 PID: 20030 Comm: ls Not tainted 7.0.0-48-generic #48-Ubuntu

Check that the next entry header fits inside hdr->used before reading
it.

Fixes: 98d6e5d9dc1d ("fs/ntfs3: validate index entry key bounds")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
---
Found during a review of the CVE-2026-97438 backport.

Reproduced on Ubuntu 7.0.0-48-generic with KFENCE (sample_interval=1):
a crafted image with the index layout above, then readdir on the
directory -> the report above. The same image on ntfs3.ko rebuilt with
this patch: a kprobe on the next-header load shows 120 of 120 reads at
off=4072 (end=4072) before the patch and none after. A clean image with
multi-block indexes still lists all 2000 entries.

 fs/ntfs3/index.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs3/index.c b/fs/ntfs3/index.c
index c06b367..0b0c1b1 100644
--- a/fs/ntfs3/index.c
+++ b/fs/ntfs3/index.c
@@ -656,6 +656,9 @@ static bool index_hdr_check(const struct INDEX_HDR *hdr, u32 bytes)
 			return false;
 
 		off += e_size;
+		if (size_add(off, min_size) > end)
+			return false;
+
 		e = (const struct NTFS_DE *)((const u8 *)hdr + off);
 	}
 
-- 
2.43.7

