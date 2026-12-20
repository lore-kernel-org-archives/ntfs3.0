Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801831;
	b=tfEau6fQEpgGqWr65OI/jSnvTtt8/8sZ7lusr/pbDS7ceoDj6jNn7XmESj/gquRayW33
	 3Si/ixmnYUesq0F52ZjTVknGC/XF6yTp0Yhp9xVhdhdStamyHod9gCSqNkdrgWhwulmxH
	 CIQSv6DTFpSUJccSKIkS8gD08Nbc6VgUUZkJQxo0jawCBV4E4VrPoD5QnRXY1SCt2TjtS
	 DPcXnVhexSSk4ziSrPcGiXEaiTKSg2sl9LlGgl4DzmBVxQ/gT8kYjVaWGQ1YhqCA+C0XZ
	 VHhoBmYWQRznAtUfnQ90em54A6wiJWsUN5UEsiuTmB5SflVTCY5mVsFclEomCFf4Ahg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=soauDpFXzNiLNlDF1El+c7AZ0DoZ9y+JgGEHBjLjRIs=;
	b=BuXQVcarxekI/SOou6hOmYvukENQvBNpjUzTZRp0TJWyQSjOlQBZ1Q89yHVcLGFNTOQv
	 6sHihEPOaLMfQsdKUlvbP6cliMqyU+g3oSJnKeDWAp3mQHt1m9AH/uFrDl7+R7fSypWC4
	 4DO1WU1tIWNXf7SrMMEelH9FiogehojAaxp4spZkJVPtmXCA635Pc5sb7jCAFAPD6rXtG
	 WoAYWS4kwuWCyZmrqn9GSy62O+MfCOSEuBrNkFLCOqvIQWuDRDaEcsprEXoyB47rbmgvt
	 xkGaLCgtEP/Jmx9LxZIwtFkLDU3l9f7z3+9moKPyqZMoGkRmoI1lxCrpi+kODLT957A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImAjafQT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1E1606A31A
	for <ntfs3@lists.linux.dev>; Sun, 20 Dec 2026 21:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImAjafQT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6327F1F000D9;
	Sun, 20 Dec 2026 21:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797801830;
	bh=soauDpFXzNiLNlDF1El+c7AZ0DoZ9y+JgGEHBjLjRIs=;
	h=From:To:Cc:Subject:Date;
	b=ImAjafQTos7MIFL7SBvEcrEv7aQFNk9pm88aPQyCFnZ1S1yrfUFJPNY8U1shP1olX
	 cNqBpTbxqMI3wbXrdORzoEUBF886kFDWI/G4Th6a45N6ZyPX2TbsrSUhE7KM6AAV6m
	 ejN4Ju762nk4gkcwzaZOLjzJS8cZJmXpag58vSMTu45vOi75YSxV1rpA5EL8uQIBtS
	 QZE0vSOvSTstOofAzk1Zi3McFauJ507Twiuk3w/zT9+PmEkRXmqWfY7+AAnHVZC93o
	 8+sL3yveT7ibVLrCwPn6yNszrbmSDZaGNmbnofDbQC20APsQc6xjjgcoQMuN7xZLUs
	 7WrKoHWVnqZyA==
From: Sasha Levin <sashal@kernel.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev
Subject: [PATCH 1/2] fs/ntfs3: do not create streams on system files
Date: Sun, 20 Dec 2026 16:23:48 -0500
Message-ID: <20261220212349.1731228-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

An unprivileged local user can trigger a use-after-free by opening
"$MFT:<long name>" with O_CREAT on an ntfs3 mount, read-only ones
included, with the 'ads' option (on by default). The open fails with
EINVAL and the next umount walks a freed subrecord in ni_clear().

ntfs_init_ads_node() creates a missing stream from an O_CREAT lookup
on any non-directory, system files included. On $MFT, a named $DATA
that does not fit in the base record is then handled by
ni_insert_attr() as if it were $MFT's own data: it tries to evict
other attributes for it, and moving $MFT's own $DATA can fail and free
a record that is still in ni->mi_tree. Refuse stream creation on
system files, as rename and unlink of system files themselves are
already refused.

 BUG: KASAN: slab-use-after-free in rb_next+0x8b/0xe0
 Read of size 8 at addr ff1100010b31b110 by task umount/347
  ni_clear+0xa0/0x410
 Freed by task 341:
  ni_ins_attr_ext+0x66f/0x7a0
  ni_insert_attr+0x468/0x6d0
  ni_insert_resident+0xd7/0x370
  ntfs_iget5_flags+0x915/0x3bd0

Found while reviewing a fix for a report from slockdep.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on the ntfs3 master branch (6ad211033e3e); also applies to mainline.
Does not depend on my pending "do not retake the MFT bitmap lock" patch.

2/2 alone also keeps this request out of the $MFT::$DATA path, but the
lookup then succeeds: an unprivileged user can add streams with long
names on $MFT in extension records, even when the open itself fails,
and remove them again. An extension record emptied that way can make
the next growth of $MFT deadlock on the MFT bitmap lock. This patch
stops new streams on system files.

Like the -ENOENT return above it, the new -EINVAL return ends in
al_destroy() on the stream inode, which drops the base file's in-memory
attribute list. With 2/2, a write to a stream already on $MFT can create
such a list for $MFT. Piyus Kedia's pending "fs/ntfs3: do not free the
base inode's attribute list with a stream" fixes that path. It applies
independently of this series and is still needed with it:
https://lore.kernel.org/all/20261207170045.2895105-1-piyus@iiitd.ac.in/

 fs/ntfs3/inode.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index c31423c4e0c1e..d0ea2a2c6cbeb 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -565,6 +565,9 @@ static int ntfs_init_ads_node(struct inode *inode, const __le16 *ads_name,
 			return -ENOENT;
 		}
 
+		if (ntfs_is_meta_file(sbi, nb->mi.rno))
+			return -EINVAL;
+
 		/* Create new ADS. */
 		err = ni_insert_resident(nb, 0, ATTR_DATA, ads_name, ads_len,
 					 &attr, NULL, NULL);

base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
-- 
2.53.0

