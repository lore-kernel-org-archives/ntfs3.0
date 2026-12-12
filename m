Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114191;
	b=3DOycosyzkspiX4UqTnkQfS9eEZUr/PfvfG3+AIsRZ1XkU0kzRa0eLGWgsa41I7fK+xQ
	 LLGxYC4cgt/LkXLOBRVu9WacdwcoAEzZkgolj9TCX0Eh+GMJ7UGUu5jPCrz6/DWAkb0g1
	 UYfhyX22RULzKdOrtY0GGxSHX/WmXw3I0QCl2yJlLZJn6IuXXJbbhdJAk0lXZGXNWCCdG
	 YPBOtv4vCt3Ykj0EdHsoZ9+Dfx3lxgDHYH+Xds/v/Uk0zTEhs3NALOFAt/rr02n5+89HL
	 JofntjCCe7aWHTqNfs9zSBQqH32R+C0RU2PpBAHrogHA3OvwIeSavXiJKPGlVTJn0Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ypRs2aJk0ZBGZmhePpfffdjyJheI/cakYpnGnKdHdMc=;
	b=4w3dk7R//vi/NG6qj1lxVoFC88Nau28ufhpbZUkmAWYNZ88McjpMuEq1UMXDzX3zB8YB
	 MMs9U+aACnrzHVYuG6bVVQd3HLaAj1CkmrTqMUP3X1TfRGV7GnIJcBJqK3L5d5owi7ENw
	 RpIe54Y1N8U6+aE0iOiuFprCZ2GCZuHUkVqgIZPDIfgWi7EXlDdUEvR712KZqSC1/tILm
	 2TyiWprR/GIkpq8XbGhY9bXa4rJvGfbSPgCrJDZh2zkfGnPnz/n1+sBGs55lA7pRZMuAE
	 r4+sMDCqr0+iE2BXqyLxUKZhG9YQOJM1U/b9tGhey9CSH+0bZP2PzROBTNarkE1A5IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xT6lpsTp;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A0D606A325
	for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 22:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A0D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xT6lpsTp
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5365d26ccbdso23158611cf.0
        for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 14:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114189; x=1797718989; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypRs2aJk0ZBGZmhePpfffdjyJheI/cakYpnGnKdHdMc=;
        b=xT6lpsTptvYnPvtEl+Fnv3CjksBTl6Ctk/7dpHViYBA/u22KKHXgrlJrxafz9AIS4h
         42C9fNPVe06FE8AsAtSs+goBc5U/KycVRXgzAwaTD1EKbSqmbPOGK+wO1ov1ykLTg/uO
         IXxUt6fk1fbV8bKWVlxp97OmpnXx1phyvXJtcTQ0MLXO+uiQOtHjGI8X2KKl6dks5Ghr
         QLEUN8eouvLzXYJWhKKhYDhsk91LhGLGIDw/RkE8xOu7GqhmS9j9VcaHIsDLWWTDe7JM
         QDpzFEHOfGmHLeB9lB2D1w4+YWaaSms21U4aOqGedCW3e0B+h72lD++Sku8Se8ZZ8BtN
         M1vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114189; x=1797718989;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypRs2aJk0ZBGZmhePpfffdjyJheI/cakYpnGnKdHdMc=;
        b=Q1jeZElcX4Wat1pkTOU7NTYM8ZVD3VnghWuoFNegOTHzK92QWKraqGDkjuj2M3Gs04
         +8ozHMeGl1IPU0KNQOiQnkmy7KeMebNse69M2dypR4d2mr/jck/aY3M8zRNdIoYusPzA
         nVec2Na/HS8M8IUYdF1DAcvsWDhMPyvReift1ukjvu+omEUTNNaBtf/lZjb3zsqGRyZj
         0RZ5a6bg3RLyKkd3nivBjlgKhManbQ/gAuW/LnWBlSrPFcYOzsTFFTgz2WVAqOdbsEhd
         ZCdAjyzWkBg20y5y0ufTpn0q/zaeSiyh2D+0fK7yygheV8FKCKGzVln6yPtT5GmExr/2
         NR9Q==
