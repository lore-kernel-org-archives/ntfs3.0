Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570615;
	b=kJPKVwnGR+Hh/KNWFbRFPHzC1l/YYLpkRa0S5L8uFfUHLXL6J4lqpdusA7ewvUb4IIc4
	 85mmLeOcO3ltjMvb10QY7f6I3Y8wR3bf1rrxBQrQ6KBGoaBwmYIFWLlqdxVD1E3dX2emA
	 UFMY2qbhuREGhzSuc+WZJhzYL4xD6MO4g0ipk/qhUEclxWElV4niaEXPG2HIW2ncO9BvL
	 i+zzyqmoinFQKfvfA2ZF5lQyDpG03SPO3Pq5Ri3tfrVl+dQdEtCmGq+KsD7Scn0AlOi9p
	 3KZ+qE6ygT8gjdmvw9kSsm6FySX/3d78nKWOfMSpR3RmCq1sAb7SsGHCRBLoVxJbCsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sQ0Rotx3Mrvx/6lCjvy2l2yr+X/bNkNholKURI39J5Q=;
	b=ZkBYOrjVs3WTPg2Cien/D52CnYe0FBMHXDQbbHDuTYZDapdE1qKuwVOLeXV56qwYeBcB
	 e8fSDsYiuc7dTE5CRe4jT4JLg8v4y4l+sNQRon7l5PZIC9lzBlDVM74SHzlIJ3WFQezzn
	 scuMnjyZvaIiwwVUJYUQn6b1EzB7+2R3j+Ok3KrPqnhdUyZBiwTZkUagFB/5RdGuxhyVz
	 XISBKYL8p9pldiBP3rQNQ1JXJjgDtJ4bA1x7jtZZlAiZnjX3ZSKIQi6OZPDgQv8u+bKAy
	 hcW/1lrD4oXC+rflrMdoM2rh14GFZFg4tLxTfQ6usORgzs10ego2JIFO6s2iGzcLU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6Mehmm6;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72400606A68A
	for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 18:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72400606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6Mehmm6
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so59334685e9.2
        for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 10:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570614; x=1799175414; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sQ0Rotx3Mrvx/6lCjvy2l2yr+X/bNkNholKURI39J5Q=;
        b=z6Mehmm6fyxWY2K16J2YJj6YOCNgRytJQ1QD0QzVcwuDdrmvidj7O0l6/jTaW8SMNE
         uAy99Dt7baTAQidkL1CNvxiRAUGbzsgAxl5u4KrFHEZEYvTcgn31nG3YBT4MBO+eWwA5
         iszRh8y+jN2KLdA4Od1gGwvmiIdLS3g1jgemI75Vs5JMFM5z+e7X6y76L6uGN0GNhPgG
         y3qxnTM+PkoSK5VGxaidFiXAgbbn28qT9Dmu/ALpITYopqXLcRUWElBCPPRH44fvEFT+
         iq0/PBowXEwZvuHWAr9OyXanxzhM+SyVbjL9w8NXOpaT9zYjclnJAOnrwIFEss4Zzb/p
         xLWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570614; x=1799175414;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQ0Rotx3Mrvx/6lCjvy2l2yr+X/bNkNholKURI39J5Q=;
        b=ly/AoQ0Vb5DmQRio2O6yqp58ZKFzKEQ3cw0gHmEmXrc23BSgGApl31jE+xEwQJIt8q
         gzQuDedsvENSK2utDafnMNjCff8m8U8p0YHyrCsbhSIC8KzJjFImGPFenF0qADv/rkUB
         UewUtyv1D0NDtMzb3a5044x2GPQ7J6Wo/U0r2Vka100df6KnasuA4ygAez108Tm7MXTv
         Et6GnH/JpVbvsNx7x/nuQMGPCJoFrKpqZWdTuxBwm1OP6pfxCpk5lbPjR8ntx+A1bpYI
         vXiUDe2/2xB4kZveJeKMnTU2tut1LnVhuymPvX22zSytUpBCLWzVhb1YQXTZLRKgB/8W
         DO3A==
X-Forwarded-Encrypted: i=1; AL+hErEcesj/pLBkxzy41fY0wWnY/pSH2wdlUnVMV7Wzz6O2tDABpSvlLsDE+bhXFD9LGYa8YxF0Pw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGqSCE33jfk+oSjalme706Ngwb5cUi8z/RKONEiQLlqv05KX37w
	ULsuTC1CYAdshZPTPhoLHAEwHepR1AcoWxwl36RXZCczxMyA6//HET1o
