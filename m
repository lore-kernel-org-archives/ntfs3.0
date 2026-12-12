Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114202;
	b=0Aspf7hr3xMY7eyP8bdDompPgYNdgFZ9N9dWTx/iIQ5893i/gY2oWwC2Ub23Z6JweQC0
	 H9+Cl8LGa7ZPWZJirCOQWMi9kYSSxCv0cQNXFkrPQXMVuB/jKAqokEDjCiEqrFHTFWJiE
	 f3A5lCITyTN4rj48LpIFd2UNAtlYgRdjQjN8BhbdV1FFVuOzEaIqs/GPLpkelrcyeTQrr
	 DFj1hs2BzOA90kr0I1Uq2G0l+ZD3Ux15Fo2t6/KnhGstE1I7ue7yUUY+i6150CKsKSlG6
	 7VFwkvau26uSRa01wWqQTYV0ZdppslHzlA94jUPVTpXk0JbOeQOI2pmdVMJDG0165DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1sgPEeTx+yjDKn8QGZYK0jCHwPTLSVDw7P26bu+480U=;
	b=n3FfKy3b05Wedi0TBGN36A0FPV2SWaV2eeE0pxUDcVhEPwxCNzCBfLqAxK9M/4n/AeEF
	 BfVKHtgx7qoGbqnzy5VZ0SrMgx0AmC/0Q/cKxzrmY1TQmSFYQ5ZvWv3E+GbMX3BiRQdA8
	 p3hHcBil8oaaMyxpBKLAQHMyJm25Wl64q4Zku+daGfyQYcpvkKra6UFyuGYbGaphBftcf
	 1afR/qHzr8Mus2GkNwa6UE170RTQ5aR3+0nVTrnPu4wF5G24OlyMuDqFziKGFMajOwA/4
	 ER+d98OAk+xpTxwvTr+ROnMimhS6bNW8XjuuhjmMK2vPTNENbYNx+3JVQlJszujaTkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbyGCo2z;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F148E606A31A
	for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 22:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F148E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbyGCo2z
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d4d38913so22711536d6.1
        for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 14:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114201; x=1797719001; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1sgPEeTx+yjDKn8QGZYK0jCHwPTLSVDw7P26bu+480U=;
        b=dbyGCo2zhS4gL2cDuWOasKclupXk4e8M0PvHSCG8noGnRAJf+gT3ZRG8wmUshtJpuX
         WaZgEkuQmuQL7mzx9wvanLKfF0t5spOjKOd0Zkb9kCH7W8XLH2rNTY5stx/WIzI7HODw
         Ri+yNfKKExH70qLM1fGhaEZz3Et3FPczPVy/R8O5A38UVzvqE6L/3gx57UAyJ1qOj/R7
         DmK5LHWwWAUvmoMC5HkrNMqZInVjeQoWEQ3T5uC1PGhI+PHgCvMRCXwk3mPqrt9sIzfm
         qp7zKj4Eqm0e0XuS50C5v1N1cU/MYowcLUSorW3EieaQin2KwbAis1y3CYcOduaBPxIu
         8mAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114201; x=1797719001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sgPEeTx+yjDKn8QGZYK0jCHwPTLSVDw7P26bu+480U=;
        b=uZqZT8xQdFyIU4NJoXx08KmGXiroGSYWG1ca+AWiRf6GJTFLnfiWcrtZb1VtbZ4XBE
         J1rmpIpDmE7dBSD3NL4fS+jiF/QzYE8jm4b4/2Dbkl54EoNdHo4LxsHbNijH4pe+0p4t
         DJvU1Cmey8Yx2nhb3oqURkCOYM/4N0nLPT4M4L4/+XX6eb7ZmhlZsF/gEyRHv7d2zbAE
         +tRdvzW5us30vzrm7YxeKU5Wkuu8SlMwRqgfGbK+D1InQGnlBJpFkSnTcUZ8W2eUH+vj
         0n/MxrIJmHcFMpkDLMegy/iR28fyOe11p5u8MYYFHTqMKYRwchjaPyMU3gvSjqLz1SXA
         wuwA==
X-Forwarded-Encrypted: i=1; AL+hErEt3WNDAOTqEnX8yYt6zwqUkvIQ6eZt/Sbi0x35+Gn3mvlXaYCBP9IAglz9XF3Cjc/J9X5psg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8aT1BDGRyYq2j8dtCagdW/4S5wSJtUjzag5l4fhmfeFTjJX4jY
	zI5cQHjtGndTwpVr9w3WfN0oTTh8AKNjndunp4+P3cFbgJjcvp0rWCJs
