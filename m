Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993523;
	b=vBT00Gy0XvPskirMYnv/N35FH+Tg7H12vB2H65q2COPSt/bgBc3eodyBssg2MnEa+VnZ
	 6uoTnDLAi2jljez/ikx7vh08E679a4rd9wIJ82ArAKuu3nWcN2YO+7T+wSLwGSfbD8TAh
	 g1k7KblwOouhGIoY+KYjsZ7lH8Qjm2CsrSSM0Hwtx1bktZFXCz9OERZpEMgZm26JL3iM7
	 rdPpGCBvrvagM4q+h0ZJsNdhLgLBBBBB1xoj3HDrdNhopg1bb0VQXCjdfSiOrZycDHZHp
	 dhH8aZM9jDTXnajT3H92Zw2Q7zKtHaAd6RiD97kQ+SZnKn46tY3V6lU9mJIAeElisCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D0jZXP557l5GImrc57MzQbdlEFNrMtSBu2liOURPD4E=;
	b=UrLrH6aI7HowtAbeS994PXncktCUSyN+5EdHj7SWgLWe4xIRc6QCWIn/3bvk/b2BuKn4
	 nsa6KIYjesNvKtmGTy7RkHHrfi9Roi5NlQfailurqiokUElzViqS4ViDmRVfq4xtriZ7I
	 S9E4FPTiZAWCZYILmSUqdgIGci99SGZrCJiEjtgLecwTYjW9tE2QWywHnfq09sLmLjll1
	 ZT3VbrpZWmeq/oRrWX9wxEaZLjEwmNCDzH2iDh/nLH4UGho4YXDONceCEkWGckkcCjlmZ
	 FQONi94SrHmZW8mYLnwAIhcBA9Dflje4uT3jIJ88EHvZeE0kuPr1ZapTSnBt74S7rNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPCKn+IA;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E58606A31A
	for <ntfs3@lists.linux.dev>; Fri, 11 Dec 2026 12:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPCKn+IA
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385d8a00598so1194661eec.1
        for <ntfs3@lists.linux.dev>; Fri, 11 Dec 2026 04:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993523; x=1797598323; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0jZXP557l5GImrc57MzQbdlEFNrMtSBu2liOURPD4E=;
        b=SPCKn+IA+HqL8ydzdyajUPIlARVR+AzvtUk1oxEU04mV6NGgVeuzIrJkC/qfjGItVR
         sbZ/Wrk8i8asJ7ADnvmC+06i8zRNpbtNNUIvNmpOVcVAOHpM98S863gy+UaflQyzbkb0
         PWJC+1l7miGC883/VZDjyqZvw5aojW89Em3/8NmhMqEoMRZYrWWZaqS4Ki6xI7+9oHhJ
         yBJclpfQCqB+HvJyQY9MtVZh7LrQFt51aCP5VJxH/JhIrCZpQRwz0yXo9BEL7Yk6b3WD
         LwSRHJQc5hsTRQEThCpPDvULU73L8BlGCXKM7H8WjJdFeLaYBJomBf53Bb6SAZIWzRRO
         hRNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993523; x=1797598323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0jZXP557l5GImrc57MzQbdlEFNrMtSBu2liOURPD4E=;
        b=YZtKugZjOpp/yEzWnwX/P/tq1lwW4gxFizqKjGc5/pkN6cD2IPT26HuKfOXQxmfrQ2
         6umn5eiDXKsIc5UmrfY1dlWEWeHDu5zcO8Mr/Vchg0nulnmK0O9qD0AohdFDzM2uY98H
         PXQk7lh4lavsyXsOYT3iO9SMTHbdUvOOUQD0n2Azz0pLDJOEsaqWeWuKlJqABm3TEk43
         pmVMh074ra1xIcZuwX2fP5RCeXIsxeWoPrT8ii3YvAinrOnXHK5SVfA4T8+4zOgxmopN
         txce6fcg4kGg+AjoKRx6hms409U0Vp98HnGXow75NG3K8u0Pq/Sq7MdlCozZdXHfr6f+
         46bQ==
X-Forwarded-Encrypted: i=1; AL+hErFiIEVGCwps87yUYOC6vnavCHPdoWVT+f+GLrcPdj99bPyfn4s4fqoiS8w0DHPmxnjwPA6FGA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG8SMbNtCnYf6s9zDQDe/SzXEWbqUWnSSInRZPMphosmro8pV0O
	9McmHTSboOsvi+wBiyFvJQ07z430Ep6//Ohi/HtuS4QmqjcAdiwwX/Nh
X-Gm-Gg: AZFdTZd3rgfxjwlJS/y/hHJie3M3LfH+MjuynIDaig2btjJmRkc4HfwPl8L7tZ/5ewG
	mcminNZKAvpoIzlO1QEPKSvW5g+uR+jmzffNRmSbnZSV2JIkv1txjBYiRv/4ReBWDY5nf90IS1l
	URl6/q3hUEprDvCy1MjYvzMOG6hl0TDdccsO4+d+mNbZMA3fihJP5XmKPS/QKADxLH8J4xeOcAG
	k73E6depKTpvLVfB2s6FcM57Ta9EV5uhqLm9qstt7s4a94qAssBavwrV8J0QX4lu08OXt2LdifP
	ygyhpYEnZlqGPbIyiTMGcF8iM3uR9lWzexUyuwRgqL1vyOkdpEjSXTqPldAzCe58kfxmeNnJzvL
	oXBWg5yLzDQmVTrnguljbcdzmp7I1cs2v+VNFwAXaryH9/oqEvTtEJCuRDyRh0hssGSkNm+dHmd
	Z1KxavBWQs1VCXOzhoeeDhBaEUD+ab3HpdkGgAHo8wen+obyphM7Yum1BSkbuFSH61mKDSOhqLR
	TCeEfB/06YLmnCgHK+emIBvzzFeA3sUKZ3jQ1tIhRWth48uHUdQWraBfCucnVhnAOaFSg9sRVyE
	aDhTnMPsKWyX+fPijJmpY4UvMVmplkAskOJqIytCn0t++d6YYskgr/APdZ3pVJIXdowBHaJF2xn
	a0Ug4BmMAY4+cd/QJcZPoOUI=