X-Forwarded-Encrypted: i=1; AL+hErEEGCG5Wdx3t0uvLA4dITihU14OJk+wiK4XRXX+h3h5aB/213Lc6vc/vjwhxkJzXN6httDwqA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+WZqfmGlhGlsYWNdeargEQegccS3TFKr/kwu/Wyq1VzGDALTAV
	ZJ77fEPU5d6ga6jxUB3TojAvMbPSS+c9pfc1e9X48tFIEV21PJ/YhCd1
X-Gm-Gg: AZFdTZcv2V6VWeE2OrQd+37Wf9KTxnu2icvMSKitxH+UBYo6LFixzfiqa59IdXBRoj2
	QTng4I7Zdlb69T+TVmHlAVn5l3cmio7HBAr2deJ/UgmRV78krHKBemRflAyAT29wR6rxvmEHO6R
	feof20btK5oTEi7CkkUNDKnDFxUt4C6BtPgoJliQVJmzRsM0aB/QLHJSS88ikjwBUuyAvGJYJyM
	5JVyjJ6IhCCKpKz7PkCLwBXy9ZGW9pdaNW9UGW6QgjeK/qGKCEIE8TSbNQ8ymM0/4NkyVooG93B
	+GKlkvJQJ9o2gFGzCnddB/Nt5/nMlIXFV542d+ekzJGj2FPSPF8dd3VftAKMDz3x05I+aXQFGYE
	XcUnaADUp7u/BaUFbLzrSwvLqx3hZAY9+TzKdnZ/kwgbKQfcK+b31R/6eq2KCp3CJ7R2N6PONCS
	sXWKRdMvlNdi3eGlhgPkVuYJmVupfLnweBc5We+k/+YQblF+7A6xyN32tyu9tKh2OQUfASWD3FO
	Zo6K7pPBsPowyqbp0EG7A+9kO3zFfKhNd+Zobe5ub+kiU1Ty4ex27Y4lPdTgQwSS1qmQqTgyvgl
	4QLqUkPjMtOjJHZ3T11M5wm9qDrXcb4Gjg0=
X-Received: by 2002:a05:622a:393:b0:55f:383e:b2bc with SMTP id d75a77b69052e-55f3ba479eemr51191cf.33.1797114189207;
        Sat, 12 Dec 2026 14:23:09 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2a4e19c9sm602591cf.2.2026.12.12.14.23.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 14:23:08 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>,
 <ntfs3@lists.linux.dev>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 1/2] fs/ntfs3: handle i_valid and hole allocation in page_mkwrite
Date: Sat, 12 Dec 2026 17:02:22 -0500
Message-ID: <20261212220222.bd3fc28dedf0a3ed@gmail.com>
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

ntfs_filemap_close() advances ni->i_valid to the VMA end on munmap()
without zeroing on disk, exposing stale blocks after post-mmap growth,
while PROT_READ mappings upgraded via mprotect(PROT_WRITE) stay on
generic_file_vm_ops and lose writes past ni->i_valid or leave sparse
holes unallocated.  Drop ntfs_filemap_close(), the eager mmap_prepare
loop, and ntfs_zero_tail() (superseded once each faulting folio zeroes
and advances i_valid and post-EOF tail bytes are cleared before growth),
handle hole allocation and i_valid extension in ntfs_page_mkwrite(), and
pre-extend i_valid in ntfs_file_write_iter() only while writably mapped
(extending the existing mmap -EAGAIN check to shared VMA_MAYWRITE
mappings when i_valid < i_size and a writer holds inode_lock).

Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Applies on top of Mostafa Amin's v2:
<20261203-fix-krn-ntfs3-inline-read-v2-1-01ffbc2999b5@windriver.com>
Tested on 512 B/4 KiB/64 KiB volumes with KASAN+lockdep (W=1 clean).
A minimal reproducer is available privately to maintainers on request.
 fs/ntfs3/file.c | 225 ++++++++++++++++++++++++++++++++++--------------
 1 file changed, 159 insertions(+), 66 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 74e34e750..1eea63c77 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -16,6 +16,7 @@
 #include <linux/fileattr.h>
 #include <linux/filelock.h>
 #include <linux/iomap.h>
