Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348832;
	b=w8F2Gfcj7zJO4Tupqc4rUd0m3VOYdAIXjvhbINb3+NIZkq+nuECWujQLtZ3NOhUGbEXo
	 DGcBAKGOZxPNYoa7Xb0di6Olw7z8Ipa2eZH0XoEQs9dclWNB5QBnLhX5aUm1ss0ndcp+p
	 37WAc1X1LC10OFoGwPHz2lcOIoDUApHnTiexOMYRyKBl3/WfnKNWF0RdAGK1IgnQADPSN
	 XSeJAauyWmHYW58bcGug84HKp4+lPlzHaPrnBYJyWPvLibbM7Yl8OIjghFlhLlGC/6TzP
	 7s0npFChwMmrmhdRPQbQelBOE76EqPh4BdwziEA24X5RQ3J8NbiatsTqPeU/Nc7kDPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348832;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TmjIjdq5ECiwq2PZFV2CUkhx+T35OrkFRj43X2e3vFw=;
	b=pAhbHqSmNNzeEWyhYrq6XvCg3WSifijBP72Pr5GuJLXVD7aXq+eLIKUwWn6Zs78sO8Gf
	 djBV1ahduD7jDx1gEbvUFnMSrHXs24pqrkPXo8FbHOQMQjFSzz78fW7kJZaHHEIkVCGte
	 uN75kclUYfeOTzgenXpXIXzg2k6mZX1ArEevAK+LRRL1x65EadfkbZ48MCiAg7H1XpE/t
	 T69rnur+qaVBOxHBek5Vi/HwdjrZWzr0LzmfKAHLP2HK1giWbaSE3Z3ONGI60cczu625w
	 DGMOEGWsUSEUkxZL3faDesk0tAdt3bTndG6BWP1gH5gaIVdD0fH+WIDAJE/19NUkahw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=oWnDpDGo;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C61C606A324
	for <ntfs3@lists.linux.dev>; Sun, 27 Dec 2026 05:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C61C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=oWnDpDGo
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 9346EC9358; Sun, 27 Dec 2026 14:20:30 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348830;
	bh=LiRClyWPmiOZEh25HOpZSq4W1+yBjE6K4sdt2uBqCk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=oWnDpDGo1OyS6Gh13bC/9lzwzMc76CQDWIEX3CzQmqLkgVkCAzSKD60KqAxKt08NT
	 /Fz7Jm1qQpf9y0gh1M9almbigOGj7bQcCsUTXJSBXe7mJfEa+bwyUrxoI9qSP/C70H
	 4VpxixHKtBeElbIrl6d13BB8D1+7stHQECcS0P8e8SdKs8b0WbSJpOwgP2ANlvrgwu
	 NO2gxfIJ2ezLlhcRjQBW0Eyt6cKP34BupsBHw/dKYMs1BbuNQJoM5k1ZIfbQTjaNhW
	 XUnltaqCWF0yithK9199B/oG2EM7bueM+5baIMr4L9JVTVIACF8HazAy1/aJQfZiO8
	 8NEkDowTmH1+g==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 01/11] fs/ntfs3: do not make a directory entry from the name of a stream
Message-ID: <20261227-ntfs3-stream-names-1@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:27 +0900
In-Reply-To: <20261227-ntfs3-stream-names-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

If "f" does not exist, "mv x f:s" and "ln x f:s" succeeded and made the
name "f". ntfs_nls_to_utf16() ends the name at the colon, and
fill_name_de() did not look at the rest.

If "f" exists, "mv x f:s" replaced "f" with "x" and its streams were
gone too. This was reported by shaos.

Return -EINVAL, as ntfs_create_inode() does.

ntfs_rename() called fill_name_de() after it had unlinked the target, so
an error there would lose the target. Make both names first.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Reported-by: shaos <shawnq1@163.com>
Closes: https://lore.kernel.org/r/20261020003616.1011559-1-shawnq1@163.com
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/namei.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index 41a19b0e537..f0dc8bfc007 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -49,6 +49,10 @@ int fill_name_de(struct ntfs_sb_info *sbi, void *buf, const struct qstr *name,
 					NTFS_NAME_LEN, UTF16_LITTLE_ENDIAN);
 		if (err < 0)
 			return err;
+
+		/* The name of an ADS is not a name for a directory entry. */
+		if (((struct cpu_str *)&fname->name_len)->ads_len)
+			return -EINVAL;
 	}
 
 	fname->type = FILE_NAME_POSIX;
@@ -322,17 +326,6 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 		return -EINVAL;
 	}
 
-	if (new_inode) {
-		/* Target name exists. Unlink it. */
-		dget(new_dentry);
-		ni_lock_dir(new_dir_ni);
-		err = ntfs_unlink_inode(new_dir, new_dentry);
-		ni_unlock(new_dir_ni);
-		dput(new_dentry);
-		if (err)
-			return err;
-	}
-
 	de = kmalloc(PATH_MAX, GFP_KERNEL);
 	if (!de)
 		return -ENOMEM;
@@ -353,6 +346,17 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 			goto out;
 	}
 
+	if (new_inode) {
+		/* Target name exists. Unlink it. */
+		dget(new_dentry);
+		ni_lock_dir(new_dir_ni);
+		err = ntfs_unlink_inode(new_dir, new_dentry);
+		ni_unlock(new_dir_ni);
+		dput(new_dentry);
+		if (err)
+			goto out;
+	}
+
 	ni_lock_dir(dir_ni);
 	ni_lock(ni);
 	if (dir_ni != new_dir_ni)
-- 
2.54.0 (Apple Git-157)

