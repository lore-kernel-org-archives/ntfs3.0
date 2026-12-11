Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998952;
	b=iBxWq9eYBXhWqVO9buGQc80Fcy+QadHrfGsnIg7npL+07S68TN/rC9U1sVd1IT9hYy/m
	 AyzYHz31mXLITOnlp+zqZwalARlP5NlUIHQ3mwjEDcB5XveYY3OOzfJvbNwKH69Q2CHZq
	 BVBLOAaO7ObcQ3k31LKCDxFx9wtJnuBeICP6L4AMNy17o1/GzVWrdxGaOXrkwRnj1NH4V
	 WTA8MUKKkP/ETkh5RXi5x9o9OQpS7H0dfA3DzxFc+li9gkI+jx1W4nIloEVt+LvX9/cVn
	 teLNJxwgXD4e8gwllcXLqYQ2anasOH2YocRdqe3urfVDxUW4sr3D+oNQ9nrRJQx9Bdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ut73UuOMhzy56vsghk0IHra2ZnlNRd9hLloCauOBk5o=;
	b=rNZzySZ/mQsdaq6EO86oZhlSuWgooWNxFGrLNZNhPyWUlC9gWxrmS65b8zyTajDeRc5V
	 A/7iI9itPNWd/tgbSWzRfw4EFByiZjUCbbknIfsrXSroX1my8U+2YhU1xLhIdeS+UYRq5
	 mfLLxGEr1dvVD06OpflFwdAO0g1Vvqo8+nWpVU8nZetVJRGkjWbISwSkWU3whmnb5H1LV
	 Mrcy0NmlCKPcJRgFw6vlltmLiOIjCla6dHWIiduBM/WPSzEK0BsTBPMaSpSAlsDNr/0N0
	 et4R24I6FdBau6sj8M9l0Fhxn/+vlfEuynkSEVPoP7+Y159cRAktPh8UV9MBXUERR/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwWzOcYJ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8B1606A325
	for <ntfs3@lists.linux.dev>; Fri, 11 Dec 2026 14:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8B1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwWzOcYJ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1619066c88.1
        for <ntfs3@lists.linux.dev>; Fri, 11 Dec 2026 06:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998950; x=1797603750; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ut73UuOMhzy56vsghk0IHra2ZnlNRd9hLloCauOBk5o=;
        b=zwWzOcYJmmt+FyAq6axYJ1WfonmZoMBwNuOKHCHqRU5rSE0KAadpR0Ofu4ozG8y8Ly
         nwR6sOXtg/bGiB8n0g9JJHeDup3ee2PE3ke+PqacelBjsP0se+AE6A+5dddRQ9irRtOw
         dk2d8jBgyt3kszpOEuzr8AIE/eeHL+lrZ8OaQSAPFpeSQqcW8zbXnI3gKOOZeFy0bMG2
         v0M4H+lFovwE1ZUGdoOfXpL0oRB91YVdbH17r2Cmxm1/hqrkse+VOBG7p4Aquk2gHuLK
         kQ29sHIvp7pC+7C/1bZehgaRovL8fsESKQVWW14Dtrmbd0HtShFHQOabz/ZfkRBGq5z8
         cJDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998950; x=1797603750;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ut73UuOMhzy56vsghk0IHra2ZnlNRd9hLloCauOBk5o=;
        b=AJ6beEZ3TYcqfRzA+T9f0hxks5Iy6Q3dKB+9WrlpK7c9Q5PWrH2KaXZW/jbr0UZ3h5
         uXlWuHcgmEBcNa12TAwep/9q5W+EaOLpKo5sD/agalGA5lJ77VjCNkJFEHZxn/YBW1l1
         nFH+H+ZCQ9D29GXvyjnDTF+ING2oPQDuISa8vP9t9vFU8OtNRUBhRXrcDHAfHXDe6zk0
         VIAtaG6K6dk407jaxATKvYH/05wgIrrwP5pfbK/fSuwTeYbvKR4ykuq9NV3bAUZ90G4U
         32egyE+BLUQGDwC5+QRZhqCvE/ZJpZqZvbyNY7VDz1JIQd/Vkk0o61W6PQlu29ND0S+Y
         f6bw==
X-Forwarded-Encrypted: i=1; AL+hErEtDrZhZDgILGAPdlvgZ5DD+kNT6JJU58OM2oEFlXjsdE+/PjBX7AJFAjl0mnTmyrqYB4rr4Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/eox6MdQANuMpTcXxlCn8fLKOW0GjnRYIxKuejjsIuxiSp3N6b
	kP1gdEC43Cu6TmPRneap1nfakVHGTUvkfZQQ9seHBuKeSkPltyGDOQXm
