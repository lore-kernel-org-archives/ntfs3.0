Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024315;
	b=lVmUUzY6CBRSYXmHTfKwxNuiPwuXeFEyofM3GEZUD3baBLagcj3HIb2EocejTOf30vIO
	 NUZlAfBz4Ol8otG3HQNgxHRu1vdKt4F3Ha2oxSzxSuUal4skRYFcCMK/n+nHLx4FqU/4R
	 r/eCld7jY8ZJHMIDP4ojhdXpM4nMreG+qCsKxo0+yyFSMCRpm165zKmZkamGKXtsEzmCO
	 nnFNvabPShJyjZ7ZQFAwFWcOmD+7P0B8ezM/hl48uiGyiMRhzh9Qvg/rFdHvWno19Rbi/
	 cttdmxp1Flm2oc5bA9W/bMQWU9qdquIJtIShVuhM8CijWT5u7EC2FbSQFEHzpYwkbaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7hjAK94k4gefJ3fgl1+RpvCTL21OGlLshj2TE5tRR8A=;
	b=amZDHgk5z/j9X3BeGdVBOIHeRymgW4xi5yts+bxXnYYrJVhipeVFB3LXOqvXKUTt3fdA
	 mcFu4Awexb2/8BB7ikIiXk6cLu4bSg9eWuCZYyOIRiBzWoOZRCrKoz9m7Muk4u3iVAyFZ
	 x3u9IHZh59v1gFZwS4uS1unHfemw4pen9oC458FCPRIgTZ2V2tbONXvTJ9JwxVSziRkSW
	 89r2432qDcCIGhs6eF0/iC5hm3+YdI4jN9GQYn5f9OOcwLnLPja+z6qVMSDvVsNczd6Kk
	 4NLXkZpmnpEIx5VSPH4mUGxYpb+c9U3hANPCCdeTquuYZddNug1Ot/0QC1kZCGXDp8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1PnP0b5;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13980606A33A
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 11:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13980606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1PnP0b5
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5603d476bc8so18327901cf.1
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 03:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024314; x=1798629114; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hjAK94k4gefJ3fgl1+RpvCTL21OGlLshj2TE5tRR8A=;
        b=J1PnP0b5oC/MRM1L/dh8DqJv5NWOeYy7c+yGAlqbg99gMYp7tDSwED8A0mgTuCtnlK
         iWTHNNBd7pzpQ1heZKlWmzR1iibGOe/Z6HM1oe4/gGAcq8LlA9eItKb5LM2LwOhQNIum
         Ml6VaLv3V/3aHkLK4gAhEdhNrBaVPYZnwSoSpZP/E07XN+eT/OqGCgtIX/hDVrKlkhTT
         WwpDOvEYZbyr8NoFsVAMQCFri9GcgsRgaBckWwYi6o+hR0rNhy88EVz3hDeCAJHGo22m
         ZMviDQdZFn9PcT/Pu4vnb+pYvDrgXEUdwVUmC5QCukERAPKIrVdomdduYkv5ZqTfzre6
         jp6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024314; x=1798629114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7hjAK94k4gefJ3fgl1+RpvCTL21OGlLshj2TE5tRR8A=;
        b=A5C0KFTEOYMf8AMNjTMI1amWtVnF1eZMOfktTT/LtQHd0UTPZPKwHJVw0bzCQV4rf0
         wEG9valzkQw4IL4uf0eXVXBHDhYgzsVbuu6FSTKn4HBxbN3lX52zBtvQrlj3Fzj5NGTb
         sG4oSxUdHyD9mYfbSeOR65hPJGujz1qBpBbYGKoMqTYsQNt6aZqNFwznA+rEKyD4HAxw
         90mLuc87ex7b0OsHvrjdIrSC2iXeivF9Kr5Lw3AsZi4iUS2a6NlGxmpdpwUPs8Nz/J1C
         j190sJk3iI+o7wUyCxdHuRc96IF+zKdQQ1M7lgNjLhwgQ3Wbaz4zOhm26WxxZvhLfxXZ
         A01w==
X-Gm-Message-State: AB4q+uHePoAnq/MM2cJ4bZka+IGERt3UmqNYh66TXFYUIEntIcH956Pw
	VE03YhKaz0GG+GlCnuq7uojRWyLuEnMnxly05RK//8VkdEG0nMA8KoTK
X-Gm-Gg: AZFdTZd1bCGUds4DxPBRZLvd0y2nQEXu5KC4AAlc7QTNrLYoaf54TFz+encm8UkqEC2
	oiE+TFVV25tfmLQOjzp/mDXSQxcY1a9Z7VumHa6D2rmhWR3x9GOO/k0zWgdCpFqYgMOx2NdLH2H
	ZMcg1EfK7+/ORfybeuw4tpZcweY8nz2tRussb5l55AtMs6+tJNVdWM3GnrXunS8ItTKjj0IeTIL
	31UqDadwwJIX8vHzHryzTqOiU9k/jhqi5UCAHJcGPYa5+hhYNYVDzVil1c++Vo/F8FDt+65OJ+h
	8CJt7FkFNu6GxHLJVQraKtH4Md7h6wvXxi4U53Fh13yh1p84hDgKNOf7e/THAxSLwsQb3G8qkFo
	Zsb8E2SCnXMmqP8d32VNeBT/2B6Vo75IfFfUSI4b/8gfZVTPuLQUf9MJZMH9ABvsSm2qnkWUSPR
	0NK2lV5U0NepmalEf9msvw4AOuz4pA7nDgQXEj+5CQ63O1VN0RunKzhjmkM0cupi0j2KSksN66a
	Q1Gp6lqDUf60p8he1ci/ts+NMmt+mnw/6lf2Q/mh5MSDKajBRgsYI6RfDFc5DBBa/Zj9+VWVjKG
	0IIIXhFnPNtmWbvePrqQ4oicdK1nmPQK75z/cx7pc8yMey+BOF/0swL1rEEsAMexbWIsECHOj7h
	0SVi5xC6/3aY+zJ+pU3HGDH83yBIja11LoU+WS+o+QAVR7VOPjgkrka831ed3CTMA3wseQDzNZA
	==
