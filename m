Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570619;
	b=31r4lmUKYEBVWeB/dR6IZcF/QNVLYu19LoAcwePGWgKS1XA1ElQmdpAiNbGTBaX5x8T7
	 haeAwqh3jgX2FYlBtc3PnXiOiIf9VB9tyGKvI0mnfx0wznA+pcud7/P+VvvfuhXH8Lz3X
	 N+6b1Q3tVMAifkWcavTKUakCwp3nRakpJeTrgiG5mIrqiMIdsoJB6RaVcmlN5gTdSNcf3
	 aXryQzwcsrIUklz/J21P8X9+hP7NVIYPVrMvb6pthv8w82IfANw2qoalMfAN8xZ5vSi5Y
	 jie7L7S+jz6cUWQbFqYp6NwDHQHE0UGLRFnDnBItOZqrvC8RZqPTsTF5pQMCDGrKhcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yhmst8WuFR6wjZO5/utlSu4gIOrC3sIYPtEowPKDvro=;
	b=kxUoKyfJwgvKK5mu5oLWP+IycWxrqX21BgSY7A7Tf1WLGHTk4gfRdNKBmDOVsmCDW0Fu
	 ynXJEEanHNptqVZ8Vr6u5x75HPe1ffoBF/PRY1XKusmzbvMfTdcrj9keduS2jR2R3QtiL
	 AYAUKxYErKGXhmnEeHjGTtkDnJsG/bQE1SVNW9gWS45lu8c1yDQ0sgJsr9ur0+OI7wf8J
	 awSLspodwbHCI1jbtHw8HLWCh5s6dKsr5TnUY6XLkiLQToWE38ADYawU5ZkrkaVCgG39N
	 jI+IuTO8ODZSdg7lzhuKzaeNp+03qToj2iINXaxLAYzG/ONtyOb2KDnfOR4DqYgDK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSJbXWXF;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61580606A31F
	for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 18:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61580606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSJbXWXF
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so44269085e9.3
        for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 10:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570617; x=1799175417; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhmst8WuFR6wjZO5/utlSu4gIOrC3sIYPtEowPKDvro=;
        b=lSJbXWXF5cdy5SW650fYVIvO80MD3pkC9TlJ1WkVICpkzfvcQl4T54mHQerwyTmu+T
         54FBe+AfD6xYhoQURFGi0dFXjBTLeV/lA/ABEGQKH00wfDi49IsJEM8KLjaUbmJufb+t
         xYi3+Hw7bhQhMZrFVnIIOkkgugKgRqD7XxmxUWOk5K/Nz9jKKhV6h/hUZdP6xlBjbxgR
         Lmzi0K3tt1INqlr0nKL3wiuNSzq/yLESJ2j/p0zM8XOAWC6R57YBKsuvDT80GS1+VDOI
         7btesEDXS+Xx9pRqjMrdBGFyYHlKfEyKQ6IZ8J5RY9wPGW8vU0UUotxXrny6NIuExs7G
         S4cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570617; x=1799175417;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhmst8WuFR6wjZO5/utlSu4gIOrC3sIYPtEowPKDvro=;
        b=JxowPVBbajMtoVsxKgsFy9HCE4k5saQZge1uHcPPP5/wjo7SqoYVn5YjYtyjwCfFyj
         auCqfcmoBvA7jJOTxoU9/qywejhyxOaOWauSMpT8jTtNGKfXz5AQzVyzGGE7bxWmhsmC
         7TgzJ2sFAKRe33KsM0VCrsFopNgnGzcoud/Bn/ydqs6iML5nvnIh88FvxwA1UOGfLBWc
         do0johC+NDoltoPE2LBqTG6dVr8X/nnMmzKpG+BlNKpU5KS8NgEE/Py0qxKQMRE4FFi7
         AqoUNosfevzPZqYpQ1+4yl1rWnkiyGO808Ir6SP9je61gir0/JjkXySddYuq9gtcXQeO
         Q8YQ==
X-Forwarded-Encrypted: i=1; AL+hErHCC7xCZ1Q6C0LZvDc0E9jPI+88uShSwY5vTmV4F4dpFyL0if2j1l1MdzxzJ35+6X17SV5DIQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGumqF7bI0deR4RzuisKmLKojq42tOHEIiT2F226ZJTXRWNAgL3
	J49i6g+3ui3adX5N+OlGDTDad3sW4niNMzisC3udBlYQOfuHXsApD70a
