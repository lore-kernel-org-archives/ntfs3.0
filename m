Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695181;
	b=Awa/1bO0sRUsTSgBnY5MYEEstJ/ESBgq6boHUqwI4UyXWgEqNylMfrggnwbxDLP/tQzz
	 3zgc4Wmj8s8KCGuViy/Gm8w8cOK8pvzJIZ0A3nMDGTAVRjEZLM8/v85IWYdD5+OKunLRa
	 8gW/hFCHOPAB3cOrfZWN4QLhbfBbUkh0Y2OS1xaeeOj+Rqd7deQKE3eVYoI4vyf7wtdYh
	 4OL8gRPNf2Ko6OxS/Oj/d1M/kA7hOzknQ4VRxPTjcm+yzsGZr9OZnJykCqOOIkIacbDGL
	 B5OQqwipsbDhSlo7qZMUSyu4PiCyLW812QxquXiGcue4JVilED/a8Rc/2G5GdgNT/7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+grz4EAWb64rvx01qui40MHwXc0eQBcbWCNT+C5LmSA=;
	b=MbUIbj0SeoqvCVeRBskxcFC3DE1eGAvBVbhPUU7eSCoK8VtfuKRZJlFfdGPU8kI3joyB
	 DM4Z2rRccnFuPV3E753CUTag+PiIOEmWTZOutDsYMfaL6FrU6P+6luZHvgVd8q82FcB5a
	 QofC3oFBI3oNVNHN/E5xZXTbfc7xQjVTagHXhzQKhvZmi9TAOZoFQq9iOOmxo/qhIR/d6
	 0RnavUAZ+NLAoCOLLxCgx2KaM8PrzDyIX/oJ59O5Yqkqb1OPZGYB+B9E2gitBwvU5socw
	 4TS3WxYlYHXNVtDYClxYwVLWjN/5Zgl8LoZvDgD9vzsgaYUCmGwRHgPuyyLngUpe89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=fqNuwRtB;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC93606A686
	for <ntfs3@lists.linux.dev>; Tue,  8 Dec 2026 01:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC93606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=fqNuwRtB
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so3714072eec.1
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 17:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796695180; x=1797299980; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+grz4EAWb64rvx01qui40MHwXc0eQBcbWCNT+C5LmSA=;
        b=fqNuwRtBeliqOuA9WH3uKLGcYAplQut1eV9t1WFLmf43Liq+Uf9J68TYWTibGAzKiV
         kthjcpalNUMGdSXWUOxcNwutZEsqtntJNHubvrZnxfQjSFgBUvp52Rz/AJDqHqo0NpNr
         bZvnlehh9+zn2HRqh/Tt0E5bW7QF4woxnK0e8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695180; x=1797299980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+grz4EAWb64rvx01qui40MHwXc0eQBcbWCNT+C5LmSA=;
        b=AWJmaP34omdaEOllouHznqLisoeX2CdsJsiz+W0fM3Oqu4GC2l3CUlLQ/R3Dz8AbGq
         Kua9W80d2tGiNjJBs3dFIy1No/CgC2neH6Ups5mwR14c6GYllQvfJtxE7PHDdb9q+K+y
         fVw4MpV1IzO2DjTsr+2bfubE7ZuP9Ml3V6OhqSKBbMX93MCeX2YsVHxnoW4BmhAj4kXz
         2zGDDCzWp7ZTk76n4NL3VHx6d5wM27H/Dv3BGcjFhq/hZUWqfjFnkLrFHRBv7KZv41ER
         bjZujI5CkHDj9jpekBtl13iHIZvZbIaGWQUMOxi+MY/wDVKQR6GBzz5q8B6k+25k4yuJ
         Rt+w==
X-Forwarded-Encrypted: i=1; AL+hErE/96orVSb+IMIqWxuPacjQY3p6+XTD4Xb9N2aNKzKJ2vB9W+4GoeJhE/FmxFFK1dPmhQpydw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFaCyle5ykRwcp3qG6cSMpWrmKdbjkYCXkzkwS/OGJGRJcFISCq
	7rgBWDtAJufTEL3IOF5oIkHIDI6DiEfB8rgX/NIaoCxo/EVyDN+j0bIPXQB32ZCKiYw=
