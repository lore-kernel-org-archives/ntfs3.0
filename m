Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253531;
	b=rvYXf9CjT6QC6fjrqhAdQYt665G56A+ASJ3hQCCbdWidp+6+Tvgmue90ssR/M3pVYUv/
	 SMpXqiQomEIB3njhvnRkcDMNxnZ6on9a7f1V12yuCL0E1MaIMIn4Bm4rqbpEwo3AC3S4E
	 gsQlpGlDNZCyOOhqfWM8uvYpnV38HbujC9++4ra9huqj52OOW5OakMW7J7m9EseaIR4cQ
	 gfvFeWAx1WcND7cLEI1iWNHFIY5on+TT1LQvP9sNmUuuYLxpDjSAhpsOCkEHvwz2GXGcs
	 4zlhH0PCeB7aUss5TVDOcwULJrhbnhNv2ifUN7arhFknRykYwRMytgPNyjr/dnGfSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=D4stMd8/+nqFmkyQOs4Wywl+zJs9TLnuN6L1bRc3pGQ=;
	b=esh19rFCKpevMDKtCYaAlkjYmwKIHNXmTXwfqu/d3aO23p/qcCkP4+HxEcNkYB89fcJd
	 WrhJIh/DZ5vaqCf60ow4gegrgfSSgCMobGFoOrqA2LsgMtLjFdoiDMgi4H+1j9cdTj4Xj
	 OzYBmC3h6aRU92RJMBpeDCIBH7ZFlzfHTwJu5SRGpgvSXboPq13Vfs/DcUxSv7mgLtYQw
	 y3gXHC6atCELdm+d77W7UDsqJwcCYpcXPsZWBMIOUqdAMzlCAPajRT7TW5JndsXTd0IMT
	 eVtcdUPukzhsYoXxh+2AlJhgA7aqiVqYDZuR3XLJsS+J6btoz7+1jR1mcvwOBIIGCrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTaZeeRB;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC6C606A31F
	for <ntfs3@lists.linux.dev>; Sat, 26 Dec 2026 02:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTaZeeRB
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso1844924c88.1
        for <ntfs3@lists.linux.dev>; Fri, 25 Dec 2026 18:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253530; x=1798858330; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D4stMd8/+nqFmkyQOs4Wywl+zJs9TLnuN6L1bRc3pGQ=;
        b=bTaZeeRBlhMwGSXSrw6n4suFjeMtU8oaPAxUj4Ln+V/J+PT45xD8gqGSLd86xKvPqo
         taJ8nyFa8eDUGXaNuew8+9pxxamkOBO3PXeyzMP0r0f6liPm+lmZEm5lDbZrzxabdl2q
         Av83A13jjFdML5vx2yx28i5G5t9CI9juSA19hX3GX0JhfdoBL0xYHHHaq7IYb/LYU7VU
         1hxJn7hBnFhpYRLGnHmvOiCn0JWriGoFWRUfugk5H9BcklNZtDdsMPlDWhhyVZ+/ERNg
         e9sRGG/32pE56TFSU0BelQbE4CFqiz/FMB9zP04xveVWIrqN/uOGsqj+jijwOTmathfo
         WSzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253530; x=1798858330;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D4stMd8/+nqFmkyQOs4Wywl+zJs9TLnuN6L1bRc3pGQ=;
        b=M/7jxbHnZaUvx6XUjd2E1AiNWY8WmVJvtE2mt7/VByvZa8I8NMZ6eh/JdvJA3gCyPW
         yw+w1miOxdMhJoGlrfN7GTUgf7ilmk0HeXpobuYSG5s8C0PUgYqQpI9ePpGa/CN1i0ol
         6qJM5R1LXtcQS/ogBH6G0HiAyTPTxtuAL0VawRE7akrdKZZh7PYzivHHHQxvFmR9vZrT
         BAv/zZqAldOTh85Dj0nT5pqFzadeL1T14KHxRsyLTcN/u/Je0UUI63VirOtgoSx5TuB1
         yfspkfgnBQd2FvXw4ZEd+qPSJaLPqMiqE0J1qhWE4WKOi6TiqgaIrLbP54FSSL90kYGE
         iZew==
