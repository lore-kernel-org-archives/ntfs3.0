Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024314;
	b=0RNjVaMu14vf2xcZKj2tX09DxZQpbw3o4IkN7dwE2+ZGS6nO1kQxYycxCv0eiNMiz+mq
	 Syt2Uhg6NKl2Ucv/Gg2Ka54lvesukM8XFzmdaSRON0V98dmMPgR9ZH0btiLykhLgnaHam
	 ae/CjudLvekYChF1MD9A3Jsh8E98B7Ez86FM8Z/joAm83FoYNW648ZIhvggTvrk2P0LD5
	 GOsD1L+h0slxYY0NXGpj4J6y36W1ol2tBogogrsPdcyAdOkej7/t2Y42fdxxtfHOxMndf
	 d8QHl8UML2a0HrfcdJyPxvaaOmD2mMY+CYEb9UmERqtl10p+cPVwI7CP5eB9qHvuePg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YachQewflbwjg9wIKNMhcVD6LCS21bSzJuGvbYuXqwc=;
	b=FI8zfXY0suSOOEz4FHwDaHdKEBMAPqfOfY8qW5+yt9RpLtk7JgvCqGV1zXJxxn+vS+yu
	 zDPR+j1s/0mJWnllj4yftH7k3EOj8HUO2StLlFV35Dctm7MHAC/nX2/2LuI0Y1t4C8wYH
	 OdNTO75ZFKbOCuhS2MSPChECwpHzSjE46FJ66oHXa90ThRKRXUV33qNBMg0UDvzr0Mmzm
	 B5k9n+qud9rpC1k+WMNQjvw32wwMeqjaYIYJLD1vLt19lQt+gwFnYx4wXsYNSZ1o/LNx1
	 JIJPsqVSL9OpEz3SmraynJnRLSrHPicjzoaKgfjM+jpZikD0jRuTmw7tT5o0BhZiUOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXDYTFZE;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB2F606A336
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 11:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB2F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXDYTFZE
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56077e73778so16015131cf.2
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 03:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024313; x=1798629113; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YachQewflbwjg9wIKNMhcVD6LCS21bSzJuGvbYuXqwc=;
        b=QXDYTFZEWWoj4r87h+62Yo4T+Hr5nOm6NCpwv8JELGOCxid/rKNiNM73Vvw9Wf8EBL
         DnbdyAPJ/DQZFqVGGJinnlGOqxfA2GmX4Vy+43GkASmNYfC50LjjeSGYRR09ZEpbxpN7
         aEAcDj4Q5E+jHM3sLFLiYfzA0cd+rXLFgATaki4pmz1xeA2ZZT603waapHWk57nZ3hag
         4m9NK8RdC6mMSDU7Vwqc+oT475LH9+trPqZxjOJkV6GdVhUPD1g4WGYALHqPbzWuvlS4
         G8OsX5xSVghTQIpiLU5d/sPH5J5S//PwVkW69vn9yOMQwgP3C4eCu7xO9GWuy9smwTlX
         tzNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024313; x=1798629113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YachQewflbwjg9wIKNMhcVD6LCS21bSzJuGvbYuXqwc=;
        b=qaoIHx+XRuXWs8d1q8neHQwlUHx/zNhpGQasULUjf8IVp9+4HOC+rDhhmpCRvBeHoI
         md+26oIAui97ycXZZbPYOAi1E7b4YfTQyNSiMauJYsVJvBqxEzBuKEU5VZukyPtWRouK
         qDsPdrlME5o5ePPdWvAREbuCJ9JRhvMHto0Mii/3aMyVH18i+QNGhlc732R6KhxVWVtj
         v2RyVCW/ZZFqix3BHXssyIViMRiNCftb4+rCdm1XvPg5p4vmAD1J9p8gVr1TW3uZW9At
         FGNAnM7zAi4ZBL/32WA9kp5ev5u1FS2W9yROsxdB57/rq4K8JiJxN3BELRcocB3WjoXZ
         cj9A==
X-Gm-Message-State: AB4q+uH//i0iBr1BTkOp+2rDrsAunOj88gyxRWuV/Kqa42ztKABQk0FI
	Wn/wWTj/ZNSiICIZCQo8SCAr0zpfs1o2tQpuK4g8MY7+kyMwH5lV4aYq