X-Gm-Gg: AZFdTZfjM9xECSeBDW3Xsax67161mU1CKhmYuoJ4Rhcb+WaR5OJrk1KoQLQQM8U/QP2
	8AQUCa8hZbrSQgl5/nxbxQJYcERWO0RXV9LAcZxXRmk69LL+QiY90Ri85liwG2AI6ISzXoiMJcX
	62dbxKVZKsfvarQ60uvAdRBjxuB/hnFAuNWUAOlDFgh9Ir7kdvNX/FIyjLtKabeA60lfaz7h+fF
	xYSHm/TT5fa2UgPp5LliInneaTZs0F+zYO4SEQlZin8g9Ig1SOfzm/mHTjhdEYp7K0Duo0VP/Xw
	6iWkZ/kRV+bAgQuJbMrrziMMI2+UCIi2LgBtiXiYY6IL5ihk6j5xtjtyzpQxcBWZn92DZHpp+o4
	uJ8BwdeSJ555ilNsuqnMDJ+DefgX12GrwJ//3qZDU2sCacb1twfcjdheGY/yN/zb6j8g20SJRih
	K904qDpd9SXxozkkfOjAQpypRZrZLT7g11JZcHgYQW7wdfQL5sVBQI7RuQmrxk9G7sQqI2cqrhO
	EVCAp/4gafB/JCd1opCNhjJCGiMQD18NsU/STuablz2diFpSVyXslqnou6QvyTUGz2/tAZseZfm
	1nxyPD7T+TqqL1eeOaePqD+m65SA4pCgF6iTDp/vEMhMRrjJQ7C8Oz1zrWMuSsVUxKh6wZGPLwT
	qxF061DpEjUupJ0rzxekWP3RnBxtN079qhiCKZwolTEcRqWfZu3vXqN/r/aqNkh9O
X-Received: by 2002:a05:7300:cc98:b0:358:3426:d601 with SMTP id 5a478bee46e88-3875200e910mr12972848eec.2.1796695179768;
        Mon, 07 Dec 2026 17:59:39 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm47288448eec.26.2026.12.07.17.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:59:39 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: stop alloc_rsttbl_from_idx() at the end of the free list
Date: Tue,  8 Dec 2026 07:29:35 +0530
Message-Id: <20261208015935.3132211-1-piyus@iiitd.ac.in>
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

alloc_rsttbl_from_idx() allocates a restart table entry at the offset a
log record names (an OpenNonresidentAttribute record's target_attr, or a
transaction id) by walking the table's free list to it.  check_log_rec()
checks target_attr against the entry size only when lcns_follow is not
zero, and the walk has no end: for an offset that is not a free entry it
reaches the last link (0), reads the table header as the next link and
follows words outside the table.  Mounting a crafted image whose
$LogFile has an OpenNonresidentAttribute record with lcns_follow 0 and
target_attr 0x1c, with fs/ntfs3/fslog.c as in next-20261204:

  BUG: KASAN: use-after-free in log_replay+0x5e27/0x8c30
  Read of size 4 at addr ffff888029650c28 by task hunt10/9490
   alloc_rsttbl_from_idx (fs/ntfs3/fslog.c:1008)
   log_replay (fs/ntfs3/fslog.c:4872)
   ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
   ntfs_fill_super (fs/ntfs3/super.c:1470)

The report repeats as the walk goes on, and ends in a page fault.  On
mainline the same mount never returns; the task spins in the kernel.

Return NULL, which both callers turn into an error, when the offset is
not an entry boundary or the walk reaches the end of the free list.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Needs a crafted image.  Tested with KASAN on d70570cf8003 (fs/ntfs3 as in
mainline c3500c5ef648), and on it with next-20261204's fslog.c.  Before:
mainline's mount never returned in 2 of 2 boots; next's gave the report
above, 1 of 1.  With the patch: 0 of 10 on mainline's fslog.c and 0 of 5
on next's (target_attr 0x1c and 0x1d); the rw mount fails with EINVAL.
target_attr 0x40 (an entry) mounts on every kernel.  Reproducer
available on request.

 fs/ntfs3/fslog.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb5869..bf1f00fb57b7 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -954,6 +954,11 @@ static inline void *alloc_rsttbl_from_idx(struct RESTART_TABLE **tbl, u32 vbo)
 	u32 bytes = bytes_per_rt(rt);
 	u16 esize = le16_to_cpu(rt->size);
 
+	/* vbo comes from the log record: it must be an entry of the table. */
+	if (vbo < sizeof(struct RESTART_TABLE) ||
+	    (vbo - sizeof(struct RESTART_TABLE)) % esize)
+		return NULL;
+
 	/* If the entry is not the table, we will have to extend the table. */
 	if (vbo >= bytes) {
 		/*
@@ -999,7 +1004,9 @@ static inline void *alloc_rsttbl_from_idx(struct RESTART_TABLE **tbl, u32 vbo)
 		u32 last_off = off;
 		__le32 *last_e = e;
 
-		/* Should never run of entries. */
+		/* The entry is neither allocated nor on the free list. */
+		if (!off)
+			return NULL;
 
 		/* Lookup up the next entry the list. */
 		off = le32_to_cpu(*last_e);
-- 
2.34.1