X-Received: by 2002:a05:622a:4cd:b0:55e:c53e:6b60 with SMTP id d75a77b69052e-5608f4632ecmr93497051cf.18.1798024314082;
        Wed, 23 Dec 2026 03:11:54 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm113461121cf.24.2026.12.23.03.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:11:53 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>
Subject: [PATCH 2/5] fs/ntfs3: keep the entries of an attribute list in order
Date: Wed, 23 Dec 2026 06:11:40 -0500
Message-ID: <20261223111144.998658-3-rich.varone271@gmail.com>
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

The entries of an attribute list are sorted by type, name and VCN. An
attribute with many fragments has one entry for each of its parts.
al_find_le_to_insert() compares the names only for entries with a VCN of 0,
so it puts a new name in front of the second part of such an attribute.

If a file has a named stream "aa" that is spread over several MFT records,
and a stream "bb" is added, the list is then: aa, bb, aa, aa. ntfsck
reports errors, and later changes of "aa" fail:

- When "aa" grows, its new part is put in front of "bb", and with that in
  front of older parts. The write fails with EINVAL, and after the next
  mount "aa" cannot be read (EIO).

- When "aa" gets shorter, attr_set_size_ex() steps back in the list to the
  part before. It finds "bb" there and marks the inode of the stream bad.

The data of the file itself, which has no name, is hit in the same way when
it is spread over several records and a stream is added.

Compare the names of all entries. If a list is already out of order, put a
new part behind the last smaller part of the same attribute, so that
al_find_ex() still finds all of them. Making a stream shorter still fails
when its list is already out of order: this patch prevents new cases, it
does not sort old lists.

Claude, an AI assistant, found the problem while it tested another change,
and wrote the fix, the test and this message.

Fixes: be71b5cba2e6 ("fs/ntfs3: Add attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
 fs/ntfs3/attrlist.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/fs/ntfs3/attrlist.c b/fs/ntfs3/attrlist.c
index b9f915125cf3..cd46be0ebab7 100644
--- a/fs/ntfs3/attrlist.c
+++ b/fs/ntfs3/attrlist.c
@@ -219,8 +219,8 @@ struct ATTR_LIST_ENTRY *al_find_ex(struct ntfs_inode *ni,
 
 		/*
 		 * Compare the name of every entry. Do not stop at a greater
-		 * name: al_add_le() can put a name between two entries of
-		 * another one.
+		 * name: a list from an older version can have a name between
+		 * two entries of another one.
 		 */
 		if (memcmp(le_name(le), name, name_len * sizeof(short)))
 			continue;
@@ -244,14 +244,19 @@ struct ATTR_LIST_ENTRY *al_find_ex(struct ntfs_inode *ni,
 /*
  * al_find_le_to_insert
  *
- * Find the first list entry which matches type, name and VCN.
+ * Find the place for a new list entry: before the first entry that is not
+ * smaller in type, name and VCN.
+ *
+ * A list from an older version can have a name between two entries of another
+ * one. Keep the entries of each name in the order of their VCNs even then,
+ * al_find_ex() relies on it.
  */
 static struct ATTR_LIST_ENTRY *al_find_le_to_insert(struct ntfs_inode *ni,
 						    enum ATTR_TYPE type,
 						    const __le16 *name,
 						    u8 name_len, CLST vcn)
 {
-	struct ATTR_LIST_ENTRY *le = NULL, *prev;
+	struct ATTR_LIST_ENTRY *le = NULL, *prev, *pos = NULL;
 	u32 type_in = le32_to_cpu(type);
 
 	ni = ni->base;
@@ -263,26 +268,24 @@ static struct ATTR_LIST_ENTRY *al_find_le_to_insert(struct ntfs_inode *ni,
 			continue;
 
 		if (diff > 0)
-			return le;
+			return pos ? pos : le;
 
-		if (!le->vcn) {
-			/*
-			 * Compare entry names only for entry with vcn == 0.
-			 */
-			diff = ntfs_cmp_names(le_name(le), le->name_len, name,
-					      name_len, ni->mi.sbi->upcase,
-					      true);
-			if (diff < 0)
-				continue;
-
-			if (diff > 0)
+		diff = ntfs_cmp_names(le_name(le), le->name_len, name, name_len,
+				      ni->mi.sbi->upcase, true);
+		if (!diff) {
+			if (le64_to_cpu(le->vcn) >= vcn)
 				return le;
-		}
 
-		if (le64_to_cpu(le->vcn) >= vcn)
-			return le;
+			/* Right after the last smaller VCN of this name. */
+			pos = Add2Ptr(le, le16_to_cpu(le->size));
+		} else if (diff > 0 && !pos) {
+			pos = le;
+		}
 	}
 
+	if (pos)
+		return pos;
+
 	return prev ? Add2Ptr(prev, le16_to_cpu(prev->size)) : ni->attr_list.le;
 }
 
-- 
2.56.1

