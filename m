Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570610;
	b=RmSkUGB0gJT5CghxOeOyoMP/E4Ujt/QkIdDh46Kb8X+FxUcHmvOBHKA8Db/N43bfXc0g
	 6mJ6UGLHjlGb2Fhn6vR/hLuepucs6ck+EsoRAK8U3053Bm432o7YcFvzX0cPyDu4iIqv7
	 9Xinya1tCqm514qA+rwrg9VBzn1yrum5O74I6rl8AqMhuzHXNHWoNeTrs8U1pUp3K1TWn
	 r96aX8+aV4+cUjztYpRWUpiwrNltn5cBO4FEJJEr3hurpmMjhhmQx58EcX0q8vUQM+JMw
	 3LCxOv4/4H2FrCAtbVA8niAZTRkU1Zui+POVghZldiDU/GI/U9aNP0icUctUSGIZ5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=H9f1uBLzfAnSvXP0AyYsG/W4rSZvennFQqLpoOgsPsg=;
	b=Tbv64+B2QidJkhz0XPDycJLQxVzB8pWHUxbZeWPiansGXLeROp52QoSajP4g0ewF4wKt
	 2W3NfMbSWqMz9YSPlnAGf2JsvN/f+fRSJzcj7wOk+JVz4CBwoO1Ffufsj0zFCexTYZJmB
	 sG/cx1xyOhmJbtvIe6dMS8p5RkcGj+EVtUAJ3v2dVNzJzamLqImyFBVBGnQUQETN6lAek
	 VqiuqxtDvQG8xspC8/TCiBu/0AqvvZjb2Irkq+5PBzMcpIlRSDgBDPS7lwtnoU9pnIS+0
	 bWpfUJlzlwmMXfMP40vErEa+7LPpCrfxRGLwjSbgX3Q1HN9JgvybFPn+eNdDIK0JGLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CllmSODg;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760FB606A335
	for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 18:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760FB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CllmSODg
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so42790365e9.1
        for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 10:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570608; x=1799175408; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9f1uBLzfAnSvXP0AyYsG/W4rSZvennFQqLpoOgsPsg=;
        b=CllmSODg2OH+pzkrxfSoZIwLj6xx7k/ywMF6o5uKuZwCx8f2PhK6IhWhzZN4T0BsYu
         hgu+w/QQP7oh3XI0N5AsLrJvrRyrMUtXFxmK29imhUBB3PT0bdcbG3GhCZra3l0LFAeh
         2WmyaSoEQLo1l96kuMSDI4aIgZos7AdIE9FW85XYlh/ogh+5f/FIgotepBawy1wX9pka
         Qp/gq82WWhbozPgLeaeW3WacZ3y6B+rYSaKJ9R41bZU07NPkvwQMe78g7/ojjEjyXp++
         67XI+d4rWVQtdYAxUJM8CX/zFdp0ALZ1mBwHPVKxLIDAXhKuhYDy38ED2a2A08aj1/If
         AjOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570608; x=1799175408;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H9f1uBLzfAnSvXP0AyYsG/W4rSZvennFQqLpoOgsPsg=;
        b=O+pNQLLGblAD0dXahgdZJVzODFyVgrsrnVVwpMYv2eVxohhomD4FFZtQTOaoH4cepl
         JfUni6gEt9zjQRxtMoMIQyAOJDsdPlXi6OKnXVy2KJAUXtGDQdvhbqv7iZXFVijMrpVS
         Q10uuezSUx2K5NhnbqPwLk/+203/WqvIw2RiPLXlIeM/TJbSeOghS2wMe1uCW5PEXZ0W
         m4oJMUob88btnI7UesipecK6IiJ3RCuVvuGvVbFW9IhtwR4RYFtA0+FouHzxjVFGHRqF
         kllTuuZmQcliAitthgGng2oyorYxTyMbkOssL6RiyTPQXnIwc0xekZdjFgxuZkowKYdP
         5rlQ==
X-Forwarded-Encrypted: i=1; AL+hErHTbS26LV5P6ibwb2PnxdPjqQqWb72qFWu23jKLt4g9sn7+FPeooFAwoGUJu3ENoY9SkjadPA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFJCmqSnZZ9m9ZT0Y6yk9lr78Tb5ro6TkELk9oJYWjjenUtZnGQ
	puR9djh10FXBIcn7b5Lk77++hAI7JLClsDNiURB7V9XPG183yRxIozcW
