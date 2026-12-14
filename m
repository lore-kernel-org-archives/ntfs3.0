Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258956;
	b=f6P9EXF1lJRuZVwdH7V1+kZShJ59sAdo/zJCPitmcSOOIjRb5zH5KYhFkzZTC/yzMIqh
	 ITwQh0VEfUgLkOGJqzo+mN5u70EymkFL/qTdOpQegcGCYsBNwDSKpmod81denmd+rICSn
	 Vd6zSVVawBklAhEjcWTavZ6ivEETtXbWpzekLhESoA+1dIjl3YLlNTbwVY2wPF4FzWGYc
	 mmqVTocBmIhiOJ4kSpO95WuSDpyU/kBkupg5oGVrzmKgrPw+V9cf8S47mMOKlTXZjyEsY
	 9n37T0R6Kid6Gb3qTzwz61MPTRywo+5J+hM04UVq5X26KuBWG9IfQ6BuJctshiGLu6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258956;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Message-ID:Date;
	bh=rIE0KvOoUFZ5AQ1xIAATsugRYPenMiKvtnwqymEoxAI=;
	b=0bhgeoyUS89XH/39ZD517ochIkXKrc/ISHOdzJhcyNvwmLW934SMYP2gDfYWmp51OcIg
	 b0FtdRQhYxnFrlsrJ7p92H4LyLCExFIiqzj4z2yACGwwg43drvL+m/7lidflOHuelof+B
	 Fy6KLW5fJWf8783z2XxUQ8tpYz9Kd9DJXFfvRAOw9Pa9OwROB9+wTH/VCsWDApNnIUNog
	 v3U+wsjaFnUVqTJpv4Cc7ryNs07y7dxDnAkj1dbZkkFD+5wr87J93qZ2hMIqxZnNUaEi/
	 goPY34gPeQHxSP92mLqqeqx7oMPcRjrNCNJ6gl8QbHuA5HLypgUlyJJyigj0HIAnnuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D66F606A697
	for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 14:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D66F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id CD04FC92FA; Mon, 14 Dec 2026 23:35:54 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 0/2] fs/ntfs3: symlinks to a full path on a drive
Message-ID: <20261214-ntfs3-symlink-0@snowrabbit.org>
Date: Mon, 14 Dec 2026 23:35:54 +0900 (JST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list

A symlink that Windows made to a full path, T:\dir, reads back as
T:/dir on ntfs3 and cannot be followed.  The second patch adds
native_symlink=rel, the option fs/ntfs has for the same thing, and
leaves the default as it is.  The first narrows what ntfs3 itself
stores as an absolute link to the same shape fs/ntfs uses, a drive
letter, ':' and a separator.

They go on top of two patches that are still on the list:

  fs/ntfs3: fall back to the substitute name of a junction
  https://lore.kernel.org/all/20261125-ntfs3-01a-v1@snowrabbit.org/

  fs/ntfs3: preserve colons in symlink targets (Hungyu Lin)
  https://lore.kernel.org/all/20261029203457.59990-1-dennylin0707@gmail.com/

The first adds the helpers that the read side here extends, and
without the second a target such as C:/dir is cut at the ':' before
either patch sees it.  The series is made against the ntfs3 master
(6ad211033e3e) with those two in place.  On 7.4-rc7 it applies as
well, with the second patch landing a few lines higher in inode.c.

I checked the result on both trees with KASAN, reading the links back
on Linux and on Windows Server 2025; the details are in each patch.

Showta Ishizaki (2):
  fs/ntfs3: mark a new symlink absolute only for a full path on a drive
  fs/ntfs3: add native_symlink=rel to follow absolute symlinks

 Documentation/filesystems/ntfs3.rst |  8 ++++++
 fs/ntfs3/inode.c                    | 49 ++++++++++++++++++++++++++++++++++---
 fs/ntfs3/ntfs_fs.h                  |  1 +
 fs/ntfs3/super.c                    | 19 ++++++++++++++
 4 files changed, 73 insertions(+), 4 deletions(-)

base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
-- 
2.54.0 (Apple Git-157)
