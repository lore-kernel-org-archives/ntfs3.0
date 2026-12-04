Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372518;
	b=ePzxHiTDYmplJvo6Xca4GieqTdVsTNG1dQeLN9pD2jn89hCpwQ3jSCmuLX/H0nt8oFzk
	 pB1YRQm+TIk6ndmnhyJYR2TD89UTL1xDitNF0vepxmnO8QSSqyn2dcMtZwhDI3/CzS6Mi
	 KGJLZNQSR4kq0TYlofehQM/Hb7skGzmIb1aDAx+QLErMOKx9fmF/AkaYfjg70h5sjC/PF
	 Ji1RsqzDAkFJqy8ofCELENuyZjmUMqWIS6NsiOs4P0GLj4/CjOCB4bVXc75N/guuL0vrh
	 Y7+Iui/77NXL3ZiUy+JSIVPoD7NAysFFIhNR6Qs2Hl681+6aGfcuYEswZ8iaK4ZqGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
	b=3hD8pOAvCX5ZaptYZr2bddqL0KLUPjzQZyy25HuvO/+4ns75Iu1zZBcf6Q0SGX4x6QZQ
	 Dty2OdjlLocSYcd1K0YW6M4ezTvbWY/PM9ugfdYQT52DwSR7a2TFB1uUPN5FwOpapQAGo
	 uoNDJ2eW8GceeXHmimCue4wcc/3XGAXY7MLEm+dkW7NCy0/nw40sajod6TK9q+PHkXAxX
	 UTj56gKeP8e27GaXuDCYbJaC4/uMBVd92fm8E0bDaVNFwUVlBVAuevNrgZ8MumdYeq+pd
	 mnIWtyb3G9DoA8IChqnWsoQDzwQ5VgYOaoNqkcIFfhExEbNMRsUuWQjNx0RDnpkDDeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z98YmsrD;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372D3606A32F
	for <ntfs3@lists.linux.dev>; Fri,  4 Dec 2026 08:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z98YmsrD
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b40283c001so185788a91.0
        for <ntfs3@lists.linux.dev>; Fri, 04 Dec 2026 00:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372517; x=1796977317; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
        b=Z98YmsrDD6PzxoMuZc6cGXw0Fgdr7nZtT4kVucblFhuqo8j7UPy1QkhpFMzgJrAkof
         XhHqgWw6bsugOh3EZ+l/GJ7kAEXIhhUc0imzWN6CQHVrT0l2Awzh3r3tUFf2o9fXNpAu
         hHDzMK5c5AcyQyRy58NNXjycO9YfjfqEkIhZlMxogO8WVMzqs5s6aAASuDH5T6DAQzyj
         +zIAgJMJIwPblVKZg0aa48l3Kr3XLTAS2UYMWNBTp90pWBCmmGzki6onhd2lluAooR4A
         ad5LWsMD9mES/U41XKlvxTnb2J0c8Iy+mSzp1imEFZNwLc+5amS3fQbwk7+zDaIQ5JXQ
         mPqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372517; x=1796977317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
        b=PcGl40c2oGx/8SKCC0QD9dW3YzSkEmaGxVQAq1xD4DlcHSFcD0BqUvhDr8U49p6/Vt
         PmaajjNYahc9DQ8EoMcJj1AUhyagc68jdDgyxAt2OpFj3QW9JJK0tjgPVncdZK7upfhO
         Nn081sPqiJXQN3r5J2l948mqaTVW+iDZJAwmavBOkwEJh+3DG8DxMQYy6XthNmue9Hc2
         dep19MQR+OoSvUxx98J8JZTEYrisgluxXvHkIM4fbW0U2puQu3/B0yXT3qr2qIuiViIU
         VPj95CGRBluTGNaZK5ul3C6dH+yALYrqcEXjz+qqLDoMxOVfm6jBdOkjFvi01y0549vM
         Vetw==
X-Gm-Message-State: APuU4Z+/70xQ58W7wfQ4nm9I9Z/s03WkkYadWpZhyAZbS0WO+o7ZjR8i
	GU/g89DJh4yCa1QU5QhdnrKK8jitZhrY0VWoP6uevhip44vymsjCgM5n