X-Gm-Gg: AZFdTZfw7rxFw7UCUVdcx9QcF0CnyUVfYJDWZuAAN5ZXwB3eBr650uloIta2VHhLhqc
	58A6dmKuKAJkTc6ddQmmUpKpaGcq1Snhr4ALLGxgW72h8sIDwmXL8BjjjxdNVxaZKH9KoNzaKq+
	1S/anzx49gr+Li7onug4iIxloH9EMvYYCfqXDKK6oJzmpxAx7B4ovE4XHkIAGHHgAkTB9ZUrjYe
	NwqZ8KDWA97YHvk7nfo1Z6Tr81lq36N7ohPWPxtU8TD1hR4NZw8iXa9yytL++fkEHSRWkjiCacN
	kwuo3WOGgWRb6I88Sb01T7nbBzGgmH7ZG8//lP7NT6qtf+IJuQcUkURR85tXrEp6Jg1UMLsGjfv
	kfu1Gn6MD6mxWxxbewLHOd95GB0nFUZk07Ar6RjBHPPHTZEHsyBlycE9tSVVbf63UGONtsv1r1O
	jScojLH0gCMY63J4ZfCSYXf32ukD1/jpjVtrvRgXbVmNrbf+x4aqvCg222lercwtw1m8B49tZsL
	B33Qi1rKO3O4bSJtkNA71mXiZhdYeABi/w/BkAGDQwZcYnCRHQfiV98hNtA91j1tqEdnPqfMLxV
	3g5ATlNuESNnl26s6IJg+rVWoKXts3pLpnVfiIbOJtkThO1/vqm+Ba6idbrQMg9MzLoqMhmOWOG
	35rFUij2v+2wBq6SQOR79tqkKUl9M2FxK8Q==
X-Received: by 2002:a05:600d:81af:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdcf8c0e83mr350592195e9.35.1798570607680;
        Tue, 29 Dec 2026 10:56:47 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:47 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] fs/ntfs3: fix nocase and 8.3 name lookup, delete and rename
Date: Tue, 29 Dec 2026 21:56:38 +0300
Message-ID: <20261229185643.78326-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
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

With the nocase option, ntfs3 cannot open a file under another case until
the inode is cached, which was reported in September [1]. While testing a
fix I found that deleting and renaming have the same problem, and that a
directory with both Foo.TXT and foo.txt can lose a file or be left with a
broken entry. Patch 1 fixes that last case and has to come first.

Patches 4 and 5 fix older bugs with 8.3 names, with or without nocase.
Files cannot be opened by their 8.3 name until the inode is cached, and
removing a name can take a hard link in another directory for its pair.

The series also applies on top of "fs/ntfs3: fix the names, file handles
and permissions of streams" v2 from Showta Ishizaki [2], and my tests pass
there too.

I tested on mainline ec4bfec84a86 in an arm64 VM with KASAN and lockdep.
The scripts remount the volume after removing and renaming, and check
names, link counts and contents. Apart from the first two cases below, no
file was lost and the volume stayed clean. x86 and xfstests were not run.

Not fixed here:

- The dentry cache treats Foo.TXT and foo.txt as one name on nocase. After
  "stat Foo.TXT", "rm foo.txt" still removes Foo.TXT.
- After "rm" of a long name, a cached 8.3 name still leads to the deleted
  file, and what is written to it is lost. I have a patch for this, but it
  conflicts with [2], so I will send it after that series.
- After "rm foo.txt" next to an existing Foo.TXT, foo.txt can be created
  again. It failed with EEXIST before patch 1.
- If "rm" of a file with an 8.3 name fails halfway, for example on a
  damaged index, the name can come back with the POSIX type and in the
  case that was typed. The wrong type is older, the wrong case is new with
  patches 3 and 4. Patch 4 of [2] fixes both, so I left it out here.

AI assistance: Claude Code (Claude Opus 5.6) wrote the patches, the tests
and this text. I reviewed them.

[1] https://lore.kernel.org/r/b-QfpgeIM7Dlb6u4_o6qJhNO7ulaAq_u3NdHYuIPiRICddaT6UipUPJOH7p1W9o4OQStfgJzX2sn3uQYdkygel1cEM5QlXo4TnCdSbsEgsc=@proton.me
[2] https://lore.kernel.org/r/20261229-ntfs3-stream-names-v2-0@snowrabbit.org

Eyüp Can Akman (5):
  fs/ntfs3: prefer the exact name on a nocase mount
  fs/ntfs3: honour nocase when reading an inode by name
  fs/ntfs3: honour nocase when removing a name
  fs/ntfs3: find uncached files by their 8.3 name
  fs/ntfs3: look for the paired name in the same directory

 fs/ntfs3/dir.c     |  6 +++++-
 fs/ntfs3/frecord.c | 24 +++++++++++++++++++-----
 fs/ntfs3/index.c   |  6 +++---
 fs/ntfs3/inode.c   | 11 +++++++----
 fs/ntfs3/ntfs_fs.h |  6 ++++++
 fs/ntfs3/super.c   |  2 +-
 6 files changed, 41 insertions(+), 14 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.47.3

