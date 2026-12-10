Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874485;
	b=sQ0GK9cQZwWzga7SGEolaAOrdJbsJ7PQ4dJp7VAPEx1A0Q0GD8lAE5VorNrsAJukRhTl
	 EHJjCWkj4jB+B1Ge/crCOb8mSRydDn/7Squkb9c+mbeRIauLrgbWsdk/qBthvzkgZUcA0
	 EMAgyq4zfevzHT1M+MRofyDAMKaHuqnh6oIw7IKBOdwcgbdRnlfTbc8AB4C8pkkSLmdsU
	 Z1GO0M3Le6GYJ1XL/BMC1//SNNpS4q7nHY4IPtDpG5qPse0YP8UI7Vkdb7GFvVmEXAR2/
	 31CWqJ6GLS4buITWqoM+m93ElwyK9rcXnvLlZk/wtOU6oDfrahHpO0zeoSSIJXuOQIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874485;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HMeGFT1sgqriw7ncj0urKlPTSPr13jZ0wdve2rIxcLM=;
	b=hTRTFSOmfqk4gUimlgrwzAVPNhPtuo6oq1CWXo/8k0ldKvUn/nCmXkXYO2gfld2OC4BR
	 yD4WXtmgungW1nICyf2/AimhPwcrC6/L0Dr2EFZjszgfhkehT8mlUuJz9dMXbDWzJaDcT
	 cvUWCVRFS5NIQTHPRg88hWSf7mnBBXSv2nGaYVXFFmbbvqPGarvwlG7qN4XKfHVNOLSdP
	 y56ZVe74X7pzNPYCHNTrlMQy5zpKhhnLWQ0jYhm44/ojBJP0C8B4azU5sCLWyZne+BMYT
	 Fhyz46pTTkUKGckWPNmJsgGHENCycFslGqZpJ77bfVDMmJPjBj2OKMusYi4q5ZyxULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z4uIyZRG;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94A2606A329
	for <ntfs3@lists.linux.dev>; Thu, 10 Dec 2026 03:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94A2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z4uIyZRG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=HM
	eGFT1sgqriw7ncj0urKlPTSPr13jZ0wdve2rIxcLM=; b=Z4uIyZRGSbew6KXDea
	JOolXjpsSdb6KlYw2pNsdRntvz6EEpNcbPwf7PKWUP6NffyWxwZuDXSTmMnIld0U
	LE72bOKhRpCyr/omyBauhIP5M9zc3iE1FDXfVPYj8HYoZf1jXOJYSLDBoFE3Jo/O
	hknz2llO6aaKHfTfYD7F1CSBQ=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3H4btIBprHdudNg--.41985S2;
	Thu, 10 Dec 2026 11:47:57 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH 0/3] fs/ntfs3: validate $LogFile redo/undo data ranges
Date: Thu, 10 Dec 2026 11:47:52 +0800
Message-ID: <20261210034755.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3H4btIBprHdudNg--.41985S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruF4fWw4DCw1fAF4kXF48Xrb_yoWDWrb_u3
	4kta4Dtw18XF4DKayxW34YvrWxJrW5Grn5tayUtF4FgrWDGFyktrs3trZ8XFZFgF95trs8
	Gws8JrZ7Xr1S9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRE0tA3UUUUU==
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7g2k4msaIO2BsQAA3p

check_log_rec() accepts log records whose redo/undo descriptors do not
fit in the client data.  The replay paths then read out of bounds of the
log record buffer; several operations also read a fixed-size structure
without looking at the recorded length.

Patch 1 validates the redo/undo ranges in check_log_rec().
Patch 2 bounds the fixed-size open attribute entry read in the analyze
pass.
Patch 3 rejects redo/undo data that is too short for the fixed-size
do_action() operations.

The issues are reachable by mounting a crafted NTFS image that needs
$LogFile replay.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org


Shirong Zhao (3):
  fs/ntfs3: validate redo/undo ranges in log records
  fs/ntfs3: bound the fixed-size open attribute entry read
  fs/ntfs3: reject short redo/undo data for fixed-size operations

 fs/ntfs3/fslog.c | 57 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 55 insertions(+), 2 deletions(-)

-- 
2.53.0