X-Gm-Gg: AZFdTZdyi8zgq3eMLeIjAk3xpY144IDdESdIrLizoGNlzIGCwhVNgd4xpFuQptyfYz0
	nsyzUM3UQFOpy2k6goTlRut2lFW7HnfBqVkKlwKWcmIUv1ITqyU2LB3IXvkK2KSzIB2SsfkEEw3
	SjBrYnaBaMGFiIxTpx3t41EwBtTRWu6fdssLmkmXmvCEywHfuVBk0x2kRnCBF+iJuH8mHAPAuGH
	sxyduL5WlrURiu6qM06BtzM5tIBS2qLAQc5BB/Ziw9xVldSiWyGR//TCy0hrbhL0bPhrIG/yCe4
	/TbPr2pA9eRp2pnt37FQcHF8pllJLMX3fpp9NoiOGNn/TJz4iXGphIfiiJLSzGlgGWZuptxBMhi
	3w6mxcdxZ1ywRr78cqm1TZUKUZ5ABYE0VAV9E/pwMezwmyVyMQwrMjKa260cHD1WIx504zPrgMD
	kbD3YHgYgGd6aDCQ/GoPhZrnhUjDvUS0RnmfbLJkAdOvAqnIKzZ9JsQQr+KrzGZpr4JfV4DK7rX
	0scuQ3E9/oPymfW+3mxbldC96fZikAzqBVvenRraOT/JpZtFd9+StxdtnnEXtUksbYlHwQqJl4f
	rw2C7HGCMODThCv2cuOPTUCm9d8D9jjn8HYzRWLKMpxkWFFyq7UfTESFkvYkKNnX48jJud9LODX
	XAhift/p8hXRxlMg2PcQjoOXV6hB10RdADEHOL4XUnJYS/Agzp+fB9Q==
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr394985655e9.20.1798570617464;
        Tue, 29 Dec 2026 10:56:57 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:57 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] fs/ntfs3: look for the paired name in the same directory
Date: Tue, 29 Dec 2026 21:56:43 +0300
Message-ID: <20261229185643.78326-6-eyupcanakman@gmail.com>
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

When ntfs3 removes a long name it also removes the 8.3 name that belongs
to it, and the other way around. ni_fname_type() finds that second name by
its type only. If the file has a hard link of type FILE_NAME_UNICODE in
another directory, it can pick a name from the wrong directory.

I tested this with "A/A long name.data", its 8.3 name ALONGN~1.DAT, and a
hard link "B/B link name.data":

- "rm 'B/B link name.data'" fails with ENOENT and removes nothing.
- "rm A/ALONGN~1.DAT" removes the entry of another file if there is one
  called "A/B link name.data", and keeps "A long name.data". This needs
  the name from B to come first in the file record.

Only take a name from the directory that the first name is in.

ntfs3 and ntfs-3g give hard links the type FILE_NAME_POSIX, so I had to
edit the image for this test. I do not know what creates such links.

AI assistance: Claude Code (Claude Opus 5.6) found the bug and wrote the
patch, the tests and this text. I reviewed it.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 fs/ntfs3/frecord.c | 6 ++++--
 fs/ntfs3/ntfs_fs.h | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index dfcf60ece..3715e9045 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1693,6 +1693,7 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
  * Return: File name attribute with given type.
  */
 struct ATTR_FILE_NAME *ni_fname_type(struct ntfs_inode *ni, u8 name_type,
+				     const struct MFT_REF *home_dir,
 				     struct mft_inode **mi,
 				     struct ATTR_LIST_ENTRY **le)
 {
@@ -1712,7 +1713,8 @@ struct ATTR_FILE_NAME *ni_fname_type(struct ntfs_inode *ni, u8 name_type,
 			return NULL;
 
 		fname = resident_data_ex(attr, SIZEOF_ATTRIBUTE_FILENAME);
-		if (fname && name_type == fname->type)
+		if (fname && name_type == fname->type &&
+		    !memcmp(home_dir, &fname->home, sizeof(*home_dir)))
 			return fname;
 	}
 }
@@ -2718,7 +2720,7 @@ int ni_remove_name(struct ntfs_inode *dir_ni, struct ntfs_inode *ni,
 	*undo_step = 2;
 
 	/* Get paired name. */
-	fname = ni_fname_type(ni, name_type, &mi, &le);
+	fname = ni_fname_type(ni, name_type, &de_name->home, &mi, &le);
 	if (fname) {
 		u16 de2_key_size = fname_full_size(fname);
 
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 41545a21a..c1c14eeed 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -625,6 +625,7 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
 				     struct mft_inode **mi,
 				     struct ATTR_LIST_ENTRY **entry);
 struct ATTR_FILE_NAME *ni_fname_type(struct ntfs_inode *ni, u8 name_type,
+				     const struct MFT_REF *home_dir,
 				     struct mft_inode **mi,
 				     struct ATTR_LIST_ENTRY **entry);
 int ni_new_attr_flags(struct ntfs_inode *ni, enum FILE_ATTRIBUTE new_fa);
-- 
2.47.3

