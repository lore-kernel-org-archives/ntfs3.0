Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755021;
	b=ZCJlCclCsIprS4PK8rQ07vw89cTGuhArALuWCLvnTqN9HCfdbhJsDOiGIW1ePMA52UZI
	 b3d+TAmXLYr/fvJ+TPfsnwr4ZDqeXgYc8P4sCafDF/kpJAbaGWS/DuAEtgtxGaSG79+AE
	 pyH9rzeB6smvp3XGPTYARkoXkjw0V1tr00B1U7yUie7hEBmdSCR0nTYPne2Pedu7MFBNH
	 F8amPGv5m42AJcHsaHpGnosr87Kag9ABaXfe1ukXP7LtXKgK8ofzp9y6o9Fdpxquzlh7p
	 n1q9oX02fv1rjcUNptaUqu6NGKPjJnGbmlagMLvlFt03uT2I5o74O8psQgnEZeVTuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n3UUSl20KCkfRLaKpEL3zjeyDVGnSPONKnSFQhRLlrQ=;
	b=bngOd2e+Nhtxk/hHTb2W267PhV5xt9kjy10uKN2cbBlC+71hF0vR9n/swIqxSJorid0E
	 3arUEHZzILhTZw3Je8+9lTL/h65TYqTZZ2oCpgn+5By9Nm4BkJyubPxBR3aCgHgJzZUD5
	 cVgQiJIvri/NcbetdmgWJ2MYBfYmB1oTBFArw4SQviLfnNeO9lCAi/0ew9WFY8wTxJf07
	 HmlTQQksjYgE0BPxGSA1WHT7pjmX4rp5tAj+l6ky+EtVmM0t9YCZq5Ai91YHB528Ps3iS
	 LwzOTPPp7rVx8umJl8d3MHyFamfmvlzbFM0UQL2KyaWnhF5drgaVQCrvp4jSJx5lR6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hf9Gn2qa;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2E5606A32D
	for <ntfs3@lists.linux.dev>; Tue,  8 Dec 2026 18:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2E5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hf9Gn2qa
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso142495f8f.2
        for <ntfs3@lists.linux.dev>; Tue, 08 Dec 2026 10:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755020; x=1797359820; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3UUSl20KCkfRLaKpEL3zjeyDVGnSPONKnSFQhRLlrQ=;
        b=Hf9Gn2qaGetAhojtMX0RptMZJvkSjrqkuwXsVg8q0sBX12QLaC3IqqgMy7jQsa6WVI
         3emF2/1X0mq29X4yrj1sTYw02x6wWhrLvhsqs87bMkMS7FROEDOZx9bTI7J8ncqWVrJH
         woM/EdzyY4lpmJ/hlVgLXgzFfBGQW4HxpfY3KlStEr/YV0E6JOIb9wb+wxnPBkMQfYdG
         d9RkN1t/VVbNeufSDo8ejBKfZkzNVGUi6jNebDd/AjQiP7ZCdAVjaY3fww6yB7E5H30b
         G63kbrS4ntVVTCtLGdzepLuBvOC+xIO/sjRdtMq9pKfQXpkRXYdStBBrCTk8VOuCH/Nf
         fplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755020; x=1797359820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3UUSl20KCkfRLaKpEL3zjeyDVGnSPONKnSFQhRLlrQ=;
        b=FckvR+vRPbJZtSKYJ9BGSy+nEIPB3Ie48Wd2pg998CnHG/wGwgOwh/FGYnKBGjJs1D
         S6nkfSjIcz5Dgqw5Wv0/vMwAcAAwNsw9YLY1iXQHHj4rAUcHCMX4kqR7xGH7vG6ILTum
         G+XTVhaf3GOWFCHX7OxvQ31zlYpzfYyMeL2JBjdHnjbgEYSZKdjAaBw4E3dodKL27ObP
         +saQpAsuPwj7qOWu/Q6GfhhK3lJNwjatHpafxDTmKfM5O4qH152uwST23Zywtbq/0eAH
         ty/gwCqwqgoSZ9qmDAH68mVKx2qWA2hNfs7wPuFvdE15vvQZaURujxuZQl99xw791fvG
         JUow==
X-Gm-Message-State: AB4q+uG5IJF2VxI/KP+DLiAsCm8w4UEChE50OE3tqfAJoVL5hn5gVSPD
	5uP0y+k/1cFI05MWBydslmz1jcFPUTwrj2gj/AbJL2b6z6Y7pVAuOuAxYhICow==
X-Gm-Gg: AZFdTZePn/A9jdBshtABT+85dWZkSXd7scRA0+lQ5jwbp3+HF6wVWkKcC22da7Y8Lif
	WiG+G0gGsXevE5RrNbpVG6BEqm9fye6GCu1rosjlQ56FH5wV2ChMXvH6grHlLZcInLhW0vbH5uu
	cgJlH4ERBb2IkqgJMf0Ix25AtkEJVqSJSVSL2GT5aIkrVMKMBka7gcbWAfUPd+RFC4q8ElS3K45
	EFGfbfQXm00QvFsG44KP+atTWELuKn4gQwOuc9MkLYXMCjyU6zSrk5lJPtzpUBp5Ama9HjLQX3+
	oheZhOJeqkuYafFj0GfsuvL2PFgZPxRJjgf0u3brrM1Nnd3dt529SMZ4MbMg0zn2xwnMyea+ICh
	btgBqBgjNuGWr0qybcG9ZxpwDZRfOUXdRCzza57WANDvFtDWXNQN41cJYoWHACju36aUmnaCf6U
	5BZMANGUIsmr/oDrWqX51VA5UKjWO+c9u6FZt7nF/lmAWYHFJ8k1rNVRgj2+0IDAnGiT2zdzmi+
	pG5zVFkp1uB0QwLYrtOBj4nwTjNM86ClI+sAXfQZrgBXRIiI/u0HSeGG6kDEmBSzivMfYhD/TSN
	plGMB6HLWQqb8oNotsw=
X-Received: by 2002:a05:6000:4545:b0:4b3:f000:1bdc with SMTP id ffacd0b85a97d-4e04aa168femr251239f8f.45.1796755019807;
        Tue, 08 Dec 2026 10:36:59 -0800 (PST)
Received: from kali ([37.114.146.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm692122f8f.20.2026.12.08.10.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:36:59 -0800 (PST)
From: Tabriz Hasanli <cybersec467@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/1] fs/ntfs3: validate target index entry in check_if_alloc_index/check_if_root_index
Date: Tue,  8 Dec 2026 13:36:33 -0500
Message-ID: <20261208183633.76477-1-cybersec467@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e010d85b-62aa-47db-af91-fb43026c8b65@paragon-software.com>
References: <20260831142344.472594-1-cybersec467@gmail.com> <20260831142344.472594-2-cybersec467@gmail.com> <e010d85b-62aa-47db-af91-fb43026c8b65@paragon-software.com>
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

Hi Konstantin,

Thanks for applying it.

I noticed the applied commit is missing a Fixes: tag and
Cc: stable@vger.kernel.org. The bug is in the original fs/ntfs3
journal code and affects stable kernels, so these would help with the
stable backport and CVE assignment. Would you mind amending the commit
to add, before sending the pull request to Linus:

    Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
    Cc: stable@vger.kernel.org

Thanks again,
Tabriz
