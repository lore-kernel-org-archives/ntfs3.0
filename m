Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181348;
	b=xumVR0ndRgPWZAmXkSoFmMjJjSZ11t0/IaHFyrTv8yB2NnvrDr6/PkiA4aMwQReZq24F
	 OBbgnS/cDRYfbHLT77q04GvB3gKicSdWnLduAHli6n9ha1FhYhbWOCLJDjA5+Rx3JPqo7
	 K1vTmp1GyifJ6mGJ/BlUuK6xBRh3F3HxD9s0maupc0p+xGjE5wOpZRSIaCcwyzvNe/gsU
	 l4a5wb0E/9YX1ARZJMsnaaklFha0Do9nAu1x42osnWTOdMpSV6T7bfO98rOhIxD2orQyz
	 s6/GvjA2Q9z+TOEIgpnHsWF0tmBvqR2U/9/26sfiiuT+nD8O6CjQd0g+5rv4pFE+Aew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AEVTEauXaRFmHoBY4NDKieh823EWeUmEQ+QkpaW2zQ0=;
	b=GeNBmP+QD44tD09j1tkg8e5hFTRMz1LGDPQhHp+9lz4eN8Jj/BwMVDgFU6Vh/FwSAyOg
	 SJ606QKgJZ+btT6912ONAeISx4Pn7TUVXKdWeYgFjRKGNIY4Y6DwBIyD/If6bpZth89x/
	 F0CRfTPSxYJ4Pev6oYqWrWo6lfyTCL7Vgig5yPPr4VFgdSRO2jAbW4kT4VzY4XqeLmffA
	 VYCU/MknSGKD/LUhtXh7szCeCLkp0io27I+Zi+ifyTLHaR6R9B0mb+CUQyUyl24C8TZhj
	 /z/9+cZYS1LZgYXIfm8WjlxlnPpSYsGhK4wqc90EvcoauseG/nV/NJTW7f+KsAzLB7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNEL0ouE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3706606A333
	for <ntfs3@lists.linux.dev>; Wed,  2 Dec 2026 03:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3706606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNEL0ouE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so119694965e9.3
        for <ntfs3@lists.linux.dev>; Tue, 01 Dec 2026 19:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181346; x=1796786146; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AEVTEauXaRFmHoBY4NDKieh823EWeUmEQ+QkpaW2zQ0=;
        b=fNEL0ouEmTUWyHxtPigMk509CdI+5GJPmsWIokIbDEbAGGuVv2BDaNXdlP5z7F7eo1
         Y+jxOTeMQVdDv+qiH7+vPECfBcyQR/IBQfnqqGc8w8SjH71woSvPfR8K1fCoZ1qG0CVD
         6f6CwAMbrDYbVDY3ASr1pRWTbniy+HUmlvsL9Fn9ZW0bEuCtyzmcfybmwLXpMnpCIqZb
         jMPdSn57rzO9necCLZhl83vJ4ZhC1kKL/FdGjbFQzqq1FRuBOYi0V47eRuiF7l4dH3Kp
         E3AmA7Ci6MbkbbicGROlv2c6HOlwyQ6tpayeWaRH1NNPiZk7DH41z11KEvpNx4CQp1Uc
         59uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181346; x=1796786146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEVTEauXaRFmHoBY4NDKieh823EWeUmEQ+QkpaW2zQ0=;
        b=obbcGT5rZ/5177Ka03RpYVsUfynZDPuqfDL+x2/o33gTbfyvMNdExkM3hYXjy/zSNb
         X3KAmJ2tGDRiBH5l0ZzIRuKQcn3lz9DXxqY3pRDbtcmacFcSkfEspf11UQyZmFjB8wgE
         QuS6V+xqs/fqhL1haEhSjU2cemslK+Wxw5qAR5GQiSVfJzhP9cFPjiY+CMV1rqO0hk8i
         4UnXVD1axwDvRK6yRnYnv44/hABMTAeTjgsz6BOE9ARdgHsVq1ILHqFahFULHeK9iegc
         2spjuQTlcFiGgKyx81eJniDeKY452XPkWOKhwFmA37xsQpEPmS12OfpOrtbbZw8ULpME
         Zv1Q==
X-Forwarded-Encrypted: i=1; AL+hErEP2lxAW1OPBLhfYLZ4yL8DVbpHAtA9RNqtPvMbuiBigJqEUxB9BshnTvQEWg8Ud16O4b4fGA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8+Q9c+5+OfvakD2tUkPjzEdOvNBeQScRWOLLKn6di8v9EgDWho
	gXgK71L66kffnlEra7SO/HbT6ASuo1yWFSL4IJmr4J08KToYPQ9IhQDW
X-Gm-Gg: AZFdTZc/CH2WYUh4rpj8hd08QTgRYkMw9u9+8HSrLwf7BWkxrtmC82l9MkYA4PRHSpB
	KvvANuR1lr2mmkMaujfvV0xu8Nv6oRMZrVLP4NifaJ0pJiOY1h6VzOGH0lIQ1793aILJqLkQN52
	o5ORq54jGOpvDLSJ/WAYdPycxERTZ2SfFZiQacu9uEkip98sro+vjDYO9F75TuooHc7wWEDrZIB
	QsK054hi6sQs/ClTLFCmyszY1hdkKjzWjbTNzpgXYL/9cXp2xH6IjeWRlOD+fdigWhqlPhffkKq
	VQmfNObTqbgjtRFwCDH65HsiO23/3AuajUGEYY8r7DfMfJcXMj3NPdNjTlaa+wQxGspQW2mUBPn
	apJ6oUnGkmE+EF4D0MG6RSqe0KRffbHPzSMSw55vMnZqgN9om9dazOz+DurE77MD806VhWQ1Gio
	moFKYK2yxZ0vG5Vp1Kbo7EtOOCwBpGTtD9wuGTawmeEeP5zjW4X56UbG5IIuLJt1DJAOQvQUpP0
	DHqIJNz84DK1mZtEoX8e58CVv0CO4EF+or1zyrFz/lxImVOMqNrGRdOcEstGTCjAMDxDyG6ak57
	pCjANE1nMq9UI7DX0DZ7Al64lDvX3GvXZd1O9A==
X-Received: by 2002:a05:600c:45d4:b0:4bb:5df4:685b with SMTP id 5b1f17b1804b1-4bb88926da4mr784344435e9.23.1796181346193;
        Tue, 01 Dec 2026 19:15:46 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:44 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Subject: [RFC PATCH v2 04/22] ntfs3: Use MAX_BUF_PER_PAGE_SIZE_MAX for struct ntfs_buffers
Date: Wed,  2 Dec 2026 03:15:07 +0000
Message-ID: <20261202031533.1665444-5-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so PAGE_SIZE >> SECTOR_SHIFT cannot size the bh[] array in
struct ntfs_buffers.

Use MAX_BUF_PER_PAGE_SIZE_MAX, the number of 512-byte buffers in the
largest supported page, which is what the old expression evaluated to
for a fixed page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ntfs3/ntfs_fs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 16e7eab3e16d..c742a2b9525b 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -130,7 +130,7 @@ struct runs_tree {
 struct ntfs_buffers {
 	/* Biggest MFT / smallest cluster = 4096 / 512 = 8 */
 	/* Biggest index / smallest cluster = 4096 / 512 = 8 */
-	struct buffer_head *bh[PAGE_SIZE >> SECTOR_SHIFT];
+	struct buffer_head *bh[MAX_BUF_PER_PAGE_SIZE_MAX];
 	u32 bytes;
 	u32 nbufs;
 	u32 off;
