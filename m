Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677734;
	b=ZqaoiUSdItrAQAZlY31/HIb3B0IsMN4yfVo9ztOmsVIK7qStxFkzYpfpYt9TRa5E3utq
	 RGMp3Z7DW2wDJQee3aJcx3Ek1rKJ7YYd1mmbLjtbe6yErJiukR2li1u6O3d9NDDfZ0hF5
	 NTqajD2ffiJ90oM3dlB48r+NluFbynpX36ZelPpJzou2/2XhoQTqzyChZeFKkg/zn3WK4
	 LTNTPDQKifYqvaHFr/73FoiFZ9j4LgyMGjCNDQE55hhqF4amWUkj4ZybyekStfg4uGxZV
	 3GjEzG/6Xyn8jH094tIoSZAcq7adQhg0UPXJr0CE/3LFw9bwEkiA/FphV77hCqV2/Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=36HEpgT2JLeauoCK+iulTMQh8hQE4t5bRBQK3f3mYYk=;
	b=ekMcB2qtRIo3W3chGbwW7IxXjkMYvXlpPI6h3MVtndQInmEMUe5G5ztzhfN4vX7hJ42C
	 jhae0c/sFqcFdA7GqQOi+9GEvUUqCWBn87niWWT/KMtMaAgk9mVCmk7AIJE3yYsHee9Dm
	 Y1jdnG9HS6+xcEarSyMRAo+nsraM1CNcmti2rSl2cCPNDuGmg04hfIqQ5pU7UO5cDY1hI
	 ECxHdxO+nuEhPEiMau0NXESHcxejOeyp89Kxh7i2KxiPGcdLuYuVvr5x30nlU80jHgemr
	 2/9qZ4NE28diuyirkYOjTgfX3IR1Oc58Hy1cRb1cgw/xJb1OqZ6kM8miOyxxbdgAQvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+7s3+5z;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AA3606A683
	for <ntfs3@lists.linux.dev>; Thu, 31 Dec 2026 00:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AA3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+7s3+5z
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-560910df2e6so68907831cf.2
        for <ntfs3@lists.linux.dev>; Wed, 30 Dec 2026 16:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677733; x=1799282533; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36HEpgT2JLeauoCK+iulTMQh8hQE4t5bRBQK3f3mYYk=;
        b=N+7s3+5zFjo2WwuO6FtO37pIesEPggVVKkgNxMs4ZVcD6ArG/5qpmvZOxNwTkZF2t7
         RlL4YKAQtUl47yXUGeVJJF7bqLRXs/cCT+Dod4GiZNk5PbNb6mgq1OEodcF9SKMtkF9L
         vfrNl6PWIUpVJb69Rdq0J7ZNJR+dgyU+fGojMpApyzOw8HCGt0bz76hn53IjgpNWdGJz
         ZNzSzNDLyad0i21NHeO5LhIxXvPQIH8zlGE+yh1neLtVaEafArD+e5nj+b2OrdB/IKV1
         RJxEHDbmMgd3V8qSPE/pH6VpRYztAmKVP6Hq5Tgk+rZjNvz10RfDJ2LF8qwR7HbIgl87
         gjJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677733; x=1799282533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=36HEpgT2JLeauoCK+iulTMQh8hQE4t5bRBQK3f3mYYk=;
        b=Zs63W4KLGrrwdu00XCnOqa/Rww8OGZoDbHs8MbC9P2ZcciAx4Ja6xL6nECnp+FeaFL
         C/b5+r2lgYjJc0OCFv7+iYi4hQZ/bnQct6qa4Oevi8CNcQxImve46kjN8YkzNFykW4rf
         wOjDDpEyat50AHPDQw1MoX6MzEYMiZGpp7Fq9ZyQ/M69BNn+E0IV1Gzl7G6hU4clC0xh
         1MLku/fPAC4HhGucc/qMWVYZmhUppo1+baPP+BLJUK61dIfeLP1X43GOBe+19K10hwY4
         p8NNFwr3QpEE4UEYbslgvgETgRfxduIBbuJlmm/E638vU0GNAGOuxlMyMgmQHfWFx5gT
         fkuQ==
X-Gm-Message-State: AB4q+uFwmYaFKzfk5tZBpi2KomlD6NMAcJjGJ30lkXfPLXcM2No5acaL
	Z0IZTt05Nu2DT1AJM213fOsZfxebMsGXh6R1wUbGondasouneorFWHUG