X-Gm-Gg: AZFdTZen5ng6z7JN50zNNr62oUIU7/kL0SlaJG0H3kHH1G0YltMzDTv6pnE8CVZPJzD
	hg/Jen0jE8yW1mOkLh2OVd/MDwy1NM7Lhz3pZkjmwM9F97VI4GpFth643IrwQH9Cnj1WsxjFZSM
	33NJEaId0GHGDLsE3NIpUuM+6k3D48/vlMaSS/Zxx05Vm4cGlYmIESC2vgso9eabQFlSRHPyivM
	ly8zo3/gyYN38ZLbujcqwkvofHiNffLobFIHX2LxWxJE4/RS3rOGq924KrilsZoefvnwIiBZHSx
	VGpk68kQJxeh5AfJqBVjMTSDl42TLh7xovq9zyFGU7B3FiPXWADa7XcaK6ZCmjd1gNIvhB2K/4g
	5EWcOC8vzJtYf3G905e+VKNy7os/zdWEuM+B+j3piXfK5XxvqF7os5awj9g6nCT6y2FgNI390dO
	4uxiUb3xSaulUZX94eICpxffUrshAys2Fu1DBw+K0nqzrolRUEsfIm3dh+newzmdWvDfYCIplKR
	kdrX+9sBWSuA/G6Jght5Z+WQk8yE7R2tjteLUc3iU953xvCVzqtlazCYOee5lRVAkgkmhNrGu6c
	xAmfpaOhlylomH/0iepP8tlH6rwjHOlSWiZUNySeeQ2qjkYKwqcz4ZXh
X-Received: by 2002:a05:620a:1a21:b0:949:8bd1:15d with SMTP id af79cd13be357-94b0037ecbcmr397534385a.26.1797114201010;
        Sat, 12 Dec 2026 14:23:21 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2e4c00b6sm3672185a.28.2026.12.12.14.23.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 14:23:20 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>,
 <ntfs3@lists.linux.dev>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 2/2] fs/ntfs3: reject shared write faults on compressed files in page_mkwrite
Date: Sat, 12 Dec 2026 17:02:33 -0500
Message-ID: <20261212220233.775546726d9332b0@gmail.com>
In-Reply-To: <20261212220135.fadc1909921cf95e@gmail.com>
References: <20261212220135.fadc1909921cf95e@gmail.com>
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

ntfs_file_mmap_prepare() rejects direct PROT_WRITE mappings of compressed
files with -EOPNOTSUPP, but a MAP_SHARED PROT_READ mapping on an O_RDWR
descriptor (or one mapped before setting FILE_ATTRIBUTE_COMPRESSED on an
empty file) keeps VMA_MAYWRITE_BIT, allowing mprotect(PROT_WRITE) to dirty
compressed folios and corrupt the file on writeback.  Reject compressed
files in ntfs_page_mkwrite() (re-checked under mapping->invalidate_lock)
with VM_FAULT_SIGBUS and -EOPNOTSUPP in ntfs_mkwrite_prepare(), leaving
VMA_MAYWRITE_BIT intact for mmap_validate().

Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Alternative to Abdifatah Suruur's patch flagged by syzbot CI:
<20261118132710.29751-1-suruurism@gmail.com>
Tested on compressed 512 B/4 KiB volumes with KASAN+lockdep (W=1 clean).
A minimal reproducer is available privately to maintainers on request.
 fs/ntfs3/file.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 1eea63c77..55f2c9ca4 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -393,6 +393,9 @@ static int ntfs_mkwrite_prepare(struct file *file, struct ntfs_inode *ni,
 {
 	int err;
 
+	if (unlikely(is_compressed(ni)))
+		return -EOPNOTSUPP;
+
 	if (!is_resident(ni) && is_sparsed(ni)) {
 		struct ntfs_sb_info *sbi = ni->mi.sbi;
 		CLST vcn = pos >> sbi->cluster_bits;
@@ -426,13 +429,18 @@ static vm_fault_t ntfs_page_mkwrite(struct vm_fault *vmf)
 	bool excl = false;
 	int err;
 
-	if (unlikely(is_bad_ni(ni) || ntfs3_forced_shutdown(inode->i_sb)))
+	if (unlikely(is_bad_ni(ni) || ntfs3_forced_shutdown(inode->i_sb) ||
+		     is_compressed(ni)))
 		return VM_FAULT_SIGBUS;
 
 	sb_start_pagefault(inode->i_sb);
 	file_update_time(file);
 
 	filemap_invalidate_lock_shared(mapping);
+	if (unlikely(is_compressed(ni))) {
+		ret = VM_FAULT_SIGBUS;
+		goto out;
+	}
 	isize = i_size_read(inode);
 	pos = round_down((loff_t)vmf->pgoff << PAGE_SHIFT, folio_size(folio));
 	if (pos < isize) {
-- 
2.53.0
