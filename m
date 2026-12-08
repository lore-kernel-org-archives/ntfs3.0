Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695064;
	b=4N8K4kjinF2Yv+Xv/YKT4q9SSC+1f8fXoS1oFjhbh6vViiOemHIdeBpyAtFbwvijWlfg
	 45Cj2qTs5Y5e2FOe05CXkDEu1ItcopA+kAlcOYRWEOZlQa1dy61X0p26NYXNLYEk6k0Ru
	 NRafNT6FL5p7gAoKYmiS++V/LSiJo0QATQqpSf8S0fj5Qn8y/t61s6Hcn4zsGhJm+c6q2
	 BFeQ7PG3ON8up5ffqAqa92+wM3hsfZn2JRFbK28tCT6j6OGetMf2jX+wieE1upzdsP2Nq
	 bk8+qZA9wUZdBx9h+kozUqS6c9E1g8agNL2CLx5XqTJFMavlHfDdQJT/xlpKEOMD+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kR1oON+fIflNhMkBPCccGDBgWadd8E1dAJaoPi07oao=;
	b=fO3rESXpJ9NPLxRAPjt/EHRJTa9nRuAEX6LErvG3KXwOdza5LIX/+/pABoow96IaAU7r
	 jBfz0GSuJ+FloMhd2VMJGJfo2vwUIb196iCb4iGz4eIzJk87K1/kW9lBsOWBfmy5JKFQ3
	 K3/8m1FEW+qoV2agXOr84WKtnUwmhlJOFsLfgvVLuBwfSoLhlRzgQMQm6BTpEtZU3sKJp
	 5Xm2jHgYCQ9uOfEij8uuGr6Lkj6eWGeh6uVUbRkPAkNctJbIfGG1ZpZfsE4p4OE0yqQRt
	 9c+tSpruxdwUhYNviA19KZqj16rOVbOxkatAn6mXiIEB93CA/fQ0FY638l4KdeDq2ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=WQYR9+0N;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5ED606A32D
	for <ntfs3@lists.linux.dev>; Tue,  8 Dec 2026 01:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=WQYR9+0N
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4510743c88.1
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 17:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796695063; x=1797299863; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kR1oON+fIflNhMkBPCccGDBgWadd8E1dAJaoPi07oao=;
        b=WQYR9+0N4wY1F1Jbuu+Y/rNbu8Vw2M3iSkaWwnx6OtDTKrgU7ic1q6lApljW09Tp6U
         GAuTMn9ykulSYBCPa3ewk6hYDq9iBU2beaXtDgKg5ru8KKTkbFLdYUV2dbv+T4ifWyzE
         1xhhwWY4zcbAVooSidIrcUCcu9Sp7ei5lKrcs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695063; x=1797299863;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kR1oON+fIflNhMkBPCccGDBgWadd8E1dAJaoPi07oao=;
        b=RMSlnhxBCw2+Sy+vmARNL8mywoVXgd0kLGTSv7eZfmoF+m24flNF0GDVao4lICBdBX
         ozDKM5RFc37KwX6hUliVPoHM4Lccfy7xCnmTYPZ2MrBJfE8GMwe8vdAubaIHDsTPecfk
         O5d28yO34Sal5xIoVBIxjvL4afaOTtxHqwtfvkggZWZPCm6KF9e1bolmNuWSa/+7RXDQ
         KOXo6JYi6FqggWFglE1DbwBOV9mGeNEpfiyGkYLvwi3aGtzNBS1h0yCapUbNsc2QpepS
         OmCDethBlFU/cFBHoKgaEsFMRGnRZbD2zEfLIzJl1jwsL0XSOGnAiNPgvpG1YUNMIxA9
         TV1w==
X-Forwarded-Encrypted: i=1; AL+hErHd1euMAS4JstbxKVf8eBTv4dPZJrB/kaCuuFhS6KkPCUnSQLm7qFJENVgd0RLmWHikOMMFtg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9rgo/zz+a+xkDdAdm58vJ4kTvMBzRQT5DL9591Bg2wDYnV/IVZ
	Utd8ixkZZKSKSOPONPuXFZdiL+D/dg0+S6G7KmIspKyx9gVJ9NfVrROhFfCYIlU2n3g=
