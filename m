Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836778;
	b=gK5mZnwHrHIdjB6OEzkbpUH8SE5ngSAYxGWRVP28a08NbxAydviU5fp75LP4PCDjZah/
	 P3dl05wa3TqD4aFW2yPXA89QadFL23WyNs+aROCoDUcY8E/j/OUxfoa2BXaHZ1lNZiaDA
	 glD+7NwvSuT/b8uzEveTO3vrzUWCW7yx1PGVy288IvoUGOt+KOj8avGxY3qNBu79QWI3p
	 8HfS1HOfPrpzw6bcMkHXpEWwm0hnYY0SQOJvosADHQofVqSQ7kpfLo/APd2FUDSlfGde3
	 gNpszgbgbZ75/kzTJumDbp1xzwh8yQDRi50iOtM8Gocn8Av8IVcIUEH5wzCBUkxlHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836778;
	h=DMARC-Filter:Received:From:Date:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=elntA9HqInMgfGBGLfIcjWAzGLiTB8hi8YB/yRIBMV4=;
	b=nWo0rfgH+pX19XMPWjT5ChVeO3a/HsHxEzOu+zJye5CvtBbXmZafPD1dXln9ZAWlfDsF
	 ozSEAUbLP3VZaNUEWdUjdlnikVvncAzD+aXDwownSIZmlgd2MWb/qga6Af5qWdDgAhFM6
	 WXXVDjPA0k5TAm9uki4CfJoN8SZ/ZiaY2pzipKI+knNiwQ4apThXg+bCuLFbt7EHHYiQT
	 Zpmvf52jYGKPVjT8j/+8D67Vw8uWw75BrhzseFCrCe7bJazaOzWxZwDa5Dq4kPghkGDUM
	 ETvVqXsmuyCS2BJGrulDK2nhpdSNW45OOHZmzbMP5On1FfCq4KBzV2rKX4OTpNL+eUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE79A606A32F
	for <ntfs3@lists.linux.dev>; Wed,  9 Dec 2026 17:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE79A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 14324C92FC; Thu, 10 Dec 2026 02:19:36 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Thu, 10 Dec 2026 12:00:00 +0900
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 0/3] fs/ntfs3: volume label fixes and nocase stream names
Message-ID: <20261210-ntfs3-label-0@snowrabbit.org>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three small fixes found while testing the label and stream code.

1/3 stops a label of 256 characters or more from wrapping its u8
length; 300 characters used to be stored as a label of 44.  2/3 makes
"nocase" tell f:é and f:è apart; they used to share one dentry.  3/3
zeroes the tail of the cached label that FS_IOC_GETFSLABEL returns.

I tested them on mainline (b83b037f934e) and on the ntfs3 master
(6ad211033e3e), with KASAN, and both gave the same results.  With the
patches, writing 129 or more characters fails and the old label stays;
é and è hold their own data, and É opens é; after "ab" is written over
a long label, GETFSLABEL returns nothing after the NUL instead of 251
bytes of the old one.  dmesg stayed clean.
