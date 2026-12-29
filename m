Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570617;
	b=G7vx5wScvKDQME46UBjqBkoHd3/3ocA2OZ3sfhyC5ffgHQqFyVcJ3vE31eWn5Ervc0Sd
	 O0B2l0C4RDyzH2a7kNGozUZeKK8ShmRLP17IxXIFYh4023nD2jkVircGDjXdnPh483wZM
	 BhjT9GsVLJPJ+wkKT0q6Kkp1rjYQHo7Iofq+Qng208KRxP4K15LrLmSbrqP1VFt5yt/Dl
	 obsyEcrh/mzkZRKyeR/iitZZc7ByYYxmHWz0UrpuFsiHXtNiFpa9c03YETDekIXAdpJ5c
	 gugQAAuTKnRVwt4mLv1Frg8Vy4LskHIi4KcPux92ZyNgXb4nbiTKeKHML7XlGlqdwKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a3PRpheTQz8KMn7X7kDgrrkZYWdoFmujASt0oZBemHA=;
	b=TttrIiZLUprHjIUOq1cvLgoBaI53SBc7GOKo4awBBbKWkkt4CKbV+Iihd9tXtAXy6Ejl
	 Fv+9i5ymYPvQSMxfFaM/+IkkB820tC15wBRJgqB3EbPaXg+j/+YaP+UN6Nx5iL9oE2NpZ
	 +KfL2MDVo4sKocjY0DSkRaNQRvM+NCJiDzqLxNa+iZdH0JNfDSxntFoqGmR5pTRyNbIMz
	 z+WznhXBd0JsJosZUr5y6ZodvuIfvoeCQ2xQshHG97gSybJz6xJKFAZi/OyuCVGxoyZDN
	 CdFGzjlnV4IWs2qi4k8xwgBAiYgc34ewvPyR4c/LZi+JUhd9WziYJ0fsi14w9N1kEWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikuSrwJm;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0CD606A685
	for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 18:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F0CD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikuSrwJm
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso15535565e9.0
        for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 10:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570616; x=1799175416; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a3PRpheTQz8KMn7X7kDgrrkZYWdoFmujASt0oZBemHA=;
        b=ikuSrwJmrvz8p7xajmwOXxlO85jxKATvK3JJZ6UtqLae/Mejg+UkdSINUtsrIh57UC
         njDIZ2AMcpm/DjaU/6ruLbQow0q8fdZ4T64w0prr9RuYaPT+gmInNGqzrJBZnS8M2Daq
         AxuDEdmzgc4YQl9IebvfYUywrJJlotxbX5QeZ4zc0VJl4GJffcHIt0gcBQ33vOanJ2l3
         0iydMQeV8dmGvRq2Q1TmDfIq4SAjoQ4OApRR51umON2vM6SlfMIN2zqa0tV0KfxSGxp6
         FvoCOaOEolKNCK1OSFqoIsqqZrnSllpZ5qV+DEuYGiIzlz3pZKsMCNUcA1sj75PdACjN
         1M4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570616; x=1799175416;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a3PRpheTQz8KMn7X7kDgrrkZYWdoFmujASt0oZBemHA=;
        b=pc1bf3Vhxuj13PlfqmQm3EBzjN90iuu2rLTPk4OANhuOFfmoF4eEnxRefhznqfZntl
         laSpEpy1DGHMAP7EHzOMRdvdZUss1KgMVMJEpXAOYUzy6hVkm6ZoPelMbH8+1RVoAj5t
         Uql8wpjYajCX2X0Ac71YzyegDDuwVi+tCbrZ4Vm40tMRl3Ijys6Ap1tx86kqpURrhjbQ
         a+J4vX6ePEn7h1zvqLLjBoGcn0Mppf8kSNme4UHNSPs0jKiIpuMPkpFdPfzUQDRU7IFp
         tH1Oi/N79f3/pQ1Z5ubNgJXSA7Tmg7vg8G/bLLu0V43II+FX5nIQw2SrDUO7NlHZs0Og
         bJSA==
X-Forwarded-Encrypted: i=1; AL+hErFCWIUrfYs5EweTu7wtAAxdzqbWDoPrkTyxx4qHFCQrRex9Oekn2+SoexDsHvUyWI1ZCqtzlQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHGqBHlCqa8pqNQ/X5nnn8hNs2PHs2vlCx295dT6/LGLKK8AnM
	y9l5x7fBFvlSOtMpUGHgFOgDGV2UIdbZqaK0sxW+o/Y6y+0klU/j/QEVaQ8EN0MT79wX8g==
