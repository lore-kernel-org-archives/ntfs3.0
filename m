Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258961;
	b=zo6rvovN6CNalQrSMtoOxoJOKHc/Ymt6zD/sL/zDBNDo57Tm/1FM+i87t1ZUMJDzvdP3
	 B25zGnI+I/TuujyGVaQJQZT7BJowbmzuD4M4mk/uFFvSGmtZd0qQcZh1AvnR4s+dCsuDP
	 77M/zP+GUNY0d3NQS64Pcz9ZLkxTLG+KBT3+zYYYSMrjM7piV6b2j3bQEn9HkFz4/Qelo
	 7l4SJ3tBT4XoW6BBZqbuzkFD6jqecNNIufaXrPaW1NOhdPJkQZ4fce7bBbcE3CRhnCrZJ
	 qYV6lA+OoeC/meNS06PCDrLp1xJ7Tr7q0AY4waRK6RH0dKNxLjUlwxWpfGXH4PBFJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258961;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Date;
	bh=t5EFln6lfxHDnPaBmV3YpWrrhRXuQu0aI7T/nQKR4r0=;
	b=VNrEahRKRaDBXUYnn9zeVZTYlSS1BqO7ldA7xOH8M1ORmCfC4h2UrFPcpQ6Vlx7TIyHJ
	 ceCIzUjqyQsWDtA3WPDi/0DDQpFZH4xIqBFGUA1QSopIhFBzS7y+QYVrzkhwm8OuYKO9u
	 dw5XKFcxn5gK1uh9sli1Phcz3v0XkZ2JRJJXlEG9uUELJKW0rt6bP6bK6Sz5NLoafiOTL
	 J08ZvH9rbnRqnVKz79QYIcDBOhEiElk8pINbFJ2pSdqqWQa//xs8tWbFSORh9kadsx/BX
	 4Fu+XCy1tPtroJJTerXcaSfn2q9pJMDzgm9kjn7/r82r2fD1THPgwnxc7M+6PVoxD0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD612606A327
	for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 14:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD612606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 0568DC92FA; Mon, 14 Dec 2026 23:36:00 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 1/2] fs/ntfs3: mark a new symlink absolute only for a full path on a drive
Message-ID: <20261214-ntfs3-symlink-1@snowrabbit.org>
In-Reply-To: <20261214-ntfs3-symlink-0@snowrabbit.org>
References: <20261214-ntfs3-symlink-0@snowrabbit.org>
Date: Mon, 14 Dec 2026 23:36:00 +0900 (JST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list

ntfs_create_reparse_buffer() takes any target whose second character is
':' for an absolute Windows path: it clears SYMLINK_FLAG_RELATIVE and
puts \??\ in front of the substitute name.  That includes "a:b" and
"C:x", which are not full paths.

Do this only for a drive letter, a ':' and a separator, as in C:/dir.
ntfs_reparse_set_native_symlink() in fs/ntfs makes the same test.

"ln -s C:data.txt l" used to store the substitute name \??\C:data.txt
without SYMLINK_FLAG_RELATIVE and now stores C:data.txt with it.  A
link to C:/Windows/System32/drivers/etc/hosts is stored as before, and
Windows Server 2025 opens the file through it.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/inode.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index a428f3f9f..fe67ff62f 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1311,6 +1311,20 @@ static inline u32 ntfs_reparse_bytes(u32 uni_len, bool is_absolute)
 			SymbolicLinkReparseBuffer.PathBuffer);
 }
 
+/*
+ * ntfs_path_on_drive - Is this a full path on a drive, such as C:/dir?
+ *
+ * Windows always has a separator after the colon of a full path.  Without
+ * it the colon is just a character of a name, as far as Linux is
+ * concerned.
+ */
+static bool ntfs_path_on_drive(const char *path)
+{
+	return ((path[0] >= 'A' && path[0] <= 'Z') ||
+		(path[0] >= 'a' && path[0] <= 'z')) &&
+	       path[1] == ':' && (path[2] == '/' || path[2] == '\\');
+}
+
 static struct REPARSE_DATA_BUFFER *
 ntfs_create_reparse_buffer(struct ntfs_sb_info *sbi, const char *symname,
 			   u32 size, u16 *nsize)
@@ -1321,7 +1335,7 @@ ntfs_create_reparse_buffer(struct ntfs_sb_info *sbi, const char *symname,
 	typeof(rp->SymbolicLinkReparseBuffer) *rs;
 	bool is_absolute;
 
-	is_absolute = symname[0] && symname[1] == ':';
+	is_absolute = ntfs_path_on_drive(symname);
 
 	rp = kzalloc(ntfs_reparse_bytes(2 * size + 2, is_absolute), GFP_NOFS);
 	if (!rp)
-- 
2.54.0 (Apple Git-157)