+#include <linux/rmap.h>
 
 #include "debug.h"
 #include "ntfs.h"
@@ -328,55 +329,155 @@ static int ntfs_extend_initialized_size(struct file *file,
 		return err;
 	}
 
+	if (ni->i_valid < new_valid) {
+		ni->i_valid = new_valid;
+		mark_inode_dirty(inode);
+	}
+
 	return 0;
 }
 
-/* Zero pagecache after 'from'. */
-static void ntfs_zero_tail(struct address_space *mapping, loff_t from)
+/*
+ * Revoke writable PTEs and zero post-EOF data in the old-EOF tail folio before
+ * growing i_size; pagecache_isize_extended() skips this when bsize >= PAGE_SIZE.
+ */
+static void ntfs_pagecache_extend(struct inode *inode, loff_t from, loff_t to)
 {
-	struct folio_batch fbatch;
-	pgoff_t index = from >> PAGE_SHIFT;
-	unsigned nr, i;
+	struct folio *folio;
 
-	folio_batch_init(&fbatch);
+	if (from >= to || !(from & (PAGE_SIZE - 1)))
+		return;
 
-	nr = filemap_get_folios(mapping, &index, -1, &fbatch);
+	folio = filemap_lock_folio(inode->i_mapping, from >> PAGE_SHIFT);
+	if (IS_ERR(folio))
+		return;
 
-	for (i = 0; i < nr; i++) {
-		struct folio *folio = fbatch.folios[i];
-		u32 st = folio_pos(folio) < from ?
-				 offset_in_folio(folio, from) :
-				 0;
+	if (folio_mkclean(folio))
+		folio_mark_dirty(folio);
 
-		folio_lock(folio);
-		folio_zero_segment(folio, st, folio_size(folio));
+	if (folio_test_uptodate(folio))
+		folio_zero_segment(folio, offset_in_folio(folio, from),
+				   folio_size(folio));
 
-		folio_unlock(folio);
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
+static bool ntfs_range_has_hole(struct ntfs_inode *ni, loff_t pos, loff_t end)
+{
+	struct ntfs_sb_info *sbi = ni->mi.sbi;
+	CLST vcn = pos >> sbi->cluster_bits;
+	CLST end_vcn = bytes_to_cluster(sbi, end);
+	CLST lcn, len;
+	bool hole = false;
+
+	if (is_resident(ni) || !is_sparsed(ni))
+		return false;
+
+	down_read(&ni->file.run_lock);
+	while (vcn < end_vcn) {
+		if (!run_lookup_entry(&ni->file.run, vcn, &lcn, &len, NULL) ||
+		    lcn == SPARSE_LCN) {
+			hole = true;
+			break;
+		}
+		vcn += len;
 	}
-	folio_batch_release(&fbatch);
+	up_read(&ni->file.run_lock);
+
+	return hole;
 }
 
-static void ntfs_filemap_close(struct vm_area_struct *vma)
+static int ntfs_mkwrite_prepare(struct file *file, struct ntfs_inode *ni,
+				loff_t pos, loff_t end)
 {
-	struct inode *inode = file_inode(vma->vm_file);
+	int err;
+
+	if (!is_resident(ni) && is_sparsed(ni)) {
+		struct ntfs_sb_info *sbi = ni->mi.sbi;
+		CLST vcn = pos >> sbi->cluster_bits;
+		CLST end_vcn = bytes_to_cluster(sbi, end);
+		CLST lcn, len;
+		bool new;
+
+		for (; vcn < end_vcn; vcn += len) {
+			err = attr_data_get_block(ni, vcn, end_vcn - vcn,
+						  &lcn, &len, &new, true,
+						  NULL, true);
+			if (err)
+				return err;
+			if (!len)
+				return -EIO;
+		}
+	}
+
+	return ntfs_extend_initialized_size(file, ni, end);
+}
+
+static vm_fault_t ntfs_page_mkwrite(struct vm_fault *vmf)
+{
+	struct file *file = vmf->vma->vm_file;
+	struct inode *inode = file_inode(file);
+	struct address_space *mapping = inode->i_mapping;
 	struct ntfs_inode *ni = ntfs_i(inode);
-	u64 i_size = i_size_read(inode);
-	u64 from = (u64)vma->vm_pgoff << PAGE_SHIFT;
-	u64 to = min(i_size, from + vma->vm_end - vma->vm_start);
+	struct folio *folio = page_folio(vmf->page);
+	loff_t pos, isize, end;
+	vm_fault_t ret = VM_FAULT_LOCKED;
+	bool excl = false;
+	int err;
 
-	if (ni->i_valid < to) {
-		ni->i_valid = to;
-		mark_inode_dirty(inode);
+	if (unlikely(is_bad_ni(ni) || ntfs3_forced_shutdown(inode->i_sb)))
+		return VM_FAULT_SIGBUS;
+
+	sb_start_pagefault(inode->i_sb);
+	file_update_time(file);
+
+	filemap_invalidate_lock_shared(mapping);
+	isize = i_size_read(inode);
+	pos = round_down((loff_t)vmf->pgoff << PAGE_SHIFT, folio_size(folio));
+	if (pos < isize) {
+		end = min_t(loff_t, pos + folio_size(folio), isize);
+		if (READ_ONCE(ni->i_valid) < end ||
+		    ntfs_range_has_hole(ni, pos, end)) {
+			filemap_invalidate_unlock_shared(mapping);
+			filemap_invalidate_lock(mapping);
+			excl = true;
+			isize = i_size_read(inode);
+			if (pos < isize) {
+				end = min_t(loff_t, pos + folio_size(folio),
+					    isize);
+				err = ntfs_mkwrite_prepare(file, ni, pos, end);
+				if (err) {
+					ret = vmf_fs_error(err);
+					goto out;
+				}
+			}
+		}
+	}
+
+	folio_lock(folio);
+	if (folio->mapping != mapping ||
+	    folio_mkwrite_check_truncate(folio, inode) < 0) {
+		folio_unlock(folio);
+		ret = VM_FAULT_NOPAGE;
+		goto out;
 	}
-	ntfs_zero_tail(inode->i_mapping, ni->i_valid);
+	folio_mark_dirty(folio);
+	folio_wait_stable(folio);
+out:
+	if (excl)
+		filemap_invalidate_unlock(mapping);
+	else
+		filemap_invalidate_unlock_shared(mapping);
+	sb_end_pagefault(inode->i_sb);
+	return ret;
 }
 
 /* Copy of generic_file_vm_ops. */
 static const struct vm_operations_struct ntfs_file_vm_ops = {
-	.close = ntfs_filemap_close,
 	.fault = filemap_fault,
 	.map_pages = filemap_map_pages,
-	.page_mkwrite = filemap_page_mkwrite,
+	.page_mkwrite = ntfs_page_mkwrite,
 };
 
 /*
@@ -417,44 +518,21 @@ static int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 		file->f_ra.ra_pages = 0;
 	}
 
-	if (rw) {
-		u64 from = (u64)desc->pgoff << PAGE_SHIFT;
-		u64 to = min_t(u64, i_size_read(inode),
-			       from + vma_desc_size(desc));
-
-		if (is_sparsed(ni)) {
-			/* Allocate clusters for rw map. */
-			struct ntfs_sb_info *sbi = inode->i_sb->s_fs_info;
-			CLST lcn, len;
-			CLST vcn = from >> sbi->cluster_bits;
-			CLST end = bytes_to_cluster(sbi, to);
-			bool new;
-
-			for (; vcn < end; vcn += len) {
-				err = attr_data_get_block(ni, vcn, 1, &lcn,
-							  &len, &new, true,
-							  NULL, false);
-				if (err)
-					goto out;
-			}
-		}
-
-		if (ni->i_valid < to) {
-			if (!inode_trylock(inode)) {
-				err = -EAGAIN;
-				goto out;
-			}
-			err = ntfs_extend_initialized_size(file, ni, to);
-			inode_unlock(inode);
-			if (err)
-				goto out;
+	if (vma_desc_test_all(desc, VMA_SHARED_BIT, VMA_MAYWRITE_BIT)) {
+		/*
+		 * Pair with smp_mb() + mapping_writably_mapped() in
+		 * ntfs_file_write_iter() during unmapped extending writes.
+		 */
+		if (READ_ONCE(ni->i_valid) < i_size_read(inode)) {
+			if (!inode_trylock_shared(inode))
+				return -EAGAIN;
+			inode_unlock_shared(inode);
 		}
 	}
 
 	err = generic_file_mmap_prepare(desc);
-	if (!err && rw)
+	if (!err && vma_desc_test_all(desc, VMA_SHARED_BIT, VMA_MAYWRITE_BIT))
 		desc->vm_ops = &ntfs_file_vm_ops;
-out:
 	return err;
 }
 
@@ -667,6 +745,10 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 			goto out;
 
 		if (new_size > i_size) {
+			if (!(mode & FALLOC_FL_KEEP_SIZE)) {
+				truncate_pagecache(inode, i_size);
+				ntfs_pagecache_extend(inode, i_size, new_size);
+			}
 			/*
 			 * Allocate clusters, do not change 'valid' size.
 			 */
@@ -757,10 +839,8 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		if (newsize != oldsize) {
 			if (newsize > oldsize) {
 				truncate_pagecache(inode, oldsize);
+				ntfs_pagecache_extend(inode, oldsize, newsize);
 				err = ntfs_set_size(inode, newsize);
-				if (!err)
-					pagecache_isize_extended(inode, oldsize,
-								 i_size_read(inode));
 			} else {
 				truncate_setsize(inode, newsize);
 				err = ntfs_set_size(inode, newsize);
@@ -1272,7 +1352,7 @@ static ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	struct file *file = iocb->ki_filp;
 	struct inode *inode = file_inode(file);
 	struct ntfs_inode *ni = ntfs_i(inode);
-	loff_t vbo, endbyte;
+	loff_t vbo, endbyte, target;
 	ssize_t ret, err;
 
 	trace_ntfs3_file_write_iter(iocb, from);
@@ -1322,6 +1402,7 @@ static ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		 * Sparse/Compressed: increase file size. No space allocated.
 		 */
 		filemap_invalidate_lock(inode->i_mapping);
+		ntfs_pagecache_extend(inode, inode->i_size, endbyte);
 		ret = ntfs_set_size(inode, endbyte);
 		filemap_invalidate_unlock(inode->i_mapping);
 		if (ret)
@@ -1333,8 +1414,20 @@ static ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		goto out;
 	}
 
-	if (vbo > ni->i_valid) {
-		ret = ntfs_extend_initialized_size(file, ni, vbo);
+	/* Pair with mapping_map_writable() + inode_trylock_shared(). */
+	smp_mb();
+	target = mapping_writably_mapped(inode->i_mapping) ? endbyte : vbo;
+	if (target > READ_ONCE(ni->i_valid)) {
+		loff_t valid_end;
+
+		if (iocb->ki_flags & IOCB_NOWAIT) {
+			ret = -EAGAIN;
+			goto out;
+		}
+		filemap_invalidate_lock(inode->i_mapping);
+		valid_end = min_t(loff_t, target, i_size_read(inode));
+		ret = ntfs_extend_initialized_size(file, ni, valid_end);
+		filemap_invalidate_unlock(inode->i_mapping);
 		if (ret)
 			goto out;
 	}
-- 
2.53.0