X-Gm-Gg: AZFdTZfx5gGx5wyX4GPVy70akGWsuCXqMWrrK/slxgn8Vv0+rr88l9tEzhq2+y7GOcN
	hYS2SdxjXeB0o7ugIt4+XKqLdKdCtqAlc9pT4/iuRjgJZ5yPU6crLDmnjqg1tQY7aE/F90Dzlue
	lUhMkg7jtxmfB+JtuyTal7yrVvNO2E84K7lRd0IPDRuzQ6F9wnrhYOzUoMa5F56mlSG+xlcRy+G
	h0EZ/u4Lw/gJi+DV1zXYblGYMJjFRet0XrfZj3ZibegaovkEUDndts5B93wsTaXtSE4ZQ4raTpe
	qP58DyuIKIyYHxBqF4jODX8eQ8c3DMub78JwCk0BWDNVLZNhRmIXofug691ESg80019l8JH0Mkx
	r1yXlmagCh76I0R+WVh9GuJ7w7d0AX4k9zzorLY9rNSAw531tdjLuBo65/Tv10ERA9f/8uFfu5m
	P8O7s51dHjrZyObgiRE27MAWJ6yoZxMahVx9HkooXc0j/Npk1V9Kd8O7AssIQOxouMroAKEIS71
	1Hbh7oZ1IcZ1rtlUaA83RB5TzFFBIeY3PKWp+F/u+3FyVKWV4/j+lO2DWZIpDmPQ8ifUEJLm+4d
	XAhRssSH9FYSwsu8fM/v/heI8ootrUKgrDKdzDGvrYbtHNO5STPAktcK+MgwGni28R9arRm1vkM
	k7qq7LqIuLttY22z0X2zBfB++hiTVJsIr
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr390300425e9.14.1798570615716;
        Tue, 29 Dec 2026 10:56:55 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:55 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/5] fs/ntfs3: find uncached files by their 8.3 name
Date: Tue, 29 Dec 2026 21:56:42 +0300
Message-ID: <20261229185643.78326-5-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229185643.78326-1-eyupcanakman@gmail.com>
References: <20261229185643.78326-1-eyupcanakman@gmail.com>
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

Opening a file by its 8.3 name, such as ALONGN~1.DAT, fails with ENOENT
unless the inode is already cached, with or without nocase. It also marks
the volume dirty, so the next read-write mount without the force option is
refused.

The directory index has an entry for the 8.3 name, so the lookup finds the
file. ntfs_read_mft() then skips FILE_NAME_DOS attributes before it
compares the names, finds no match and returns ENOENT. Compare them too,
but still leave them out of the link count.

cmp_fnames() ignores case for 8.3 names on every mount. Do the same here
and in ni_fname_name(). Without that, "rm alongn~1.dat" fails with ENOENT
on a mount without nocase, even if the inode is cached.

AI assistance: Claude Code (Claude Opus 5.6) found the bug and wrote the
patch, the tests and this text. I reviewed it.

Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 fs/ntfs3/frecord.c |  4 +++-
 fs/ntfs3/inode.c   | 10 ++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 89be42459..dfcf60ece 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1679,7 +1679,9 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
 	if (uni->len != fname->name_len)
 		goto next;
 
-	if (ntfs_cmp_names(uni->name, uni->len, fname->name, uni->len, upcase,
+	/* 8.3 names ignore case, see cmp_fnames(). */
+	if (ntfs_cmp_names(uni->name, uni->len, fname->name, uni->len,
+			   fname->type == FILE_NAME_DOS ? sbi->upcase : upcase,
 			   false))
 		goto next;
 	return fname;
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 1f1fa108a..4257d9923 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -220,13 +220,15 @@ static int ntfs_read_mft(struct inode *inode, const struct cpu_str *name,
 		if (rsize < fname_full_size(fname))
 			goto out;
 
-		if (fname->type == FILE_NAME_DOS)
-			goto next_attr;
+		if (fname->type != FILE_NAME_DOS)
+			links += 1;
 
-		links += 1;
+		/* 8.3 names ignore case, see cmp_fnames(). */
 		if (name && name->len == fname->name_len &&
 		    !ntfs_cmp_names_cpu(name, (struct le_str *)&fname->name_len,
-					upcase, false))
+					fname->type == FILE_NAME_DOS ?
+						sbi->upcase : upcase,
+					false))
 			is_match = true;
 
 		goto next_attr;
-- 
2.47.3

