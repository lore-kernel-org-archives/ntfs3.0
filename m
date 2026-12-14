Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258956;
	b=eViJUV4VyT7dfJP61Dz9TsUbUAusYQhWJZVLV/1tVL5yFkyshbCuWy+oJgp3BkYUp+NN
	 KtrtH+IW20fkTvgVluekensdGbGSDP53h5WSGG3112AI2aX3uQL1c9SEMnqjwaXckQGQC
	 PCisb4Y+kUaYuafTY8kd5F0TDAuZFNKQ289A1sBhabEPx5kWqg3+cXu9el05CdUeDHeZf
	 PkNjZWasWnQ5+jpy7U36GrCHLdbHSbqY6moXhL+HLB8/ZyB3919nFB0w7ZlP+B+CoC36H
	 vPBBtbi7oY2drvIEa6fTR5rYVmpOYx4m2EyJtZvpsEmYuxMptDsl4UuXaF2UBbuTQWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258956;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Date;
	bh=wmf8qjFtiljVUWLG9A8IxGA29QH1J3ybv51l+X0kTJQ=;
	b=HpbTMGc/cKpdMivvjM6TCwHsE83ZNHnyLB8uB/7GaeaDIu7Y687K+HqYdW2W6jVZTLG/
	 qZkQIrI2+yzfv8eHyTyNu8Fn3DIHsHwN1CCkJndaBx8bbjYJ90oRT0TN7QRwjw2byFGPO
	 SH11KUIfN4FR/+vHSuxyzvK2MyazOj7592UZgHyn7j5PNKVPjnKZ3uf9jGqDAlxVpJtl6
	 O2TOZHQuKu4itU2CDm4zAtrUDkJ67QTyNcJgnT/2guvCLJlAmzGtopb81m98ABpVdeLnV
	 4w7IwbU/LTpjjouloHlqIYzetoMdY0N6gMQraJYzAGujIfgXvbeg+ewPiFYyp3lvn+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D68B60A260C
	for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 14:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D68B60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A340EC92FE; Mon, 14 Dec 2026 23:35:49 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    stable@vger.kernel.org,
    xfcyhuang@gmail.com,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] fs/ntfs3: preserve colons in volume labels
Message-ID: <20261214-ntfs3-colon-tested-2@snowrabbit.org>
In-Reply-To: <20261029225856.1173-1-dennylin0707@gmail.com>
References: <20261029225856.1173-1-dennylin0707@gmail.com>
Date: Mon, 14 Dec 2026 23:35:49 +0900 (JST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list

I tried this on top of the symlink target fix, on 7.4-rc4 and
7.4-rc7 and on the ntfs3 master.  A label "a:b" written to
/proc/fs/ntfs3/<dev>/label read back as "a" after a remount without
the patch, and stays "a:b" with it; ntfslabel shows the same.  So do
"a:b:c", a label of 28 characters ending in ":Z", and "x:y" set with
FS_IOC_SETFSLABEL.  KASAN was on and quiet.

Tested-by: Showta Ishizaki <zakinko@snowrabbit.org>
