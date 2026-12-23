Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024319;
	b=kC7RuG414My1sPkaKeP8BjJEc5S17m4rkb4PLkiFMYxNImqWrHXhyg4oGre2wj8B0EMc
	 r8sAgaGro+4FYoYSB/Z5xhJbSfEWm+uYIQaIHGXcLTgd/T02YStzv4UDlN0NSgnsRS1+V
	 1rJHBmDtIdA+6ZrbI5QNrO/96UIIcvS/PstkuTSjDaEjmRSxYwbr5xUO0lTp0CaVCpyyj
	 9wu8N67ZXzY/WNlLU/pMi6JTAFwwX0CUjHLRdQ9/FRB+eQ2zV/TQ4RK4KLuI0RA+ED5uJ
	 x/67I65LH4azxKJqO5Ie2zIm+8EVKuzTCAzJIh0YUKpstrY1Y41+oFssIiy+txtX5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6w5ugSgzdCdO4sYTgleb4l59DZx1QTmne3zwvp+kRWU=;
	b=mhbK4206IdmMzDCJXfDFRZs6mcCa6P7gpNqhJPrsldkSfk9T10s21KBjU+U6yzjgtbWk
	 BVDwAT7mC60TmoF0QUR0cszbNFFjOJtvZ3a/LJOCxVsl8Gy4QFqibjJiS8Lw4ziyMUpUT
	 h7mnJu+tBYHOvaV2YCfVRw7IhyE/pqrfV9vYauU6gFF66P/Rho99SUymT6N1XMFam+b6p
	 wJxc0X9CmX9oeynyoqKSGrkj+G12i/Rz+Txhcl19YOblBZTDlLBaCg2EVpfh+aKJkVpd/
	 pZEeQgChKad+WHo7FHD+nrjAFCKOmfwuwekXwYd6B2Zof936FyUJo7mK1rXGgpF/UXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHzayRvr;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B18A606A337
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 11:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B18A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHzayRvr
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c649bfee7so126792985a.0
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 03:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024317; x=1798629117; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6w5ugSgzdCdO4sYTgleb4l59DZx1QTmne3zwvp+kRWU=;
        b=DHzayRvrVkxrq5cjWI/EXsJJ+IhV2yFmziTsJ1M59VdM/+Wx53wSB6yUWOkYzSnLie
         EgIApHjJNeZf3qQtSVzxOsDKa9Bsf9aZDNvlgEAO3+hj2ufoZaPEy/YgzOwTcIUDg9Nr
         OZF8+mZltAe6zIXFXNRpq+xO/77ihuJ8WJRvOIUDudNZG9vj2ExgfP6knZOJDv0qHZTp
         4m8sPRMSMJWzf5Bp/bXtPuugVu65J7SIwHG/FaDmyAAH4wBPRBdP2Su/MmweXJNhSJOX
         gIGqXYzbKeQG9hHmsIZRbkFIDmvvck6l9SPWscMpT1OY9TIY524pxFzrMB+gJ9y24yzB
         uPYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024317; x=1798629117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6w5ugSgzdCdO4sYTgleb4l59DZx1QTmne3zwvp+kRWU=;
        b=fBg23e285zbxMofuUhxIax4RYHEBhlyaPfrUR3QLYWHk/sV5tGegBFW0TFTiUbjd7m
         32iFhwbmaO+HaCQFMsJ5G4rTPlLkYO93OHbtsopEfDkQfNxS9lK50xVYduLvsT5dmYic
         4p1cQ7N49OIoCsmScnMM9HAx4+OpoFx1p+gpwn62G/gLLyNBNw4kfdMVWcWWmps0LGGB
         za5Xh6FUxZaxbAiuZuPVV+ZH3vaXbp9Z4punU5InORPKP3RF/bog682D2ckeuZmglZgm
         qpyQV5RbZQOYLMnIdwEaEj0+dTQnyYwC8nwHhuI8kOuKZNOX7X4C7R3RqSPyfV+jt/u+
         fFwQ==
X-Gm-Message-State: AB4q+uEYZLRoDRJD6kSbGbbCbGIIee6gMiaBSkYz9Y0H3KgV99jo+sYs
	kcVsw1CRgbKjDzmambGl5Dq5ilFr7wGlq1PLCSEXoLSAWy0Yzd8lkGBX