X-Gm-Message-State: AB4q+uHkxrLEoR1qDlMnqHShuZTtTYW6folCXI2+spr82ZrOAdbYo6oT
	oQ8s/UYmwikv8B+uUcftNI5AcoYHOxn6ww8T/HeDPfq/DMmvc20+GNcpxLS+5WyFsHyKsQ==
X-Gm-Gg: AZFdTZfhF7XfrOCxEI9OwBk+P+U+zPdclAatYgj9WhhRBcyN8EmEgIpN1PfIvz4WYnw
	lAVOnVBrDlxYJNWiDCBPrM3XZNcJFOfkcdwdv65n8VWqiYPkjacJfHJ/S8MMzgvcSOcbQ2MnCkb
	beLt6jZzpHX6KyglSHZTD6ZzYHEQ7LwxFBkuu6a7LYrg6UkDk9x+yopWVLsmpoladu6Z/0CEbpl
	d82taCZWHYAIXDssdTau6nAVLjBR9F1dxb7AJyB7XC9xzewYRO27RDEtwqI102Kro/zi9fwXhIX
	JB47IxN3B7wnWuuXcdO0/oFoI+u2kBmegfdjx3UfYR0qfi8MKc7SxLoZjaYTJ2ZOfBGuh0RjFFG
	gnNPlYJ0dUXHUSXaHuAztxC+bPfcW6BmTeHPUuk8kTV1mdBQ+zVNGctwP6BYcx37280TSB0TcD+
	pZyDoltfmICe2qflBBQlIG0l73sctTN3B7qZz3lfl4xJqE+pVo8ccADzxrsFPBU2twGr2aMphXW
	5uVKPNaQp82IKfvAnjgqMYtGA7kqXIiPbYysFDs6h4UCbPlb4S2rKQZscF08n6CMZttiNLY+ioL
	6lzsxjipbzfnq8aR4X9Ag45Oxm1RRoUbdHHju6IbvUZx0V2DVahDGhw=
X-Received: by 2002:a05:7300:1157:10b0:38d:1dbc:97ef with SMTP id 5a478bee46e88-38d1dbcad07mr6313387eec.16.1798253530366;
        Fri, 25 Dec 2026 18:52:10 -0800 (PST)
Received: from [192.168.1.10] ([138.2.227.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm20724955eec.20.2026.12.25.18.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:52:10 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, syzbot+6e9a4e07b1542f705b62@syzkaller.appspotmail.com
Subject: [PATCH] ntfs3: return -EINVAL when attr_data_get_block_locked() finds
 no run on read
Date: Sat, 26 Dec 2026 10:51:51 +0800
Message-ID: <179825351123.18820.6482899519644124437@gmail.com>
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

When vcn < asize and run_lookup_entry_da() still fails to find a run
entry after attr_load_runs(), the non-resident attribute metadata is
inconsistent.  On read paths (new == NULL), attr_data_get_block_locked()
used to jump to ok and return 0 with *len == 0 while leaving *lcn
uninitialized.

Since commit 8100b9f6561f ("fs/ntfs3: allow a zero cluster count for
resident attributes") moved the !clen check in ntfs_iomap_begin() below
the EOF_LCN and RESIDENT_LCN checks, ntfs_iomap_begin() now inspects
the uninitialized lcn before checking !clen, triggering a KMSAN
uninit-value report (and risking misinterpreting stack garbage as a
sentinel LCN).  ntfs_extend_initialized_size() can also inspect lcn
without checking !clen.

Return -EINVAL directly from attr_data_get_block_locked() on this
corrupted-attribute path so callers handle the error without reading an
uninitialized lcn.

Fixes: 8100b9f6561f ("fs/ntfs3: allow a zero cluster count for resident attributes")
Reported-by: syzbot+6e9a4e07b1542f705b62@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2c13c3.ae0c2b3a.1ce7c2.000f.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
auditing attr_data_get_block() callers, reproducing the KMSAN
uninit-value report in QEMU x86_64 with the syzbot C reproducer,
writing the fix and changelog, and verifying the patch before and
after the change.

 fs/ntfs3/attrib.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 805acc3ed..3b617a597 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1146,9 +1146,9 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 			if (clen > *len)
 				clen = *len;
 		} else if (!new) {
-			/* Here we may return -ENOENT.
-			 * In any case caller gets zero length. */
-			goto ok;
+			/* Corrupted attribute: vcn < asize has no run entry. */
+			err = -EINVAL;
+			goto out;
 		}
 	}
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