X-Received: by 2002:a05:7300:a888:b0:389:b54f:f1d6 with SMTP id 5a478bee46e88-389e36bbdfemr2637015eec.39.1796993522382;
        Fri, 11 Dec 2026 04:52:02 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef63dsm6073406c88.3.2026.12.11.04.52.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 04:52:02 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fs/ntfs3: reject ATTR_END as the target of attribute updates in log replay
Date: Fri, 11 Dec 2026 09:51:58 -0300
Message-Id: <20261211125158.13961-1-joasantonio108@gmail.com>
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

check_if_attr() walks the attributes of the MFT record up to
lrh->record_off and returns true when the walk lands exactly on it. The
walk stops at ATTR_END, so a record_off that points at the end marker is
accepted too. That is intended for CreateAttribute, which appends a new
attribute there, and DeleteAttribute was already taught to bound it in
commit 408216b66afd ("fs/ntfs3: bound DeleteAttribute asize against
rec->used in do_action").

The other users of check_if_attr() treat the bytes at
record_off as an existing attribute, although check_file_record() never
validated anything past the END marker:

 - UpdateResidentValue takes asize from attr->size and, when redo_len ==
   undo_len, only checks aoff + dlen <= asize before
   memmove(attr + aoff, data, dlen). With END near the end of the record
   and an arbitrary value in the 4 bytes after it, this writes up to 64K
   of log data at an attacker-chosen offset past the record buffer
   (kmalloc(record_size)).
 - UpdateMappingPairs reads attr->size and moves record contents with
   lengths derived from it; it even reads attr before calling
   check_if_attr().
 - SetNewAttributeSizes writes the nres size fields of the "attribute",
   past the end of the record when END is close to it.

For example, a 1K record with attr_off = 0x3e8 pointing at ATTR_END,
used = 0x3f0, 0xfffffff8 at 0x3ec, and an UpdateResidentValue log record
with record_off = 0x3e8, attr_off = 0x18 and redo_len = undo_len = 0x200
writes 512 bytes from the log directly after the record buffer while the
volume is mounted read-write and the log is replayed.

Reproduced on b3b75d4f18 with a crafted image (record 15 changed as above,
$LogFile with one such record) mounted read-write under KASAN:

  BUG: KASAN: slab-out-of-bounds in do_action.isra.0+0x2b20/0x7304
  Write of size 512 at addr fff0000007e75c00 by task mount/67
   memmove+0x58/0x9c
   do_action.isra.0+0x2b20/0x7304
   log_replay+0x6a44/0xb0b0
   ntfs_loadlog_and_replay+0x34c/0x448
   ntfs_fill_super+0x1798/0x35ac
  The buggy address is located 0 bytes to the right of
   allocated 1024-byte region [fff0000007e75800, fff0000007e75c00)

With this patch the same image is rejected and the volume is marked dirty.

Add check_if_attr_exist(), which additionally refuses the END marker,
and use it for the operations that update an existing attribute. Do the
check in UpdateMappingPairs before the attribute is read.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---
 fs/ntfs3/fslog.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb58696..31519be85ffe0 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -2920,6 +2920,20 @@ static inline bool check_if_attr(const struct MFT_REC *rec,
 	return o == ro;
 }
 
+/*
+ * check_if_attr() also accepts a record_off that points at the ATTR_END
+ * marker, which is how CreateAttribute appends.  Operations that modify an
+ * existing attribute must not accept that: the bytes after the marker are
+ * not an attribute and check_attr() never validated them.
+ */
+static inline bool check_if_attr_exist(const struct MFT_REC *rec,
+				       const struct LOG_REC_HDR *lrh)
+{
+	const struct ATTRIB *attr = Add2Ptr(rec, le16_to_cpu(lrh->record_off));
+
+	return check_if_attr(rec, lrh) && attr->type != ATTR_END;
+}
+
 static inline bool check_if_index_root(const struct MFT_REC *rec,
 				       const struct LOG_REC_HDR *lrh)
 {
@@ -3378,7 +3392,7 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 	case UpdateResidentValue:
 		nsize = aoff + dlen;
 
-		if (!check_if_attr(rec, lrh))
+		if (!check_if_attr_exist(rec, lrh))
 			goto dirty_vol;
 
 		asize = le32_to_cpu(attr->size);
@@ -3431,11 +3445,14 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 		break;
 
 	case UpdateMappingPairs:
+		if (!check_if_attr_exist(rec, lrh))
+			goto dirty_vol;
+
 		nsize = aoff + dlen;
 		asize = le32_to_cpu(attr->size);
 		used = le32_to_cpu(rec->used);
 
-		if (!check_if_attr(rec, lrh) || !attr->non_res ||
+		if (!attr->non_res ||
 		    aoff < le16_to_cpu(attr->nres.run_off) || aoff > asize ||
 		    (nsize > asize &&
 		     ALIGN(nsize, 8) - asize > record_size - used)) {
@@ -3468,7 +3485,7 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 
 	case SetNewAttributeSizes:
 		new_sz = data;
-		if (!check_if_attr(rec, lrh) || !attr->non_res)
+		if (!check_if_attr_exist(rec, lrh) || !attr->non_res)
 			goto dirty_vol;
 
 		attr->nres.alloc_size = new_sz->alloc_size;
-- 
2.39.5 (Apple Git-154)

