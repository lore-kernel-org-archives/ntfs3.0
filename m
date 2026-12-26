Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303534;
	b=wD4+Oj8HALnv3XUVVbLBRC5n0S/IOwQqXVVl6OG9hBp/O4a60lwyNAaLIAJe/WuVSBTM
	 IyZUP6HgHpwkqJ0+YZWCrDGpSpk3omUCpL2GTWUkFDmI/yMflouVQzA40pkTd9kbZSDoF
	 xAN0rwtyrR8o2cFLJEOA2T82MwNEGrZLZ33d9G/u8E+ZBwsq1EAaFSjM41iWbiMyW9eX5
	 Do6e3f8mK5mGp2FY2Iie1Ju0NQ+mkpfSU6GZmZf+Pbd/wznxTMWCqG06c4F1t+EtW08eN
	 BX9ratHAm7Kxw9TYoyPIuLtTbJAWaaTzNW6ISuPQ40Zy4tCascmgJxaslSaKNib1EiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jh1RqAgSGL2fFVhyDgkKUrrI5q3qpW0+xWxGwFk7r4g=;
	b=22eh/RNJiNgcJWyxerNBC5wG1zYKYcmswsv0ENWyNXuJUQmx9Vcow6TuBiDgSj5xtHsH
	 c9Jddfalk75XfxEMi3xM+GnkyxOwDIhpoXSSP/a12P2gPplNbJ56pUObEjjLxg3TxuE9N
	 BqEP2b5J/wvWw14GnMMwaXUyN33mcqNXFRyjPhQJI7ggNkxLVcKkp874eA7V+fqALuvNw
	 Hes5aurRbSr+OIg0Z2037T1eUSz7zU+3PAcUKCHIY9sw3fX8ieUJHXeS9QeSfiBHIs+Ia
	 f2HU/M+LvY4VJGPKqRRV06cEeiMuoh7WnTwsn9MhxIiRGxN7jDaaWKthE28tRLOOgRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijnGxlmJ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE08606A31A
	for <ntfs3@lists.linux.dev>; Sat, 26 Dec 2026 16:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijnGxlmJ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c56c646b924so563907866b.3
        for <ntfs3@lists.linux.dev>; Sat, 26 Dec 2026 08:45:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303533; x=1798908333; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jh1RqAgSGL2fFVhyDgkKUrrI5q3qpW0+xWxGwFk7r4g=;
        b=ijnGxlmJdehbVNqypwP/qa112LJPzES7SAUOcaPE+4yVU+MFNMK5k9DXiqQrFLqvtl
         KPGk9YW9bPa+YBcCOhtK55npvwMXEZj9OJZdu/Kwl00E4XliQDPp631O10C8O92AEZM+
         hYJxy/1KBAJ1RC6R4ZlSXGkC6Y8zcfdb/83r7do3fQeuYpXzegNL9WTzoLGQ72utVPGa
         vtE5faau49B35kiwfQMhQDZpfeXfqQWZnO/ahoBU0uQyV8cYlI8qCBq/IZSNjiYFFm2w
         FPG7Zz1awZhFHm35XwavOFL2YrRkzOFqNCJ8I5jgFL7QH/pXJ22DuvcZPKPwxQKHfVxq
         aDUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303533; x=1798908333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jh1RqAgSGL2fFVhyDgkKUrrI5q3qpW0+xWxGwFk7r4g=;
        b=PR3ERGccKPKKVYnvT6zxI8PeeE2doXhCA8F1H1Fk9U0x6IXycu+VKzhQ4KqAXAALXJ
         b+qWCQtsf3BbUr9oEXgOeY4OaSSpGdnoudOlQZEeDhkcSSdad3wO1BnceMmgxZPCjq3g
         TJaqOAFgSBlH9HvPDQFT0/G5FkEJqEETQLkqmWxA1ZuUwWwBx+24AwFZDdTjnCI4CVUs
         KcVPOr5A+qUyR60yw4mdgLfYEUPPVq4NsK51VPdrBKKK7oX0N0vx22KFPLFMXvE9nZhl
         5qG5/udovfZIQ9og9saI977vftP4pDROTp5X8SjcHKD9Xd/iJXgegl3yq5Ez5XXf8yF9
         Fdcw==
X-Gm-Message-State: AB4q+uEghDliRZLaOryVfvyT8NPSFYWcsMRjj8P9IKaIQIjBdNHBdzNA
	3ZvH4y3HtfkhcQ5ab+ii0tTwTrXoCByIXLpRGdfZOfWWR96EgfQQXPLFB9JY/8Y9
X-Gm-Gg: AZFdTZfYbVAXIsI2pgvHZPg3TBWAFeKWOVEA3jO6SVmn8XWpIw1cl5Nm/yjQsG1kmEQ
	mzcgpP8nYnoUabO19jqDYhwd51GGcawMrzU35qmVhO8QizkAndffwR3DAIkqEnvd7o1dyitGDz8
	nPJt2ZeCRDyDOATPeFbkTQjIAOpfTc8YvPxggSEzeopCS5Qox4Ut2xjFG9hiMZQczy6EfyT1xLd
	GGq18Bgo1KmI3IEwVoIwNa65isHvP500PvnpsE1p1w9nPLN6TzucOF3UzsL+v3QS79hoolkzavn
	9hBLZnyKUyFQB6bJdg+H1ltNfQLygBACISoA/oKHcXtWpAMWXuYsEVirGgUYfCDW+ZWougHbxhP
	T9u/eR0/Us/JiBEVYnMIZnFF1ie4FQZPiO1NtlaFjiHaj6/KseUTmSqzjXh7VzYP3EzyLn3XKlb
	RunBoMcz1GYGANrnjvgRlQMFBPG5U97Cha+dQzlZK+IZsxR+TfgugifP1C5P5d+uisLEtMrEXoF
	Oou7xE29prDIaUL0WxFsh0psk/GkSE1P4+P9xbIsY6iJ6sdHydfLpdh99Pq0DSXbzlKuxtZ3f2v
	dQcT/KJQLx4xK1qbS42xgc+USUPu5cK0oBkaFjNnGgmJcaWwGjNxp5du20MDheA9DCLzw9JaQJs
	ycih9KTKJ/RH6HDds9TCdy5TWxLqzRQbE0ObVxJChpUaTreGMe0SDpb8Ot8Lk7fjtb08=