X-Gm-Gg: AZFdTZci5CjpAzaXaRkGSqk3pl9xBgmcciGyCRI9Vv76X//+z3ZWyGRq0QUeLHqWRUN
	NBjZRhD9YPZL20f5POK4rJyHRGD4Bx3ckgjyvEqlJsAXSHCywXgrvEsKuBUCK1vZdptnnbAu/J2
	Cw8Yq12IFV6HaPWDa2Xodbe3mXbAqsgoI2es7qkpV4m3/ul7XKnOkYKINS04IjHGnmMh82aUJhc
	o2onKH2hfLqlxXqkwCwFyf02GRipQeXT/Euq5v3oh3GNb7Ukrjh1p8BxHbt2SUXobNPfIhsRiw9
	8+l5+CeaMi/5vamxgNuXcCPQuwvf/7s5iuk5PliGW31TbUTRm46SApkTGf2LTe3usKzrHC14yuK
	v+wgBGhFsC7/4n9l/oHw78Sj0msggNURUYzzgq1JK7gFWdyI/Z7JXYF7E6cWOcL0Fh6J0ZuZlC/
	EI1ha+nlUlsuOvnqCsG4mH30eaCX2ORZNHBUebZnjkQDiwcePn0+Rh6zTGrvMfdDokJZvT/0Bj8
	AX3P8zqGRWnN4ct+knz2nguXQt9rkptEqIjgyUBLSkaHhJB06vJjD43wfH5m61URXCNxNRZSAan
	WE4skZIt7FeBGYngn7Gk+DVfb/uivI8IQ8wrrPFnILAJ6j0L/0lRmFv+laPV45UNxYR3wlwzhmM
	zQHIwdlJenVpK/ovmLHx2d2JGi3uGh7PN
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr359186735e9.25.1798570613747;
        Tue, 29 Dec 2026 10:56:53 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:53 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/5] fs/ntfs3: honour nocase when removing a name
Date: Tue, 29 Dec 2026 21:56:41 +0300
Message-ID: <20261229185643.78326-4-eyupcanakman@gmail.com>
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

On a nocase mount, rm, rmdir and mv fail with ENOENT when the file was
looked up with a name that differs in case from the one on disk.

ni_remove_name() gets the $FILE_NAME attribute to remove from
ni_fname_name(), which only accepts an exact match. If there is none and
nocase is set, search again with the upcase table. The exact name still
comes first, because an inode can have two hard links in a directory that
differ only by case.

AI assistance: Claude Code (Claude Opus 5.6) found the bug and wrote the
patch, the tests and this text. I reviewed it.

Fixes: a3a956c78efa ("fs/ntfs3: Add option "nocase"")
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 fs/ntfs3/frecord.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index e0a1aa6b6..89be42459 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1643,6 +1643,8 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
 				     struct mft_inode **mi,
 				     struct ATTR_LIST_ENTRY **le)
 {
+	struct ntfs_sb_info *sbi = ni->mi.sbi;
+	const u16 *upcase = NULL;
 	struct ATTRIB *attr = NULL;
 	struct ATTR_FILE_NAME *fname;
 
@@ -1653,8 +1655,16 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
 	/* Enumerate all names. */
 next:
 	attr = ni_find_attr(ni, attr, le, ATTR_NAME, NULL, 0, NULL, mi);
-	if (!attr)
-		return NULL;
+	if (!attr) {
+		if (!uni || upcase || !sbi->options->nocase)
+			return NULL;
+
+		/* No exact match. Try again ignoring case. */
+		upcase = sbi->upcase;
+		if (le)
+			*le = NULL;
+		goto next;
+	}
 
 	fname = resident_data_ex(attr, SIZEOF_ATTRIBUTE_FILENAME);
 	if (!fname)
@@ -1669,7 +1679,7 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
 	if (uni->len != fname->name_len)
 		goto next;
 
-	if (ntfs_cmp_names(uni->name, uni->len, fname->name, uni->len, NULL,
+	if (ntfs_cmp_names(uni->name, uni->len, fname->name, uni->len, upcase,
 			   false))
 		goto next;
 	return fname;
-- 
2.47.3

