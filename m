Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570611;
	b=MXW5cG+9zXVWHXy6BOIEGseGWS81+nq8ezOKFfJHxuoQo2KtkTwkX1EYJxLtRFyC8lCD
	 iH6J8sw5TtZ7TGf8sJCEfHwrJmE3x0TdGMu+WLYyW6xktmVq2lMDlhYTioev1/HYOAFSj
	 NZJsstAOwFZGJJWAKGutoVd8OQZa/0VX/M/KP76bgmyrBoswM3L6zldxQ+N76yLVSjtqB
	 MyBORbJh0Ns6x6c/PO8aH5a08uTN3cbCnphgPpObQuQOPyfjIgTQldqG7+hD7x+3jU01k
	 lQXZYj/scp2wjuUhz47+qPBN4Pq+90qIQn6w6DDbCxvpsDLFdm6RauBlP5tG1dfdEXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9Mv1OB1FzdDdW99d2ZqO492SQ2BZYJbZ6FS3ziaXE2s=;
	b=gQ3QL4kTSPOcX2cOWBzZ3FlkAqJTfhTr1nrjvW1Et7rrZJ4g0pmqBz1cePCiTLEhxbBt
	 U5ES93+PzcJGIYK7YRT8rHaytoRfa9oTkL37IR/GOTGqUIt5bO1zb4G6ApcwD8GCi2m4h
	 OqV4p9Fjj7Y2ac8h08BMQURnmbbj/DmCoTLHZWmI18YxBp9lOh3oFSkJHMSf+X+XjfvXK
	 o6UI9Ii/gh9MTAM1inAEHD4j9O0nHHPbcgjxsg7SkIEE1FGfQAoNBIVlL460VIwA9EiFC
	 5YODttYBzF9w6k76/YpOyar1A5PAmA0xsOj/pksMvuh9bFhFNP3y7j3Ke2sxpdnYLaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Buu0vuEf;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881FB606A684
	for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 18:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 881FB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Buu0vuEf
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so51134035e9.1
        for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 10:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570610; x=1799175410; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Mv1OB1FzdDdW99d2ZqO492SQ2BZYJbZ6FS3ziaXE2s=;
        b=Buu0vuEfeZ6ZerkFzkE65T1UVWHfUGSaihxunNqcJpc9QeHXsMbDDH0moBKgI/I2sD
         8flR9qc1Oft1DVv10YWn4BwYRdI26Pcjy76GmsPWrDE1b3LZwjJ+n15ACtE6B8RjrN6u
         oSn66PUiSfWLjhLeMFGT4hj4ZPptsBs2v8iSE5+mcaQgcZwkntwyEDKMU9QrI1TMgN17
         3XCsTgUa4vDnXt46pcnHnfsXxu8nuryPYQ5GFnfcKkdrah8If0x/RE5KrsTpedxFL7+L
         Zyejg2YQBaTnGf7sJ+akKebtqt/hBbLBYJ33Y91/tsx072B/i4UWeoLlbUQ5kzyADkWE
         eNNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570610; x=1799175410;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mv1OB1FzdDdW99d2ZqO492SQ2BZYJbZ6FS3ziaXE2s=;
        b=QC4FfQJOaLUq4DXNH/YMXvd5jo42649u6gYFI7BJwZiwZGzqdsN3/7M9AAFzr1wn2j
         X3U1fGlMGcwsYK0JH30PjX9GcQrfiiDH2EXP4GOa7skKiyOlHbjJvpIoTiuIArGQbBC2
         KL2Pm9SRrcIsgR1TKqNuy0EA4b3ZlfE7+3lmKlm4IQ/HZ6N7gHR6ylvqt1iLFuO32zLl
         ClIwcahYkKnoSaQbaC9brflHQw3SemYOUGGlzQhUGTyjnpaDAEmO2aLnl52yKTvZladY
         SHCchrDc3JflhRJvIx3vcNjKHNtVwaOmhH73tXNj2j7ilarHOuc/3+NAEcwXspVXt+rb
         tLEw==
X-Forwarded-Encrypted: i=1; AL+hErF09896f2nWghXxduMk9C9ekXxv6j9ZvlzVqiOTaVnf4R3eS9guU/FNn546rd+neJoymBTi9g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEI/OHGqBznpI3vCp0clnF3mTSNz7hik5yNr/crV1yb3yh8h+fV
	GNwrw7rwKSpTdWZuw2bcYGTpjyZx5nPQhKnZv7079Asx6LrHGGnTLXd7
