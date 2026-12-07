Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614013;
	b=bhsE5drzdS6SL+GSTuYa1dQoSoU4t0dARXYGPNMhqJN5h0BGJN8jLAO6RH/Ne5Z1yIlQ
	 MKJGznmF2t3u8MyESoywhzvpLFfoAUn7swQqLg6Ayhog2vSsLKOfJ8pr1vbjybzvyelqA
	 q7Q8hAmpCscRv9AIw0eNwNlC+RLAMoNYGqHU7Cvt3UenptaqEiIgsiJAbqbUadoV/XG+0
	 W8hhtUDPupRBDGlKmXjFVTmoTAkWc3Stw7vLYa9g7g7Ot2u5ByNulCcBMWIyq3I/xgMdu
	 2FeZobBX0Qexg2vL4k8SzBFiTAs9m3KEreU9Cj/gwfn/giehKcjGIlOmbVCk6iD7ang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MqL6yoJgdaT1b9vJ6TN2eo19tLbpXZRM46e5g1M2gUI=;
	b=FrHhZTZ5zvNxOn0GVFRCMLt4LLIXtHsNQrtvNsnmLyG01WA8gg8GZzd8WaKhigaAJPCU
	 8v2Qpx65qVwRQQZLfnZdz5Iwz6SLMPK6B/BsEN+dfBbWgIpz6SH0urdDOfgdbE8cOzW04
	 DBcMWeTnpsp8XSTe2ojGWEwIT6c361T4NBQA/rDZAOefXzDBHaCBakYNHHkkB3/Bq+igx
	 nVkrvMdV1F4+8lujbb08QTNlUJqANwFWEKcWWoDFSYaD+UcX5ePYb33PtVfaIMAMF7lrj
	 EIoV0UYN/0dy6S8a15lbxFV/gsl/1badrqv0h1sES5CqgPGorAmp1YFIDcgKa7Guj7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=e04jktec;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BBA606A31D
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 03:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=e04jktec
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so1503553f8f.3
        for <ntfs3@lists.linux.dev>; Sun, 06 Dec 2026 19:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796614011; x=1797218811; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqL6yoJgdaT1b9vJ6TN2eo19tLbpXZRM46e5g1M2gUI=;
        b=e04jkteco8z4+uWhiWUfKRpFqASB9t74VFjga7M5R7ZXUMumN6K+cQcubNSPdGiRdT
         UpgdRB30rzXGPeEFTwvm61BVBTx54BpBfTT35pA/pIAOW7K5uWAnrM0NXlHYXgo+mGbW
         mpZB4YFXSU+mNW9qxBXaL50siOzdGZtjPwR7lEOwZpvICXgEGU2sg8x1q2r+JXIpo/tI
         6bNJqAVhOjL7CsfrdNLzuVD9mZQbeJcDlpvB0owHa2D1/EeTs0HaInCrLZ4TzL9u9ARp
         fjGlk2r5Y/kqdDfSqlVTOcW/7emY3JIcx+oigchzSxrcn5PhbWydYSB1q8Eie1Nr1GU8
         bnMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614011; x=1797218811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MqL6yoJgdaT1b9vJ6TN2eo19tLbpXZRM46e5g1M2gUI=;
        b=x3tjMtZ7zUdXNhYXqIhgMJT2YLMx5gGJBZPjCxY5qjuEExl16MLoZveIbFDeBxoxAw
         K+XajgDHqoTFuEsbMV145WgmJm7MofKoa/QpKRPuNnNRl+gSRHj4Q++6BEwdXdSffa8l
         /T7EPjlWrEy14rqa3L1Bn2SdQClF98x6sq4NBIFDzT2KenJToiAHNZ/u8PxzpuoPa1IM
         TI750IiAjwIZCCi9+dA0lOMhavCOZwDZ32X6qXN52TquIoZhoK7SIvLhu/Jr82NL5q6Q
         c+HxXTuAa3ybqxqEmRKKvDXYIdVdvwzqy+/q3QVWe95xlslGQ3oAnrShMLwP3v67mmTG
         VGjQ==
X-Gm-Message-State: AB4q+uFJRCa7PL2epsgRoAx7E0YqqfnSXGUlIA4njrmxUDUj3muUYvkH
	igZi6McahByvsWUsSWf8Q22ocaBVAFbBCzvi0KTovuWch9Oed/3qaBY4EsJ9EMAP5F4=
X-Gm-Gg: AZFdTZf5Zww/PvtM6nIBQTzOlsoH8SE1WnTBITvoi8+5SavWBxxL+7+5rnDy7WGl0Oz
	tgjDYDpIFifJM8KWmnZWGAcIApXyE2OYZvXE+xWoGchFRIibuSd3aAtVQZN93j5GVgCWzz5V8A0
	Pi16yWTyG+zhZNPTk36zyK0n5cXHvjnQTMKg2EqP0lqh0+YM3qrfPNkrhKw/qGOXqgEwa2q7lPD
	Nx5heI9LL3Ry9k003cwrNr5VBfX0i/mG2Mr5R0HzGHdRrWuPyywsHst1Z2RuXdYX3/A5IOnXaQE
	OATEqhPFE1KoTiKhzg3a2UauspOCLjaYOJRqrRFcZ9K1v/67LmEscrtkCWfq8XHvX8+A0M/Oon1
	AQo3qSwDBzFrP26w88Xs1BzV/wlhma31A0YFY7+BljIn2xFMiedCZJ8tURGVjkTniqGNhiCzKk7
	89KFpd4KXT1yzF8JziF3zg5AnHAGMj/OsDb47zf9JzSKpX07GmQ1V4wWmCE4Bt5VCVJEg6SMst+
	NRaM+foF0Zk6+1WYVxiAAH2INR+QshkzOmDMCMUmQkgA39qVWs0whnyGzB8d5pIuuAWxlfpjDZO
	oge0K4dYcmdmuo1+efjjcnzp
X-Received: by 2002:a05:6000:184f:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4d1e8dbd2efmr17399708f8f.13.1796614011117;
        Sun, 06 Dec 2026 19:26:51 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm22184819f8f.10.2026.12.06.19.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:50 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] fs/ntfs3: check the next index entry header in check_index_header()
Date: Mon,  7 Dec 2026 04:26:24 +0100
Message-ID: <20261207032624.2697939-3-amisiurov@cloudlinux.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
References: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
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

check_index_header() walks the index entries and checks that the
current entry ends inside hdr->used. After moving to the next entry it
reads that header without checking that it fits. If a non-last entry
ends exactly at hdr->used and hdr->used equals bytes, the next
iteration reads past the end of the buffer.

Check that the next entry header fits inside hdr->used before reading
it.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
---
Found by code inspection next to patch 1. Not reproduced: this path
runs only during journal replay. Build-tested only.

 fs/ntfs3/fslog.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40b..80af6e3 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -2692,6 +2692,8 @@ bool check_index_header(const struct INDEX_HDR *hdr, size_t bytes)
 			return false;
 
 		de_off += esize;
+		if (size_add(de_off, min_de) > used)
+			return false;
 	}
 
 	return true;
-- 
2.43.7

