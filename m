Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570613;
	b=hf0tp/RU6IefbM8DJSLr9SdKgsdutQ6lEmBqMPgn1pE739oHO8vGD3/ONafDY+JeIh1m
	 qjsOY+8p4zpLL3UYXNxtSM1V59hDW/2D0TBTFRZrcb3INoTMvn/Rym8L0OylAgNbt2gpl
	 gvdKQ+ZpvUdtc0rSVFTRY/FpXBJgoPCJJhOGbsnXYOEdX0r3JK5p6iUsZoGCOJlF0DFKb
	 jlD6WEmoNJxI3LBC5Xh9fnT+IoutLmj6sWRq29RjGrW8XJOmrY9P5qDPcQIYz2xzZl4Fb
	 VxR7DEF2FC8XisVzLRsAHK8XBE0zyInxGOEBdCk/uqVREp3HgQCDF+XSBfCxe8hK/GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=f2M9s1lg+WUXJwumTNnzJuxYII1ieW7DhqjF1bkONF8=;
	b=nDYRozWnfKft5SyhIID2Ka6DYNKVUl4DZQlRXkr2L1CoW3ON2sNUGnsTK38oPHHzZI9Y
	 aYECpH1br6x461ERjMfsWYSR3mZyuxobVc9OzAljOjcWCa5UkT2zeuBEMwEG/cufiqZP5
	 Fhn7fRtIJSgpv9PdoB8NXbGGICO2jNAQFkqRYic95VlcHw80RawKIsJ5KYJNug7Kb9yJ6
	 XcB095OKqfarrqWiuEJJxE3pejkjLlXr8QqjUFZsVJQPJZ0BCqgM4QRRWBHhXRBtwpzzM
	 55FB/o8XbdhOTvJdHX4VbUTDpFxvesCtbTUPaKyQVlPLWlBmYAPR9jH9DN/8c1yJbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esPGcmuA;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABD3606A683
	for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 18:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABD3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esPGcmuA
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so45319935e9.2
        for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 10:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570612; x=1799175412; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f2M9s1lg+WUXJwumTNnzJuxYII1ieW7DhqjF1bkONF8=;
        b=esPGcmuAvgfA0zrPkjZA5v5DleK6ca8Ic9xsi2xnAqTf3CZakjIx2o30MiQv6R57lZ
         fhRGVyj2e6/pQJtwk4eNlSybS4SPXmSz/yExmbc95UgH/CW+cETFnJoSHlr2VE5qqtul
         OY7YFTvluhEZmlbLofLzUfXBYHjFmpVeRl2wik4pcJ5dE+IiI2V/XQqJXsmj9RoU5LK2
         ocyHuJCH0CHU+TlN8BpUJ4vQnrDADIY7aoAma7YXzSRwoDxPxhP6njcxCoqndY3ei/hJ
         x27ZCyEjEfMMz2XyByT2lVDfQqLVoicJJn4wHW2H0dMyXotVRABbywmMZa83qzsSfe1n
         +bRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570612; x=1799175412;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f2M9s1lg+WUXJwumTNnzJuxYII1ieW7DhqjF1bkONF8=;
        b=Kxt78a6kpTJqGRZZo7ajEm+/77Uv0UPIy/UOKEeyQr05mVGg7N67dZXV9bVEuiTj8o
         EjuSMI3lmB1wfkjWv+8TYF5THrl7jQBOg006gnWtCxPLE26BZkTJlLF0Jm3sku8d41qH
         n1m/hoh98+S07g/7GKbudhdvy/qoi6K/wGQ8zCKKPKn+h3AYbLwebzU1Z1dgtjA8S6Aj
         liKblpsaUhLVFb5cJ/TfUO/2Da/bZzq4PkuPE32+qxVbXXiiH6O+Fnuxtbp87X0NTu4W
         7rOY7mQylWb30t0OXjpoJutdjOpZNOjeHwTldMk8nD1nc1LWpNG3dJlKpaR0AsXznRfF
         Uacw==
X-Forwarded-Encrypted: i=1; AL+hErEfCbRLUFgq8Z2sXJC0jD6sVYo3W/7xLBpGL8qdmWxgf3KnhPrD3g4nKadYJMkSpFO9WZ9XRw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGSKwsq89sIILs4MON4C/cMVcNaMfN0xGosIziWO2FNkQbX30v5
	Q7Cw4rT7sxh8DBzaxsmFPsK5XDkEWE/narm5FWAOTAauXyZ770W3xIcB
