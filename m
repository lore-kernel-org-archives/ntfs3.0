Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801831;
	b=WUiA1xnF4TWW6WREVlBbYg9hhKxXT7sHAnP6n+TVy0m0paHaqMo9yNugo6Cxk9+6Zsgv
	 sRq4NmVhsXy6tD3CQj2tL57hO4NQ2P/1OwiGmq+i3ldVCflGU8RwUvigb68E+NBf+6xUw
	 mKmk9z45d/83R9tYonskW88T4Uxzc1ONdEhQamHOSow9OZE3erHH6bowTnLRhq1MjyGd/
	 qNph8gp/OBDHT5YkHNgK/5EaJVWGkcEm4I6G4jnTBoov3Ao7MzmB+dMoYnGQJ92aOrCKA
	 PQ1Ck9NTgvNnRArZPB2vI4/HwGqJFo8jnt0aCVNy5TOkmXw9vwlKEtIaC+ROzwX0oQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oVdjWXG2GSBtYp3iCUMNiFeDMVbHKNLDHNAaWUAoVXs=;
	b=JQbhmrmYzAfM5iy2wW9J5bsu2AgaymOMcGYVt8AWXybmRPshCuc+N/svxLem8oSdKzXR
	 indQGt8nNJJrUJe2quxiQ+QbCzYudcRa6u9BzRl8f+JSlv5OLQcAtup/aUT7A9OfHUSNO
	 lOrlWQsgZFXWSxeShnPpxPqIdyHhjPecPj+pk+FBw1WQ6vLLk2DRPEMaXg5OlJkIqKzXl
	 JrUvI3U1yZwsoGBG9zudqnQdL+S2tJB3lmmei64ywnBW3Ca1xsllaAD2K5iMPV0LLimHl
	 rKjxFJFlliM2kOdio30zPpIS4MQDYf7fh+0am7SHBRR2CkNPrNd7QvLJ3+1e+IgGSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTwQxeke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9017F606A31A
	for <ntfs3@lists.linux.dev>; Sun, 20 Dec 2026 21:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTwQxeke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009941F000DA;
	Sun, 20 Dec 2026 21:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797801831;
	bh=oVdjWXG2GSBtYp3iCUMNiFeDMVbHKNLDHNAaWUAoVXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aTwQxekeYXAvF9cPkydwFICniyhHkMzzpGmosZ4zOw+uqa2mj4bEXuj7zpXHr7S9q
	 IWVQMQJTY2UNjmQ+XklUnn9u2xktkgrZs+iQG4stjjTUzIsmc2nXhQJ2xUB88CRp/B
	 5kc/MXNOV1V/mnZpATnhYQcF0hAFcmlwAxkXCCNzxWSXJZH6weJfL07gbD8080ggB2
	 eWyHphLqm/fnjcS6lwL/3SEpJVoQlDiAGggqkoblbCaJFXl1WbOR9N04kyW2obwpU2
	 18ih0NCKhGOFuMvSma//FBxNS2fqFHZewE6wL98VlN/nGsoVLCW9BfaTNGWFadUi/Z
	 UqwLKkKA7mojQ==
From: Sasha Levin <sashal@kernel.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev
Subject: [PATCH 2/2] fs/ntfs3: keep named streams on $MFT out of the $MFT::$DATA path
Date: Sun, 20 Dec 2026 16:23:49 -0500
Message-ID: <20261220212349.1731228-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212349.1731228-1-sashal@kernel.org>
References: <20261220212349.1731228-1-sashal@kernel.org>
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

A user who can write to $MFT, by default the user who mounted the volume,
can trigger a use-after-free by growing a stream already on $MFT until
it must go nonresident and the base record has no room for that: the
write fails with EINVAL and umount walks a freed subrecord in ni_clear().

ni_insert_attr() tests only type and svcn before it sends a $DATA of
record 0 to the eviction path meant for $MFT's own data. Moving $MFT's
own $DATA there can fail and free a record still in ni->mi_tree. Test
name_len too, as ni_ins_attr_ext() and attr_set_size_ex() do.

 BUG: KASAN: slab-use-after-free in rb_next+0x8b/0xe0
 Read of size 8 at addr ff1100010bd8a410 by task umount/424
  ni_clear+0xa0/0x410
 Freed by task 406:
  ni_ins_attr_ext+0x66f/0x7a0
  ni_insert_attr+0x468/0x6d0
  ni_insert_nonresident+0x192/0x540
  attr_make_nonresident+0x485/0x950

Found while reviewing a fix for a report from slockdep.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ntfs3/frecord.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 5e744b994e746..d1e493353354d 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1122,7 +1122,7 @@ static int ni_insert_attr(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		}
 	}
 
-	if (!is_mft || type != ATTR_DATA || svcn) {
+	if (!is_mft || type != ATTR_DATA || name_len || svcn) {
 		/* This ATTRIB will be external. */
 		err = ni_ins_attr_ext(ni, NULL, type, name, name_len, asize,
 				      svcn, name_off, false, ins_attr, ins_mi,
@@ -1131,7 +1131,7 @@ static int ni_insert_attr(struct ntfs_inode *ni, enum ATTR_TYPE type,
 	}
 
 	/*
-	 * Here we have: "is_mft && type == ATTR_DATA && !svcn"
+	 * Here we have: "is_mft && type == ATTR_DATA && !name_len && !svcn"
 	 *
 	 * The first chunk of the $MFT::Data ATTRIB must be the base record.
 	 * Evict as many other attributes as possible.
-- 
2.53.0