X-Gm-Gg: AZFdTZevfG1BoBtLWMMa8tqI/gxCwxRmb8Uz8dx8TwBtFrLn9m5xKXxtiSIjUqhXkV0
	nGXFneYxmgyYHPQH/zvkz9WfkxLXp8SY57tiRZxSfByrf9y0B41I2olKo+ibTCD8Bxztn1Ua4oh
	Q/36G+4KJgCDtlwnh/Y3QDFHFkbWIKLecKPatfNDKYM4XwF8/lpc5K91dwZ+Z5fR5/CVN8wNwWe
	ehz4lxNW/1Jh2xnDu2J6Gww3BbHLZMEsTYWJJPt88dGprk/i3x5B7tFQk1W8/XDxypT8I0t7/fx
	FA38eMa0x6evU2xJ9wo0nh+H7Gm9AA0hI7DLTe4DBFSmEGh2uJdsMlj34Ilm/M5efE/HT7b/T4/
	Of2E17/lWn9ZQtvfSYq5q6KzSpbmGWGr3eqmOKQaT0WaPk0an6M2TDK3/9nGwKPUgxT2Jn6t9eQ
	9lYDxrNS0lgnC+t7aSxXtvqLoJAtxgG1XHMmpCw/LyusHdoE0PfhXQo/r2H49rbMa5aCdD0F3gu
	Wu8sFabmWjXqor1NTmVdNQkBXQkAARaK/KmgycBaW0/aXVY3BmX7YmH6AppKAVL6qX9HXrED9Nu
	uYeS/h4gz/fOoAajBzYrgsVr7+2pdCoq9iLm6kzm3/Jcz2GObO6W//fdPxeTQ/L5BYXbAmYGO23
	u6WBVTfusmEhkeLqxDcGfFyJas+oeyl5nYhQcOfV8u8y4ZOsCXRlp
X-Received: by 2002:ac8:5f0b:0:b0:560:2cd4:cd23 with SMTP id d75a77b69052e-5608f471515mr86971871cf.30.1798024317406;
        Wed, 23 Dec 2026 03:11:57 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm113461121cf.24.2026.12.23.03.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:11:56 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>
Subject: [PATCH 5/5] fs/ntfs3: write the MFT record when a named stream changes
Date: Wed, 23 Dec 2026 06:11:43 -0500
Message-ID: <20261223111144.998658-6-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223111144.998658-1-rich.varone271@gmail.com>
References: <20261223111144.998658-1-rich.varone271@gmail.com>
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

A named stream (file:stream) has its own inode, but it is stored in the
MFT record of the base inode. Its changes mark only the inode of the
stream dirty, and ni_write_inode() returns at once for an inode that is
not a base inode.

A new size, a new cluster map or small contents that are kept in the
record are therefore lost, unless something else writes the record of the
file. The loss happens at unmount, and also when the clean base inode is
evicted and the old record is read again. fsync() and sync do not help.

Write the record of the base inode when ni_write_inode() is called for a
stream. The stream holds a reference to the base inode, and both use the
same ni_lock.

Three more changes are needed:

- Update the valid size of the stream in the record, as
  ni_update_parent() does for the unnamed data. Otherwise appended data
  reads back as zeros.

- Mark both inodes dirty when a stream is created. A new stream that is
  never written to does not become dirty otherwise, and the base inode is
  needed in case the setup of the stream inode fails later on.

- Let fsync() of a stream write the parent directories of the file, as
  fsync() of the file does. Otherwise a new file can be missing from its
  directory after a power cut.