X-Gm-Gg: AZFdTZcuzZFx2ih45tK46jsV9OU7XDwQLwPCho+1uXlxY0cK0ei6Th4/BRGD+KZfJwT
	5SbYxfC/hvIAxYig+vzBkXzUwTBNJNEpI0y34zGD54tME2+NZk1WNvEVRIQtIH4S+/hIzkaKsHp
	/Jwu3xfRDDDw1lEu3h8Add/EyYITEVJhegeogHzmu3xDc6IaOctGg3jiLgMnbJT3/g+nnq6hSy1
	kcTlJCzgB/D5XqgA2SPWq8+UgKE/G8K0tyaUTrbiJAfNH5VN4QzYmH6NU4NgAQEWt1GhszZ/i52
	nTnJh4BQdYHYRARAUs9hVnm08wf8PHemmzp2seOGrfZ9UmmOEqH7l9UGxCBxHmHbxDc28dyK6lj
	YjfVKhFSDScsHOgIWKHozWEOxdbA3pBna46FF+bxO3mwLM/z6TtgsLDowZ1wKw5ZHkdlUaSrjXJ
	bkx5HH+JXnlTyPDmRohicgD1VsUVNt29ndQyoNAoP65F6K+1TGJExxAk8Y3zvNzVjycVSVmiHQ4
	Q50BaZy5kb9Iec5hJbJcnFgj7nL2uIY9Q68CtBtQ4Ur6hkyCQM75BfCCSRjVVf773MCA9qLobD/
	1rtWzCmZ73qp01G5NhdwMBcpxP6JzXKrZRl/flF9VVfV0zVZ96MoYSak+Ss4aNa5PO56RFB0dQo
	i53rKZnk3uPxaTGOckiYlcpcTpEUY28RNTmQY8hLj
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr1144444a91.63.1796372517252;
        Fri, 04 Dec 2026 00:21:57 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13393cc5sm1012504b3a.42.2026.12.04.00.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:21:56 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cel@kernel.org,
	liubaolin@kylinos.cn,
	dennylin0707@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2] fs/ntfs3: accept unchanged read-only fileattr flags
Date: Fri,  4 Dec 2026 08:21:33 +0000
Message-ID: <20261204082133.58562-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ntfs_fileattr_get() reports FS_CASEFOLD_FL on nocase mounts and
FS_COMPR_FL or FS_ENCRYPT_FL on compressed or encrypted files, but
ntfs_fileattr_set() only accepts FS_IMMUTABLE_FL, FS_APPEND_FL and
FS_NODUMP_FL.

chattr reads the flags, changes one bit and writes them all back, so
chattr +d, -d, +i, -i, +a and -a all fail with EOPNOTSUPP on a nocase
mount and on compressed or encrypted files. FS_IOC_FSSETXATTR fails
there even when nothing changes, because vfs_fileattr_set() adds the
reported flags back before calling ntfs_fileattr_set().

Fix this by also accepting these flags when ntfs_fileattr_get() would
report them, as hfsplus does for FS_CASEFOLD_FL. They are not changed,
and setting one that is not already reported still fails with
EOPNOTSUPP.

Fixes: 33f29fc7c67e ("fs/ntfs3: add fileattr support")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
v2: Describe the full impact, and build an allowed mask the way hfsplus
    does instead of calling ntfs_fileattr_get() from ntfs_fileattr_set().
v1: https://lore.kernel.org/all/20261029220203.80532-1-dennylin0707@gmail.com/

 fs/ntfs3/file.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index a02244e3b532..54d02684f420 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -134,8 +134,10 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		      struct file_kattr *fa)
 {
 	struct inode *inode = d_inode(dentry);
+	struct ntfs_sb_info *sbi = inode->i_sb->s_fs_info;
 	struct ntfs_inode *ni = ntfs_i(inode);
 	u32 flags = fa->flags;
+	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL;
 	unsigned int new_fl = 0;
 
 	/* Avoid any operation if inode is bad. */
@@ -145,7 +147,16 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (fileattr_has_fsx(fa))
 		return -EOPNOTSUPP;
 
-	if (flags & ~(FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL))
+	if (sbi->options->nocase)
+		allowed |= FS_CASEFOLD_FL;
+
+	if (is_compressed(ni))
+		allowed |= FS_COMPR_FL;
+
+	if (is_encrypted(ni))
+		allowed |= FS_ENCRYPT_FL;
+
+	if (flags & ~allowed)
 		return -EOPNOTSUPP;
 
 	if (flags & FS_IMMUTABLE_FL)
-- 
2.43.0