X-Gm-Gg: AZFdTZeY9LQtja6HywOLOcBB3bw/EAxjE5ZYnJMSG+3ET9LgOWtClTpet6NeStgRhCQ
	s+i38PHgghD9ZEMtAMqNdIyqvptLOM5FhaEy9POTEPH59RzEoQ2qinMQy4R7G8fl0+X80pcgeBj
	SFFcFTQxforxM4ArSXEr+Vs/IvCMxg2UL9xL9+x3m9mHl8IJJuoMS3cDVPBZe/3NSbwGWkAS2a5
	xme0etS+CSFShm6JRQeEJq8P2GrQslWmdyYddJ1GyAn852DYi76LANHEjKoGogLWAU+AA5Vzqky
	zS/tzzJGsBHLTczy9thdZVxSv/hL1G9qdHij2kcMSzf/MxwiT5JV1DQyXjZy6baQYIOH6pMid60
	ihuXlBHBc6h5spHhhHX3nz/wRUMlMJDNUPZqz1TNoTZR6O4N7KnWIYAjQZbZqRqjnLScHcX2fG1
	AbYjXsRnO2DP0Dsz8WEbzIpEddxSJwB3sNChwyNtn3q9pszePlN2i+vrKkkt5AfIXavWI7fT2VM
	gvjqYyQVz/DxanemlAAqpUI1Iba5fac0ca/DdBvGIXH02In7Xxh5B3yHuNReblp58VxhkKOHY6l
	mr/vUGaL1w3ZO6wNhz1cbD/kl5D0ovMSIhVEWsk4pJD4C+NP9THFqEYP+dGXIxrw09WDq5ShVEA
	AbeqAYqSno24Qi5F6D0Kf9DIO9UJii0kQsJ1KE6saZhxbVurWlddOPlq4gm+7lP/QxVNvw6ClBq
	vT9xzXNPmlMQ==
X-Received: by 2002:a05:622a:314:b0:560:a273:adc3 with SMTP id d75a77b69052e-560a273aee9mr419264181cf.33.1798677733330;
        Wed, 30 Dec 2026 16:42:13 -0800 (PST)
Received: from battlestation (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm250241706d6.23.2026.12.30.16.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:42:13 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Haru Yang <haru@ten.jp>
Subject: [PATCH v2 1/4] fs/ntfs3: take ni_lock to store a small write in the MFT record
Date: Wed, 30 Dec 2026 19:42:06 -0500
Message-ID: <20261231004209.2537616-2-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231004209.2537616-1-rich.varone271@gmail.com>
References: <20261231004209.2537616-1-rich.varone271@gmail.com>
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

The contents of a small file or named stream are stored in the MFT
record. ntfs_iomap_end() looks up the attribute there and copies the new
bytes into it without ni_lock. If another task that holds the lock changes
the record meanwhile, the attribute can move and the copy uses a stale
position. The bytes can then land in another part of the record or outside
its buffer. A damaged record makes later calls on the file fail with EINVAL
or ENOENT. KASAN reports slab-out-of-bounds and use-after-free writes in
this copy, which is inlined in ntfs_iomap_next():

  BUG: KASAN: slab-out-of-bounds in ntfs_iomap_next+0x8b2/0xd30 [ntfs3]
  Call Trace:
   __asan_memcpy
   ntfs_iomap_next [ntfs3]
   iomap_iter
   iomap_file_buffered_write
   ntfs_file_write_iter [ntfs3]
   vfs_write

mi_write() also clears the dirty flag of the record after it has written
the record. If the copy happens in between, the new bytes stay in memory
until the record changes again.

Take the lock for the lookup and the copy, as the code before the
conversion to iomap did. The callers do not hold it, or they would
deadlock in ntfs_iomap_begin(), which takes and releases the same lock.

Also mark the inode dirty after the copy, as the old code did. iomap marks
it before it calls ntfs_iomap_end(). If the inode is written in between,
it is clean afterwards although the record with the new bytes is not
written. For a named stream the mark does not get the record written:
ni_write_inode() does nothing for the inode of a stream, and this patch
does not change that.

Tested on ntfs3 master in a virtual machine with KASAN and lockdep. When
one process renamed a file and another wrote 100 bytes at a time to a
stream of it, rename() or fsync() ended in an error 167 times in two runs
before, and never with this series.

Claude, an AI assistant, found the problem while it tested another change,
and wrote the fix, the tests and this message.

Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Changes in v2:
- Sent alone before this series, now its first patch:
  https://lore.kernel.org/r/20261223104047.88902-1-rich.varone271@gmail.com
- No change in the code. The message says how it was tested.

 fs/ntfs3/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 3bb3271222c7..11ac94960aff 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1117,16 +1117,19 @@ static int ntfs_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 			struct ATTRIB *attr;
 			struct mft_inode *mi;
 
+			ni_lock(ni);
 			attr = ni_find_attr(ni, NULL, NULL, ATTR_DATA,
 					    ni->file.ads.name, ni->file.ads.len,
 					    NULL, &mi);
 			if (!attr || attr->non_res) {
+				ni_unlock(ni);
 				err = -EINVAL;
 				goto out;
 			}
 
 			data_size = le32_to_cpu(attr->res.data_size);
 			if (!(pos < data_size && endbyte <= data_size)) {
+				ni_unlock(ni);
 				err = -EINVAL;
 				goto out;
 			}
@@ -1136,6 +1139,9 @@ static int ntfs_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 			       iomap_inline_data(iomap, pos), written);
 			mi->dirty = true;
 			ni->i_valid = data_size;
+			ni_unlock(ni);
+			/* iomap did it before the copy, fsync() may have cleared it. */
+			mark_inode_dirty(inode);
 		} else if (ni->i_valid < endbyte) {
 			ni->i_valid = endbyte;
 			mark_inode_dirty(inode);
-- 
2.56.1