X-Gm-Gg: AZFdTZczdwZon/HayKSDLq0YZ0Ch6NZH/NihDExaKkUPQcaaLoMrZ55zbLmEsEFfJAf
	0WAyHhKVyS06kfuffvVp16Ut/ndeIoNp0PKldhxsDrSA2Ha9M+c+XwWxXekr50mnbCRhHIetIIn
	8lu8yiBlaVDYPWAO6g6ifg+t4DVTR9x629UYxKToxdqy9mTEWC1wTIWBBxmOPF9+fK4gyYdjryP
	HjX/8aJSFRyeC+atvaRY7KOZPMKXkgG5xGjlvaAeaYap4DPAuIPKqPSiEfuJkuUVsflS/vU1L9A
	tjJAlwSWBp8t1e084+i1B18crNgPGo9HWMUaxy1pJsuRMAHBTaxaaKUBhgq9xxpj5V9JRLxbYVE
	7SB3T79hQ1A/6qFyDTQkazYoOdFcIXsST1AqlFVZZWaPvuVhw5cLXwUhsKFptte8wMRNOF2WWrg
	HpyrFPbNb+TsiL/WiNfrsOhlDRtaeGkED4D+9OgGwy9s9Mt5ceQLpE2KpJGm+vAW+XoRRooQs4Z
	orz+Tl9rIjPPQ2/QgVZa4W8c/nCloW6IqxSpF8iXK0ZViAW4QKAeAhAq/nMW5kG40vrgIDgr8Lb
	ERrSqWUyVidfAFUofr47H5/CRb0hsiowivE6WJNNn3w5Yj25HfuMYCDoCc6CTtum3wOYDCJYLlm
	4LxcovsBuF9HESXqCIbSp5RaeWtuPC4l1
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdcf85bd9cmr409953355e9.2.1798570609924;
        Tue, 29 Dec 2026 10:56:49 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:49 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] fs/ntfs3: prefer the exact name on a nocase mount
Date: Tue, 29 Dec 2026 21:56:39 +0300
Message-ID: <20261229185643.78326-2-eyupcanakman@gmail.com>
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

A directory can hold names that differ only by case, for example Foo.TXT
and foo.txt created on a mount without nocase. On a nocase mount every
index search ignores case, so a lookup or a delete can stop at the wrong
one of the two.

If they are two files, "mv new.txt foo.txt" removes foo.txt and then
fails because the index already has "the same" name. If they are hard
links, "rm foo.txt" removes the $FILE_NAME attribute of foo.txt but the
index entry of Foo.TXT. The entry that is left points to a name the inode
no longer has.

Compare full on-disk keys with case again, as before nocase was added.
For a lookup by name, search for the exact name first and ignore case
only if there is none.

AI assistance: Claude Code (Claude Opus 5.6) found the bug and wrote the
patch, the tests and this text. I reviewed it.

Fixes: a3a956c78efa ("fs/ntfs3: Add option "nocase"")
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 fs/ntfs3/dir.c     | 6 +++++-
 fs/ntfs3/index.c   | 6 +++---
 fs/ntfs3/ntfs_fs.h | 5 +++++
 3 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs3/dir.c b/fs/ntfs3/dir.c
index 501fbdae7..bf00f91e8 100644
--- a/fs/ntfs3/dir.c
+++ b/fs/ntfs3/dir.c
@@ -305,7 +305,11 @@ struct inode *dir_search_flags(struct inode *dir, const struct cpu_str *uni,
 		fnd = fnd_a;
 	}
 
-	err = indx_find(&ni->dir, ni, NULL, uni, 0, sbi, &diff, &e, fnd);
+	err = indx_find(&ni->dir, ni, NULL, uni, INDEX_NAME_EXACT, sbi, &diff,
+			&e, fnd);
+	if (!err && diff && sbi->options->nocase)
+		err = indx_find(&ni->dir, ni, NULL, uni, INDEX_NAME_NOCASE, sbi,
+				&diff, &e, fnd);
 
 	if (err)
 		goto out;
diff --git a/fs/ntfs3/index.c b/fs/ntfs3/index.c
index 520e5a9ca..e09759ee3 100644
--- a/fs/ntfs3/index.c
+++ b/fs/ntfs3/index.c
@@ -27,7 +27,7 @@ static const struct INDEX_NAMES {
 /*
  * cmp_fnames - Compare two names in index.
  *
- * if l1 != 0
+ * if l1 > INDEX_NAME_NOCASE
  *   Both names are little endian on-disk ATTR_FILE_NAME structs.
  * else
  *   key1 - cpu_str, key2 - ATTR_FILE_NAME
@@ -48,8 +48,8 @@ static int cmp_fnames(const void *key1, size_t l1, const void *key2, size_t l2,
 	if (l2 < fsize2)
 		return -1;
 
-	both_case = f2->type != FILE_NAME_DOS && !sbi->options->nocase;
-	if (!l1) {
+	both_case = f2->type != FILE_NAME_DOS && l1 != INDEX_NAME_NOCASE;
+	if (l1 <= INDEX_NAME_NOCASE) {
 		const struct le_str *s2 = (struct le_str *)&f2->name_len;
 
 		/*
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 4bedb6684..41545a21a 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -792,6 +792,11 @@ static inline int indx_read(struct ntfs_index *idx, struct ntfs_inode *ni,
 {
 	return indx_read_ra(idx, ni, vbn, node, NULL);
 }
+
+/* KeyLen for a lookup by name, see cmp_fnames(). */
+#define INDEX_NAME_EXACT	0
+#define INDEX_NAME_NOCASE	1
+
 int indx_find(struct ntfs_index *indx, struct ntfs_inode *dir,
 	      const struct INDEX_ROOT *root, const void *Key, size_t KeyLen,
 	      const void *param, int *diff, struct NTFS_DE **entry,
-- 
2.47.3