X-Gm-Gg: AZFdTZcHJzVhtpXeOBzVzaBiIgGxgxop0MBgXyrpth/ed8Pi93pZRVD+jYdRi4O+nkY
	ej2SZ9ethKHIHrZ/1ET6JSsu/IvZG+h3X65unGL4deKErtIzETyjIt28j6Db2z4JNHeAvb7kGbm
	/LTUEaaJmf/bUy+GvcghAR3P2LGu48elZ6bpOO0yuYplLEt/F7ykFmnk8k3KDb/OyCEanm2YmNQ
	Ty54wM1I2dScMIU/xIebPHX+bzkto99x2+evUTNtL/IpbPRIf3o14nmrsRQ64pAaOczLyJMsYfu
	S59iX0zSVucPf5vUOi2/Q9ezrVw/rab51Hza1fUnfThq+Sn8rHoUYnTLrRnDXT8CDcRnm7fCJss
	AHo5BJBsh+Gg43Lkg8pvYGRkfFVAQMcOmhk9lsaUF0FrodiwVcS3WW/UpQqiXrRZir9J2I44thN
	iKVOiz20ROJ3RN/Apsqf8i0Xscr2GDfSDjWloOaQT+uUrqVNGmq6ZuS9Lh43UNZtsVS1J+jnYYQ
	bfWAJDsBY3vILqnwX++faPP8UAcXgjnOFHZmaKXsj1zEUk41LbUgOYZD4daQG2a92Ys2Nh873Ym
	5Y2IrKZojYI5KvbBYqbH08A1aJIUd/ezxIwiZejkzk0tWHCXKGYWhnR66TDz8h31Y+gVGsW4We3
	PWs+QT5hxvpNGJaRdaZAG0oogwc7y6kycXsFkRzPkwthm
X-Received: by 2002:a05:7023:ce1:20b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1b614c1a7camr2515807c88.0.1796998950410;
        Fri, 11 Dec 2026 06:22:30 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm7324374c88.13.2026.12.11.06.22.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:22:30 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] fs/ntfs3: check the entry size of the on-disk transaction table
Date: Fri, 11 Dec 2026 11:22:25 -0300
Message-Id: <20261211142226.51573-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

log_replay() copies the transaction table from the checkpoint with
kmemdup() after check_rstbl(), which only requires a non-zero entry
size. The analysis pass then treats every entry of that table as a
struct TRANSACTION_ENTRY (0x28 bytes):

	tr = Add2Ptr(trtbl, transact_id);
	...
	tr->prev_lsn = tr->undo_next_lsn = cpu_to_le64(rec_lsn);
	...
	tr->undo_next_lsn = frh->client_undo_next_lsn;

With a table whose entries are smaller than that, e.g. size = 4 with a
single allocated entry (a 28 byte table, kmalloc-32), a log record with
transact_id = 24 passes check_log_rec() and the bytes_per_rt() check, and
these two 8 byte stores land at offsets 0x28 and 0x30 of the 28 byte
copy, i.e. outside the allocation, the second one with a value taken
from the log record. The same applies to the other
updates of tr in the analysis pass. This runs before the read-only check
in log_replay(), so it is reachable even when the volume is mounted
read-only.

Reproduced on b3b75d4f18 with a crafted image (only $LogFile changed)
under KASAN, with both read-only and read-write mounts:

  BUG: KASAN: slab-out-of-bounds in log_replay+0x85f8/0xb0b0
  Write of size 8 at addr fff00000094b7cb0 by task mount/67
   log_replay+0x85f8/0xb0b0
   ntfs_loadlog_and_replay
   ntfs_fill_super
  Allocated by task 67:
   kmemdup_noprof
   log_replay+0x2e08/0xb0b0
  The buggy address is located 20 bytes to the right of
   allocated 28-byte region (kmalloc-32)

With this patch the same image mounts read-only without replay and is
refused read-write, with no KASAN report.

Reject transaction tables whose entry size is smaller than
struct TRANSACTION_ENTRY, as is already done for the dirty page table.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Found and fixed with the help of an AI assistant; I reviewed the analysis, the reproducer and the fix.

 fs/ntfs3/fslog.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb58696..68a43c389ed9b 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4294,8 +4294,12 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	rt = Add2Ptr(lrh, t16);
 	t32 = rec_len - t16;
 
-	/* Now check that this is a valid restart table. */
-	if (!check_rstbl(rt, t32)) {
+	/*
+	 * Now check that this is a valid restart table whose entries are
+	 * large enough to be used as transaction entries.
+	 */
+	if (le16_to_cpu(rt->size) < sizeof(struct TRANSACTION_ENTRY) ||
+	    !check_rstbl(rt, t32)) {
 		err = -EINVAL;
 		goto out;
 	}
-- 
2.39.5 (Apple Git-154)