X-Gm-Gg: AZFdTZf7ykODEOARpnFNa7G6xwYXR6DMN15O7IHwtv4cNQ10vZjmPEpe7r01HF2RDCW
	E7uectAEMn7b/ioy9AL/gMaHqHj+A9EMs3AWH0K0b0OE/sOs82geTyYzE9uENGRmp+pbfdldSJT
	R5omUZcyDt7J4WOoVtXI8vr03SIHWS0Iz0vW3nBjlFTk1aExEzD1HAI1urA7RbpRvJuyKxW3UYU
	3I4XcceUAKN2mAeom28IiWxG12F6/fZM3Mst1lerd4cEAaL3fhgRAMHKT5eAoyGo82kOa3uZhuW
	FeyufXIV9jPB9z9bHNO9kUlEDdaLkMMv/NEeunRk1I6f0eZ10r0eTyxhnKr3kdBYH6+Cv7yNJRs
	Hs/WSUba5qHJcQg2VmX3PpTsg8ocw4/LibFhdqNYAXd2GR0h5BZVMnBeEZKVbE4+7GKUwmO2Hmt
	mVfsvKjNL1QA4gUO77pcDqyuIN8bYTcVVCGixG0xj9s6STjrdcdwppx6wWaZiccUIZhffzIWK5B
	PQ2ZztZdPoq9MAlUzfiZxQaNm5U8EmWEwbqk67pUTlvds9OZ5D0X3Ly0rISKMMRRlLJBbByhpdU
	dFApqBTTiNTVdepodZFfub8FTgBUhwxpPbDUCSt+PX7Nuv7UFSomTgloi9S/OY/NsvACOQ4N1rD
	nb5oTUswayPlo/tSbc1ZAZDRRjZ79E5xyEiWSpd2LkAhe9GcH8t65eyWpYFk4l6Et
X-Received: by 2002:a05:701b:450e:20b0:16c:3408:760b with SMTP id a92af1059eb24-1b5d71283abmr12228703c88.32.1796695062599;
        Mon, 07 Dec 2026 17:57:42 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm40001302c88.1.2026.12.07.17.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:57:42 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: bound the client records copied from the restart area
Date: Tue,  8 Dec 2026 07:27:38 +0530
Message-Id: <20261208015738.3129989-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

When the restart area's client_off is not offsetof(struct RESTART_AREA,
clients), log_replay() copies ra_len - client_off bytes of client
records to ra->clients, 0x40 bytes into a buffer of log->restart_size
(the system page size minus ra_off) bytes.  is_rst_area_valid() bounds
ra_off + ra_len by the system page size, but with client_off below 0x40
the copy ends past the buffer.  Mounting a crafted image whose restart
area has client_off 0x10 and ra_len 4048:

  BUG: KASAN: slab-out-of-bounds in log_replay+0x205f/0x8c30
  Write of size 4032 at addr ffff88804e0b4040 by task hunt/9480
   log_replay (fs/ntfs3/fslog.c:4179)
   ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
   ntfs_fill_super (fs/ntfs3/super.c:1470)
  The buggy address is located 64 bytes inside of
   allocated 4048-byte region (log_replay, fs/ntfs3/fslog.c:4167)

On our 7.4-rc5 build FORTIFY_SOURCE caught it first ("memcpy: detected
buffer overflow: 4032 byte write of buffer size 3984") and hit BUG().

Fail the replay when the client records do not fit.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Needs a crafted image.  Tested with KASAN on d70570cf8003 (fs/ntfs3 as in
mainline c3500c5ef648): 2 of 2 mounts hit this before (also with
linux-next's fslog.c), 0 of 3 after; the rw mount now fails with EINVAL.
The same image with ra_len 4000 (the copy just fits) behaves the same on
both kernels.  Reproducer available on request.

 fs/ntfs3/fslog.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb5869..8241992cf77d 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4175,6 +4175,13 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	if (t16 == offsetof(struct RESTART_AREA, clients)) {
 		memcpy(ra, ra2, log->ra_size);
 	} else {
+		/* The client records move to ra->clients, at offset 0x40. */
+		if (offsetof(struct RESTART_AREA, clients) +
+		    le16_to_cpu(ra2->ra_len) - t16 > log->restart_size) {
+			err = -EINVAL;
+			goto out;
+		}
+
 		memcpy(ra, ra2, offsetof(struct RESTART_AREA, clients));
 		memcpy(ra->clients, Add2Ptr(ra2, t16),
 		       le16_to_cpu(ra2->ra_len) - t16);
-- 
2.34.1