Claude, an AI assistant, found the problem while it tested another change,
and wrote the fix, the tests and this message.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
 fs/ntfs3/file.c    |  2 +-
 fs/ntfs3/frecord.c | 43 ++++++++++++++++++++++++++++++++++++++-----
 fs/ntfs3/inode.c   |  4 ++++
 3 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 995c55e44cc3..ad178920d563 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1537,7 +1537,7 @@ int ntfs_file_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 	ret = write_inode_now(inode, 1);
 
 	if (!ret) {
-		ret = ni_write_parents(ntfs_i(inode), !datasync);
+		ret = ni_write_parents(ntfs_i(inode)->base, !datasync);
 	}
 
 	if (!ret) {
diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 2171e717f696..564afa084d01 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -3199,6 +3199,35 @@ static bool ni_update_parent(struct ntfs_inode *ni, struct NTFS_DUP_INFO *dup,
 	return re_dirty;
 }
 
+/*
+ * ni_update_stream_valid
+ *
+ * Update the valid size of a named stream in the MFT record of its base inode.
+ * ni_update_parent() does the same for the unnamed data.
+ */
+static void ni_update_stream_valid(struct ntfs_inode *ni)
+{
+	struct mft_inode *mi;
+	struct ATTRIB *attr;
+	__le64 valid_le;
+
+	/* The attribute of a deleted stream is gone. */
+	if (!ni->vfs_inode.i_nlink)
+		return;
+
+	attr = ni_find_attr(ni, NULL, NULL, ATTR_DATA, ni->file.ads.name,
+			    ni->file.ads.len, NULL, &mi);
+	if (!attr || !attr->non_res)
+		return;
+
+	valid_le = cpu_to_le64(min(ni->i_valid,
+				   le64_to_cpu(attr->nres.data_size)));
+	if (valid_le != attr->nres.valid_size) {
+		attr->nres.valid_size = valid_le;
+		mi->dirty = true;
+	}
+}
+
 /*
  * ni_write_inode - Write MFT base record and all subrecords to disk.
  *
@@ -3208,7 +3237,9 @@ static bool ni_update_parent(struct ntfs_inode *ni, struct NTFS_DUP_INFO *dup,
 int ni_write_inode(struct inode *inode, int sync, bool wait, const char *hint)
 {
 	int err = 0, err2;
-	struct ntfs_inode *ni = ntfs_i(inode);
+	struct ntfs_inode *stream = ntfs_i(inode);
+	/* A stream has no MFT record of its own, the base inode holds it. */
+	struct ntfs_inode *ni = stream->base;
 	struct super_block *sb = inode->i_sb;
 	struct ntfs_sb_info *sbi = sb->s_fs_info;
 	bool re_dirty = false;
@@ -3219,9 +3250,6 @@ int ni_write_inode(struct inode *inode, int sync, bool wait, const char *hint)
 	if (is_bad_inode(inode) || sb_rdonly(sb))
 		return 0;
 
-	if (!is_ni_base(ni))
-		return 0;
-
 	if (unlikely(ntfs3_forced_shutdown(sb)))
 		return -EIO;
 
@@ -3234,11 +3262,13 @@ int ni_write_inode(struct inode *inode, int sync, bool wait, const char *hint)
 	}
 
 	/* Avoid any operation if inode is bad, maybe since we waited. */
-	if (unlikely(is_bad_ni(ni))) {
+	if (unlikely(is_bad_ni(ni) || is_bad_ni(stream))) {
 		ni_unlock(ni);
 		return -EINVAL;
 	}
 
+	inode = &ni->vfs_inode;
+
 	if (!ni->mi.mrec)
 		goto out;
 
@@ -3300,6 +3330,9 @@ int ni_write_inode(struct inode *inode, int sync, bool wait, const char *hint)
 				ni->ni_flags &= ~NI_FLAG_UPDATE_PARENT;
 		}
 
+		if (stream != ni)
+			ni_update_stream_valid(stream);
+
 		/* Update attribute list. */
 		if (ni->attr_list.size && ni->attr_list.dirty) {
 			if (inode->i_ino != MFT_REC_MFT || sync) {
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 57ae88ee25b4..44db767ddb8a 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -572,6 +572,10 @@ static int ntfs_init_ads_node(struct inode *inode, const __le16 *ads_name,
 			/* Looks like the only reasons: ENOSPC/ENOMEM .*/
 			return err;
 		}
+		/* The record is written even if this function fails below. */
+		mark_inode_dirty(&nb->vfs_inode);
+		/* And fsync() of the new stream finds something to write. */
+		mark_inode_dirty(inode);
 	}
 
 	if (is_attr_sparsed(attr))
-- 
2.56.1