X-Received: by 2002:a17:907:cd07:b0:c53:8d44:8acf with SMTP id a640c23a62f3a-c59ea81665amr890332866b.27.1798303532244;
        Sat, 26 Dec 2026 08:45:32 -0800 (PST)
Received: from pc.localdomain (wpi29.bialnet.pl. [91.239.155.29])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e45sm612607866b.4.2026.12.26.08.45.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:45:31 -0800 (PST)
From: Marcin Sznurkowski <kerszx@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev
Subject: [PATCH] ntfs3: prevent expansion of writable mappings
Date: Sat, 26 Dec 2026 17:44:46 +0100
Message-ID: <20261226164446.204654-1-kerszx@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ntfs_file_mmap_prepare() initializes and validates the range covered by a
writable mapping before installing ntfs_file_vm_ops. However, mremap() can
grow that VMA without calling the prepare callback again.
ntfs_filemap_close() then derives its endpoint from the enlarged VMA and
advances i_valid beyond the initialized range.

Mark writable mappings as non-expandable. This prevents VMA growth from
extending the range observed by ntfs_filemap_close() beyond the range
validated during mmap. Moving and shrinking the mapping remain allowed.

The issue was found and this change prepared with assistance from OpenAI
Codex.

Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Marcin Sznurkowski <kerszx@gmail.com>
---
Based on mainline a79543c10b2022bbe6bc557a4c2f945f3b959e9e.
This is a post-v7.4 development snapshot dated 24 December 2026
(Makefile version 7.4.0), distinct from the released v7.4 tag.
This is the first public submission. I reported the issue privately to
the ntfs3 maintainer and security@kernel.org on 21 November 2026 and sent
a signed proposed fix on 22 November. The change below is the same code
change, now prepared against current mainline for public review.

On 28 November I supplied the full working privilege-escalation
reproducer source, kernel configuration and reproduction material in
that private thread to the maintainer and security@kernel.org. Further
validation on Linux 7.4 was reported there on 25 December. The source
and detailed logs remain available privately for independent review.

Affected versions verified locally (not an exhaustive version range):
- Linux 7.3.5, the GlacierCTF-supplied kernel, tested on 21 November;
  this was not an independent pristine upstream 7.3.5 build;
- upstream v7.4-rc3, commit aebb7274476403040d582c61478df8f4a7bf9cd3,
  tested on 21 November;
- official Linux 7.3.6, built from kernel.org sources, tested on
  28 November;
- official Linux 7.4, built from kernel.org sources, tested on
  25 December;
- mainline a79543c10b2022bbe6bc557a4c2f945f3b959e9e (post-v7.4
  development snapshot, Makefile version 7.4.0, dated 24 December),
  tested on 26 December with and without this change.
All dates above are in 2026. The unpatched builds allowed the invalid
mapping growth and the full private demonstration obtained UID 0.

This report concerns one initialized-size validation bypass. The
verified privilege-escalation impact is a consequence of that bypass
in the stated configuration, not a claim of several separate bugs.
The mremap behavior is repeatable; the full demonstration additionally
depends on inode-cache eviction and sometimes requires another run.

Tested on fresh NTFS volumes in QEMU/TCG, x86-64:
- without the change, the private reproducer reaches the invalid growth;
- with the change, growth is rejected with EFAULT;
- writable mmap, msync and mremap shrink pass in both builds.

In the tested configuration, a private full demonstration obtained UID 0
from UID 1000 without effective or permitted capabilities on the
unpatched build. With this change, it stops at mremap with EFAULT and
remains UID 1000. This impact requires read-write access to the mounted
volume's $MFT and executable/setuid handling on that volume; it is not
a claim that every ntfs3 mount exposes this privilege-escalation path.

The proposed change was tested on v7.4-rc3 on 22 November and on the
mainline commit above on 26 December. It blocked both the minimal and
full reproducers at mremap. Patched-build validation is limited to
those two bases; I have not built a patched final Linux 7.4 release.

This changes writable mremap growth behavior: applications needing a
larger mapping must create a new mapping. VM_DONTEXPAND also prevents
VMA merging. These tests are not a complete filesystem regression suite.
Private reproduction material is available to the maintainer.

 fs/ntfs3/file.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index f72e8483a833..003615b1f424 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -451,8 +451,10 @@ static int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 	}
 
 	err = generic_file_mmap_prepare(desc);
-	if (!err && rw)
+	if (!err && rw) {
+		vma_desc_set_flags(desc, VMA_DONTEXPAND_BIT);
 		desc->vm_ops = &ntfs_file_vm_ops;
+	}
 out:
 	return err;
 }

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
