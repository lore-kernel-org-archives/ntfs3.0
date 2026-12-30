Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651244;
	b=Kpsl0KNqpMbAgMNV9X7ZmLAu50FSvd55R1M4QiAxTlSMf3L4KTGCApyNETOe98RehT27
	 q+5VXl9LkbXf6ZUDYI3EB9URma13AS7k7dJeCfOaVe76jgVWTEl8XCxjmgqeL81CZlqcT
	 GS+i/0i8pSILDoQM83qd7RFpPbN3ynWV4xRIYGucq/LqR4QKmLxCPZZCn45vBLG4/LuJ1
	 eWUDY+4NEjSMVhnnWC6BckFSx37HXBIdpN97qkkaHcATM0M272u0X3tH5xoRnfEzAlacX
	 JJ74S5t7WVijgxx8Dab2Ef6glp+oJjcRLk7QFhLFjI/x47JBffa9DE5s5MQN8gPHdPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rj57BkVmUbVik2Mn3qkWWCWq54QQEMq+mjl1UrH2kVk=;
	b=twCxqoAcMRgz0L2gzRcb2poprSpy4WhIMinXsoXb3Z3J25x8oJauOwiVXCKBLvZn6hdB
	 zcAJKUCUpg5SEwF1jXig1cCdYd9Ir+vL8bwj4WN07vnTaa/xTjHG76cIttcaAQ8oz+Azi
	 Y4nufKWu0Ozgd8BGHLFYKUEi/XHVr7FewI7mWp8Va14lxTDrFces8rSS/OBLYc7wj7qE/
	 11WYBRADGZXzpFKtRC33GY6nYaNZHzMNF5iatJb5gSt2VQ0R35TidTEFYLwYVPSasHsoP
	 B+ehpSgoVmKjHUr7LMDXvsYgqBMmD9KeCeSxg7i8b0ZEtuXe/3yDlf01tKYwh8ohpTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oec8nD+A;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49700606A684
	for <ntfs3@lists.linux.dev>; Wed, 30 Dec 2026 17:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49700606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oec8nD+A
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso64122295e9.3
        for <ntfs3@lists.linux.dev>; Wed, 30 Dec 2026 09:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651242; x=1799256042; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rj57BkVmUbVik2Mn3qkWWCWq54QQEMq+mjl1UrH2kVk=;
        b=Oec8nD+ABN7oQQdcmtEAKmGb9Anix1y0WR+1zm3zgApkLaV0g8k9hPRW+wcx0pwl1T
         5GSooxYAcPZ7NczeFEE91wJ1bRjYlj8dFfs1aOqEBGZK+AW9sSsdXR9FQknYDme2ApYZ
         L8iHZnI5p6GxIKBAPm76pVWavqOekXHJHWRY2cNFeut7CDuYn2YvqzjpMz17VfAxvFt7
         2TGMet+mfTLvUudKIOgAfLh78Oxs1l1Pe4Q/7PJklj0jpm2VlBDzblAlVCYfxGWvwFDT
         fNhqOFW21S7vVBmuXS0TXftFvTRm76Rb1InJxjYhvWCPPVBwMYVe2MYzXYxIuJO55UqT
         sl0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651242; x=1799256042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rj57BkVmUbVik2Mn3qkWWCWq54QQEMq+mjl1UrH2kVk=;
        b=NvXWlir7Ss0+u6a3aQGv+AXzbb+J1WB69js9sCzf6YQlDic4FK63IfQfK4FI4838Ku
         DbJFYVGRH56cXBWbNsNzxXlrAY/4UJSRzi43r941JL/HboKu3BNCIbRVqDjbmy6QfwRL
         WNn1K1MVe6ZGZ2Qq1KHlhWnEAX4gxYYDpW2Do3pSWZtL5oPLES2Sq8iiXWp2vqjifVMj
         u0bTp/8RyR9gSNlIZfBFa75Pb0bgqRDigrr9CC10tecEOnHR1C8zLilVO5c58Dd88fBT
         YtbRuepCYUkIx7A4PNCgx4U+uYslL3JxgPY2KNf2EOUku3VlXpUWHHfU9+6JISfinh/9
         7ipg==