X-Gm-Gg: AZFdTZePYxHRB7WVyN8jozLRL9xGYiNvbszoKakicH4//RDsB8PSFg0QOXt9I2R2Cit
	FetEXCpB2iFlXC3apM+wa+6+SZeIMNoMp3FIdljPy0Zfq1ZZBoC+eMiy4vgZmSZ+2jlxuo6cKGS
	wZhKArpUPonSuGOUkMcbLuTafBXwAW/N5e3Ima1HXlZh3Kg/qo8GJk+FytQhL7ehwL6a0TcQbcF
	VIQE/hQqDWOWLvk8rrqdBRM5aR5O7+61vbu4Nvjy1xduZ7LNBWsfth3x21Exc/W3IZkQzeUJDNs
	/qL5SbaIOqM3TpUovju1LQ1efI/cByO/lMrV0qf9/bAEUMhXHtylFKA0Dnj2+HUynJBvSTGnqo3
	3XAvIKfe/QBRgGBhHuFk9DLQWNmGJhnl6gIvODtrIs8uvBCwCJLuwxtkdcesIG+J/0/McBUgSEI
	qcIfUzipB/EznsT+cBjYL/hw3pQK7RoncEG5lJW/rGBp39e2d2YdXV+IJdu6GmTO+jxemyJc2T+
	9RBnc7kar+uKE/ojvv1bfxSJFwJINyO9oDWkkAVxUi6F3v2Y1JfQSS0S7SSEyCAClaR1IKWSFLu
	ILJXGXo02tjl52F0CJBR+1kDRLIKbhrtMVLdQh6hMUZG5AqEBCrodAEt5SF1w+MYTzSY9cKqrzN
	xeVmec7Yvzftc6vH2B19WNpOaGdlfS967
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr351536105e9.11.1798570611885;
        Tue, 29 Dec 2026 10:56:51 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:51 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] fs/ntfs3: honour nocase when reading an inode by name
Date: Tue, 29 Dec 2026 21:56:40 +0300
Message-ID: <20261229185643.78326-3-eyupcanakman@gmail.com>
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

On a nocase mount, opening foo.txt fails with ENOENT if the name on disk
is Foo.TXT and the inode is not cached. It works once something else has
loaded the inode, for example ls -l or an open with the exact name.

The directory index search ignores case and finds the entry.
ntfs_read_mft() then compares the name given by the caller with the
$FILE_NAME attributes again, but always case-sensitively, and returns
ENOENT. The failed read also marks the volume dirty, so the next
read-write mount without the force option is refused.

Pass the upcase table to this comparison when nocase is set. System files
are read by name before $UpCase is loaded. The table is only read for
characters above 'z', which their names do not have, but a damaged volume
could. Allocate the table zeroed.

AI assistance: Claude Code (Claude Opus 5.6) wrote the patch, the tests
and this text. I reviewed it.

Reported-by: sulamufor <sulamufor@proton.me>
Closes: https://lore.kernel.org/r/b-QfpgeIM7Dlb6u4_o6qJhNO7ulaAq_u3NdHYuIPiRICddaT6UipUPJOH7p1W9o4OQStfgJzX2sn3uQYdkygel1cEM5QlXo4TnCdSbsEgsc=@proton.me
Fixes: a3a956c78efa ("fs/ntfs3: Add option "nocase"")
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 fs/ntfs3/inode.c | 3 ++-
 fs/ntfs3/super.c | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index db065d59b..1f1fa108a 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -52,6 +52,7 @@ static int ntfs_read_mft(struct inode *inode, const struct cpu_str *name,
 	struct runs_tree *run;
 	struct timespec64 ts;
 	const __le16 *aname;
+	const u16 *upcase = sbi->options->nocase ? sbi->upcase : NULL;
 
 	inode->i_op = NULL;
 	/* Setup 'uid' and 'gid' */
@@ -225,7 +226,7 @@ static int ntfs_read_mft(struct inode *inode, const struct cpu_str *name,
 		links += 1;
 		if (name && name->len == fname->name_len &&
 		    !ntfs_cmp_names_cpu(name, (struct le_str *)&fname->name_len,
-					NULL, false))
+					upcase, false))
 			is_match = true;
 
 		goto next_attr;
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 6eace0db7..c23aedf38 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -1927,7 +1927,7 @@ static int ntfs_init_fs_context(struct fs_context *fc)
 	if (!sbi)
 		goto free_opts;
 
-	sbi->upcase = kvmalloc(0x10000 * sizeof(short), GFP_KERNEL);
+	sbi->upcase = kvzalloc(0x10000 * sizeof(short), GFP_KERNEL);
 	if (!sbi->upcase)
 		goto free_sbi;
 
-- 
2.47.3

