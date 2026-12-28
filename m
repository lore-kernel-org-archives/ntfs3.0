Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454979;
	b=sCofJM+9lE1OlWABiwFSrJdsjsxEsJCCeuQ9F3L6zE9xWZuBg69IB4MAqKrcMGasvEXJ
	 FGvXeJB/9UeeGlTB3Wpf+O9Iw2/gqBWeT84oHDUnQXCR/WKWbOeSyakVzeiTa0gpgha3l
	 7KHscSydUKu0tbyd5rGGxbfQ6OguHAR2xEVB31o78lnKbiQzZDEf8spB8cLWrZQ0+Tcy8
	 Y3qLJFxfJUTs08ry/4R0jF/aLJHLaAYtWdFswAQ0CRueGos2Hw+mU0rFprk6DL/TaFR08
	 0gT9KChtKvdhC37HfIGVz6uYVloVCpiJsfuMoTY9U2Hlsyz7OKSMx7DWL9scnGLoDeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454979;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=/Dg0QULzgouDtOIzu90uP4qnVYsuQeKObqLqbHb45m4=;
	b=YSQPy5CmwMhBUR9S/pwa5NBb1C44Uyux4J6pIDXJPHKy1WIgfQUsTZQCHUVAhPkl+TPA
	 x2sjYHFTgoigzZrKWRFpm4RiTYac71fpbzC7zjxn3vrN+HoRg1d+BtV4OxfV0AW2kAzdg
	 MWPdEc1/f5ntaC9NBseVe2WS7iTN1elsHnvPykMi0sE/gi+Pxjsis944/uTaG4pu+83lh
	 mKZWu+oDcVRjjd++AFpT4h3I2anRGohBeGceRwmi3EoCspFvFGGPi2qYTe1BkWkZxEKHJ
	 Lrn1MfyPrNbbqivoTK8MF+kZNzqxKvGkuJUEr8U7+xxnQaNMcLI144kkamUjBRUrYLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=M601oEJ3;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCAD606A31F
	for <ntfs3@lists.linux.dev>; Mon, 28 Dec 2026 10:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DCAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=M601oEJ3
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 4347C2C7;
	Mon, 28 Dec 2026 10:50:06 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=M601oEJ3;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id A078DD9;
	Mon, 28 Dec 2026 10:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798454970;
	bh=/Dg0QULzgouDtOIzu90uP4qnVYsuQeKObqLqbHb45m4=;
	h=From:To:CC:Subject:Date;
	b=M601oEJ34EhGJZVkDEn7EvmcnupmOiH+cu6C+Nbi8tyO9abO0likXSh3WVrlt4n60
	 KVj/dVsFTT/b5DlGWGE8KE5Ql7u/xR++EKET0zaoiMeBlfaokeITBbMpcVaGogtDRx
	 zPMC6wG9nmQu7juELg6c8jmCDY2hBGvRmXhsklYs=
Received: from localhost.localdomain (172.30.20.198) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Mon, 28 Dec 2026 13:49:29 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, kernel test
 robot <lkp@intel.com>
Subject: [PATCH] fs/ntfs3: decode resident data size as a 32-bit value
Date: Mon, 28 Dec 2026 11:49:20 +0100
Message-ID: <20261228104920.9971-1-almaz.alexandrovich@paragon-software.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

The resident data_size field is __le32. Passing it to le64_to_cpu()
triggers a sparse warning and shifts the size into the upper 32 bits
on big-endian machines. This leaves an incorrect size when the
attribute becomes nonresident.

Use le32_to_cpu() before widening the result to u64 in attr_set_size_ex().

Fixes: 45ebf3c460d9 ("fs/ntfs3: account for delayed reservations in the cluster allocator")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261225043336.4bbfUMGu-lkp@intel.com/
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
---
 fs/ntfs3/attrib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 9eea81035339..15984a9bfc02 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -432,7 +432,7 @@ int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
 		new_size, keep_alloc, use_da);
 
 	if (!attr_b->non_res) {
-		old_size = le64_to_cpu(attr_b->res.data_size);
+		old_size = le32_to_cpu(attr_b->res.data_size);
 		err = attr_set_size_res(ni, attr_b, le_b, mi_b, new_size, run,
 					&attr_b);
 		if (err)
-- 
2.43.0

