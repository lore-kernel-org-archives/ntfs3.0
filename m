Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589003;
	b=QJ5I4Qt/pghG9xknwtLNzQJJZF7TBmcAuLFbqkfHUJPIkdJ9op3k8n4HkApmNb9GWR5/
	 UwqwpNQnmTPIsgk0SuyIUKjUUr/VFDva/KjaQ0hRosfcWIRjLyeDHaxAxEi1/FlIOAYpE
	 Kub4yKrxkNOEbC+wxwzagaitN/E6xcYSKw6JGvb9Vyedxb4QUGV3vN0n/vJVN1uTeLjZ/
	 UAAhD6Ox78I41XU1D6lIprbhe8QcIXphstnj3GXtGphYtSl6kCBvd8cj8Rd01U5QJsolc
	 hNcN06Mr6gsm+RysiFJu0TzCezw4Pj/Fn4aQ+aLKRmDuTwbWlooXtaUBhOg2mDs2FzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
	b=R6zywYaZSQGgoZV2n7bP+fALyf8BMOs69cNzwBDuTflOd4v+ekCS5Cp6IQeq0hzdAcJC
	 cDFusDUy5nRLoefVd/+REPG58jPZH3+UZ8kFPA/oaL4FQk0zhvB0SycmAUTyo6KOI6wQA
	 ykh0eX/e05UDpP2ya7U80QGu+j1hXLIm8ajmFXtaeHWgZ3TpF5rNpvlp42JX/kxThycJq
	 HwSOYYfyetCiF00BsO68XulbWSrSbkjg2HxzhgrTZY4bLnQ1XhBU6RbNcybVoyigzxZ3X
	 8QAKo0rLv6B8Bt4JrAYuzR3wAO3SRglCNn2Kfs6SGwzQ9KWhtmR9wd89OoxrOSjdx6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yF1ynzZp;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAB1606A32E
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAB1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yF1ynzZp
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3f88b84feso62880a12.1
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589002; x=1798193802; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
        b=yF1ynzZpwWJTj/UFi2Vjqyx6tMy+2CphljW1VFMBQWYhNx7cAr5Iej32/hoevljuws
         D9dKc2xk3q0/D/Lxxql/BjB4iWPdXQW85fzinQ7oUCvOE9tP37gH07zxu+s8NXjmH8LC
         9Dciv8OOiq0KrlsJ7XJeyv+stF7iT/buizRpXqvz1dMUvN814Jx4gURwZxN/pOC9NP52
         Y/NmBzz/JWc1d05JlUQSKHsZ/ukAIL1ctwTVudPXfk00hos7eGhFnS9r8ZNQ+mQBQsA3
         mSqOX7t0Sn50kHCqrwamcUCA0S9i49hNAv8Q0MsMpdilT78KH+2LbNQHbEsuarxLmPNR
         hGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589002; x=1798193802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
        b=Rhkyk3lgyYwTrhCS2XoEKZaZLf4daPOR3aXWEQtOOe7AH64pg1NxgINSFwFSKrACj9
         BnUchDznzB23R0CPomJ/wQ3g+cD2Ym05iOHB7CsFy656FtrfPAV+ybS3ZMYTWmdndot3
         S1FAw0WHQ0OweqCXjQ3b4XUZd7+0E143Zx3ZM0jRo6LStKp7GsVTjElrwx1tQOu41mXK
         DCYeIzfgJXm5aQdgNGn+jsn/NPFr841x+f+g1hyjdMDNvZX/mb7P+vos7cDGqrDyyb59
         dG/h/SmO74tdRnlYooFu/eH1O36VflMLF5HctIMai4BKQorN3LmubfsJYuvY/m4oYx5z
         fm3g==
X-Forwarded-Encrypted: i=1; AL+hErE1ZYTcLrPaRlqBGqu9vjMC4XjPP30Nq0/8WnjIwVpEjViEeVn1Cy7MpSlLrJRcsfH/QANqJg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEuuzZhyAyodNYb9zlGH3xj5ycbwLded/iSwyhHG/8BSw5y5OUB
	68m1Ga34AVIIhHE2tj/jeUAuIP213gs6d1uZdbshhFKQDC8cvD0mteQu
X-Gm-Gg: AZFdTZeqsl3cDoJXPCbV2FOUuJqCjHaRL1wExd4bg7x8WANYL3vvAxJLMlUnDKQLzY2
	UIfQhjntCK/0qPG1ZrJ2FOv0bqi4OK68yVjgJez+W1nWoVHy/77srDg4x0IR6wKPyCZM6oOLPGw
	ZRyrqNIwf7qs0EoXR5+EDLRHuBzTP5ofHSlKHJ2qCjB8ZlXfmTzxGa32xibpXOosxt5ax0CyndE
	YATZzQ2ErVq3CWOJFa5NCeagNXSE1KnGWH61yMuf4mUQ8nzPLme9C/SS0BrSRa8OlMCKcOWuSLf
	rW1RARGjI8huN37IaQlgRBnq6SuR57qldjkTrRtTgv3DYc3k4Dgg7GHG11rwVuEqCq371XzOShe
	e/rPGLw0dPxEUnDxr/SuyH0zW4dSCPuN+irOa8XuBGnxu7GRw/0JBgfeBpopxdU5Gb8QtebzN5c
	YyK1OqJZmb9qcG6OoWIAaENfRh7Ru8MX7XgoBb/9ELgsZHr2SLI2hh8QCR0GCBscuq11fgmApiX
	blyUPapkvXZzL9UroW9q4vXwsYA4SAucPBWBhR8K519f/E+RAWkUsHlmMk9SW8JmKo8Hi5Nysew
	jeuoZsTqGUJuKtQ8/EJvynBa8hk0pfUTqZu6W6oNqOT7RBusjgYmnmX3ws/E9kwQPDZv1q4xXFC
	tEnfDXcW5fxMNIUNrn9+qfXkgG6Cw1AHOeMQD
X-Received: by 2002:a17:90b:1802:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b97013b327mr6645105a91.6.1797589001586;
        Fri, 18 Dec 2026 02:16:41 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:41 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/11] jfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:59 +0800
Message-ID: <20261218101202.241119-9-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

jfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/jfs/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/jfs/file.c b/fs/jfs/file.c
index 2f5bb79c0591..23628e5aee38 100644
--- a/fs/jfs/file.c
+++ b/fs/jfs/file.c
@@ -131,9 +131,21 @@ int jfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return rc;
 }
 
+static int jfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations jfs_file_inode_operations = {
 	.listxattr	= jfs_listxattr,
 	.setattr	= jfs_setattr,
+	.getattr	= jfs_getattr,
 	.fileattr_get	= jfs_fileattr_get,
 	.fileattr_set	= jfs_fileattr_set,
 #ifdef CONFIG_JFS_POSIX_ACL
-- 
2.53.0

