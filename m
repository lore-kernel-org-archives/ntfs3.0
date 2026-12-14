Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258952;
	b=4hbTobGSctLMImDIsZWdUGdFYrzIR945shGaMzJoBNLTXwoOfb9+NuaYFeAuRD+L2tJT
	 f3KUp66OILSdv53Fs0RswA1baKGquKSxWEz3kmwtMR94l2+e9sFmlHe2uw8LpxkBZtx/9
	 3/E/8DQPIelTumFT9hKSK+cAaBoqb5dAtkaWiZEjQJVAtDTjJ3gfFPKmTVgVWfqlTkCPT
	 udVwo19XGdGjyyDiXYslpEcPlfEHdrdGzpYaVz168ndle29hIU033hQn5ViAbfVviWogP
	 2yC0AVXGSRAtelqE0Unsld25262iblW5I2SPXerWpOeZC2pM3wIoQrZxh1diqJXnOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258952;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Date;
	bh=HkCc2BaXm1bkQxCnCeQoBwpH50BXlMqGNwGFjLwb6RA=;
	b=2aCwmOcEcz4KVP0WXGlIm/IztTEmFken2z+EykGOf0MiFT7wHukfIQPt49lNRMEgOeFc
	 8lrLhoBDOZb4VzCbtN38TrPoskvGOtI2ztkvoXHGGvxSfP8vYoqiRZGW4c56gz55BtGZr
	 XqhsOW9DB0coqMQmnKOOSrco32P7KF/l39P/fHkBdlpPR9Ctg66toYtRIW3f5CvqhcWq5
	 AR+ollLXhTv3U/7WoP+MsOG1IBVUjCvgL2KoTO2dGpVdEQrAxRlpbxaFkOKOTmtD67+w9
	 A6XGEHZ7bl+SACt+iPcDzqCl8wfOuHI+VoZCZKiPWbVBQzg/JfM8B71X0qJGUM5ZvEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAEE0606A32D
	for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 14:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEE0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 76D6DC92FA; Mon, 14 Dec 2026 23:35:44 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    stable@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] fs/ntfs3: preserve colons in symlink targets
Message-ID: <20261214-ntfs3-colon-tested-1@snowrabbit.org>
In-Reply-To: <20261029203457.59990-1-dennylin0707@gmail.com>
References: <20261029203457.59990-1-dennylin0707@gmail.com>
Date: Mon, 14 Dec 2026 23:35:44 +0900 (JST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list

I ran into the same thing and tried this patch, together with
"fs/ntfs3: preserve colons in volume labels", on 7.4-rc4 and on the
ntfs3 master of that week, and again today on 7.4-rc7 and the current
ntfs3 master (6ad211033e3e) with a symlink series of mine on top.
Both still apply, with offsets.

I made 43 symlinks with a ':' at different places in the target, some
of them long or not ASCII.  Without the patches 34 of them read back
cut short at the first ':'.  With them all 43 read back as written,
with the default options, iocharset=utf8 and nocase, and again after
a remount.  The same goes for iso8859-1, where three more targets
carry Latin-1 bytes.  A link to file:stream opens the
stream rather than the file.  Creating, reading, listing and removing
streams gave the same results as before.  The kernels had KASAN on and
nothing was reported.

Tested-by: Showta Ishizaki <zakinko@snowrabbit.org>