X-Gm-Gg: AZFdTZf+XIravyEkT7SdCCnju/kCyCA2zwpP7ePMGBlFnNYCVD+bllK0+gG/Oa7SgEp
	qINhzBytsNIovXfDUz8tj1dsdpa3qUmNBa4yoVDNUfsIcnq6rtuoAMpkQDNoiEXiCcJwFkt5dry
	Nrw8RPhRcdP+Amp32JrQw0Mbm43uFnbCk9eRVvDNUfiIMon4VD2zn8Wn+zN79HONQjXHSZx0qmT
	B7vUV7fDCfdw7/U4wRb4tvTFZCBxGo64+Quv9pqfA1LqO8P37LR0CKmEC3fy5AxLE1McwDRLQbB
	aE8OM9OVLxl5ecKJ12cVLpZSMQ/3E/9FT7xpbFz8PdotA6bvW70+WfULXa6rB88dbgcjXD+dgsF
	pX9tlWh0PeCDrbeOp49xMxCJBYLjrYMI+Zc+6W+iiHX/KiqvCpe2wg/Kbi/xdw6XhIC0wzNuu5o
	RgqY+1sUa1ovWmA4gbg+MWVJ5HP93dswZFJsIPCzBMp0YT7x2/ytlsrGOIzLL/qtSsrAi7d4ymc
	dsfmXUzOHyuiB8DyuspaGzFrsenAoylS5U5AhZusAaG3t39uJEaKHY97R28dJmmRwrXWZnQyYiQ
	Wdt2cglb8UaszldtcUTfHu7GMhnlybry8RB/3kc9GlSIPaRzV5xwEiItquPL0vUt3krq5qWGJB0
	w/hcNV0+Z9vGKMfSVyQMxVIDKLTyNXNnZ/CKR/p1vsIo3a/UJDnWG
X-Received: by 2002:a05:622a:593:b0:560:8321:d5be with SMTP id d75a77b69052e-5608f47a241mr81548851cf.38.1798024313003;
        Wed, 23 Dec 2026 03:11:53 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm113461121cf.24.2026.12.23.03.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:11:52 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Showta Ishizaki <zakinko@snowrabbit.org>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>
Subject: [PATCH 1/5] fs/ntfs3: compare the name of every attribute list entry
Date: Wed, 23 Dec 2026 06:11:39 -0500
Message-ID: <20261223111144.998658-2-rich.varone271@gmail.com>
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

An attribute with many fragments is spread over several MFT records, and
the attribute list of the file has one entry for each part. al_find_ex()
compares the names only for entries with a VCN of 0. For the other entries
it checks the type and the length of the name.

If a file has a named stream that is spread over several records, and
another stream whose name has the same length and sorts after the first,
the search for the other stream can return a later part of the first one.
ni_find_attr() does not find the wanted name in that record and marks the
whole file as bad. Reading or writing the other stream is enough for that.
Then the file and all its streams cannot be written any more, the volume is
marked dirty, and the next mount is refused.

Compare the name of every entry. Skip entries with another name instead of
stopping at a greater one: al_add_le() can put a name between two entries
of another name, so the entries of one stream are not always next to each
other.

Claude, an AI assistant, found the problem while it reviewed another
change, and wrote the fix, the test and this message.

Fixes: be71b5cba2e6 ("fs/ntfs3: Add attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
 fs/ntfs3/attrlist.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/fs/ntfs3/attrlist.c b/fs/ntfs3/attrlist.c
index 8710560cf294..b9f915125cf3 100644
--- a/fs/ntfs3/attrlist.c
+++ b/fs/ntfs3/attrlist.c
@@ -217,21 +217,15 @@ struct ATTR_LIST_ENTRY *al_find_ex(struct ntfs_inode *ni,
 		if (le->name_len != name_len)
 			continue;
 
-		le_vcn = le64_to_cpu(le->vcn);
-		if (!le_vcn) {
-			/*
-			 * Compare entry names only for entry with vcn == 0.
-			 */
-			diff = ntfs_cmp_names(le_name(le), name_len, name,
-					      name_len, ni->mi.sbi->upcase,
-					      true);
-			if (diff < 0)
-				continue;
-
-			if (diff > 0)
-				return ret;
-		}
+		/*
+		 * Compare the name of every entry. Do not stop at a greater
+		 * name: al_add_le() can put a name between two entries of
+		 * another one.
+		 */
+		if (memcmp(le_name(le), name, name_len * sizeof(short)))
+			continue;
 
+		le_vcn = le64_to_cpu(le->vcn);
 		if (!vcn)
 			return le;
 
-- 
2.56.1