X-Forwarded-Encrypted: i=1; AL+hErHifJHTNkrGB/aCXsuJ+JCkyGdyby9yQYSm5SexVG83mQ49AyVAHePO+S1ktKsNjaUE3K4u0A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHAySn9ak4GVZCRSiPcLkksz7fzBNsK+dV1io15u3qbGfaApqjK
	LwG4yeO4QNAdcx97AyBsxFemnVWw1Fehno0ZNBXyRGWdGdr4zPZE1JQ=
X-Gm-Gg: AZFdTZfou11+VWxGjJoxuBn91ngnEztJSE/M5BuIJhfuoyvnAYEFOe90fL6AUH67JUN
	otm54g+j0PImYD2x92Of+kTksa+9fvpSv8W6ry0dU95ECXwns4XdOmL+LnTV6ALsSC/maIYM6Xf
	CuapQ7/90uzAjKdZG7FELEvcFASJK1oiI1HsX56Z0RCU5rfhxajbImzgn2AeGvmmmWLX+0pGLhh
	uProXpumm93mcVGzgao+vTblZn/amVBcJ4j1rirxnmRJwvm2ueGIvr+u00/YXIFm2no8JlhsbXZ
	XRSSNIYpgXe/H3Y3TbZ4OvgyRQitl8I9iVQwOqwv6q7YYBu81Ov7pNwzgIlICLyKNjgntItIcrf
	+MMb0EfkgGsQTyvBNvA6TUQtiQcIr4ntROu2+aFIyZ1FodK8pSmFZHUh1SsRhZ4/czqolghHwjD
	6LoUDbHBgYZME5nJ5DJUnbVXiVVmvJ/7stPuH7il6M3VjSGA7307GEP+gCV+S/GmoSLvYeQ7cpj
	s+oIu5pqv2L3Jn4yfmlfFOYE6Sq7oGONFWCkDpMtaNG6ryt6WUyMxAfKacZ/NRDNz/OiMNPQyJP
	Y+NXFtbQ+Zhe0moCXDSlsZDJ7MgU+Ti0FDoQDGmbX6snbPlXl9jUDputznmKwZqfCSlGza+0ytz
	/8FH9i8IHUy1IGpR+gQzp1nL3oqVvMxnRUVYVQyjZeAkuI9WyQg06vU0SfGm5nrWV3JgDk7ORKJ
	7wEiF+rY163/OsW7z5nWd207kUeOIxXF/Qk9QUjXTK5TUcOBFY0gOcjuMXWgnDJzosqKnNWfBtl
	D4BykfYsx+GqZa0Yw==
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bdcf8f8c55mr439439225e9.35.1798651242125;
        Wed, 30 Dec 2026 09:20:42 -0800 (PST)
Received: from sissix.tail48ca4.ts.net (brnt-07-b2-v4wan-169550-cust213.vm7.cable.virginm.net. [82.14.128.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm749901775e9.11.2026.12.30.09.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:20:41 -0800 (PST)
From: Lucas Zampieri <lcasmz54@gmail.com>
To: Eugene Susla <eugenesusla@gmail.com>
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	swilczek.lx@gmail.com
Subject: Re: [PATCH] fs/ntfs3: fix ABBA page-lock deadlock in ni_read_folio_cmpr()
Date: Wed, 30 Dec 2026 17:20:41 +0000
Message-ID: <20261230172041.1536718-1-lcasmz54@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261013184728.665956-1-eugenesusla@gmail.com>
References: <20261013184728.665956-1-eugenesusla@gmail.com>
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

On Tue, 13 Oct 2026 11:47:28 -0700, Eugene Susla wrote:
> ni_read_folio_cmpr() is called with the folio being read locked, then
> locks every other page of the compression frame in ascending order via
> ntfs_lock_new_page(), sleeping on each page lock.

Hi Eugene,

I hit this on 7.4.0 with Counter-Strike 2 installed on a compressed NTFS
volume. It got stuck in D state at launch, in ntfs_lock_new_page() called
from ni_read_folio_cmpr(), and only a reboot cleared it. With your patch
the files it hung on read fine.

I also ran it in a VM with fadvise, pread and mmap readers on an LZX
compressed file. Without the patch all three hang, on 7.4.0 and on the
current ntfs3 tree (1d02cfd37283). With it all three complete and the data
matches. On the ntfs3 tree Zhan Xusheng's private mmap patch was applied
too. I used an LLM to write and run the VM tests.

Tested-by: Lucas Zampieri <lcasmz54@gmail.com>

It still applies cleanly to the current ntfs3 tree. Would be great to see
it picked up.

Thanks,
Lucas
