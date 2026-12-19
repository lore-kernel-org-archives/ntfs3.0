Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641915;
	b=VliGX1TyS7HNHu1zCJ9LbmBTKszCjrlNGXLsOoKzHQtmeVb9S6pDnVUOgsNIZayZCxz8
	 HB+H+j1XwSwtcHK4rDkiA6LpCeGOEtAHJqK29qGJHX8ixvT9rtOcdgjft67ocRgFv09iE
	 4RdBogqlWSBcCdf+VrhKubI8aElGyRtglz7X0zEeDECiQT0ZxypnpzcNZUotXZRO52a5k
	 8G7aQRkraB02ldjy20l949PDCwhuq3E8ZDAN98eQLBM1lSOJAp/7y96g8tDVrliFhoPG9
	 5ljp3OhO0JxKgV+m8EFV6sNz3IQPuQ+myBbxbK2wQd7LU6L3NKfx83mdaqGUiqOr1gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o7VtjJdgILPm7olWfsZS3lOPACBNEv2uAAqkNvtcVKU=;
	b=0stLMX9jNkOsIHXhoaavND3/P6ii149wj7tKiTE7RUwBZHj03fuLpOnAFxrg6RERoFo2
	 OBCRAcsMoDrgXGY1cxZKmpq6ugQ4gjOso817sdk/BD+tPmPak13ezGTFDcqx6zJcgFUBA
	 O3Wz5tUKqkGqH2TJBolGaargF/nCBAawER8fnMHDFweKg8iUVcQ5Zoc3iJpYmX0gGdRG1
	 J8H+1nurkmfZXdMlU09L7pA4BumYRuhqtfeYyLxTACNKJVHJ2gsBxQ6HrQXiA3NXQgqdm
	 UBqkel15qqHgvRsNk5/Oy1pEeO5QcCM/igFgjXGIPZsBJES0sQlj6pxHfhLYRdA6ofQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHE8mXV9;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A779A606A331
	for <ntfs3@lists.linux.dev>; Sat, 19 Dec 2026 00:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A779A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHE8mXV9
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94de109e147so154362485a.1
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 16:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641913; x=1798246713; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o7VtjJdgILPm7olWfsZS3lOPACBNEv2uAAqkNvtcVKU=;
        b=hHE8mXV9XyAEIqPA0bfdkxZZdfUUIBo0eYScOgjgfRPwAl3ajvY7cRxE4tKZWsR3xQ
         3Qkj6G94ZWd9b77xWaVaq/mzM+pP64sO7+NClW2esh8082eH5ozoggdFWhbTYGGhfXlc
         n6sfw4asVIqVhJAQqS92ZzaXGgwppJAWp2EdBabCywbyXmBtMsnSw7JZV9vKTGUM+e+w
         kuV0CMPm9zuclejSHlwCLhiOzbnoTZ9HBZH+a4TQGVxF4HsiZ06v+ppbkZ5NVudt9MXq
         B1Llaun9ngKsFcgxpBLodJv3ZMRRgED6OMHff07CHjGXQAblQKRk5wYDhI2AIwNYmDPA
         PLxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641913; x=1798246713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o7VtjJdgILPm7olWfsZS3lOPACBNEv2uAAqkNvtcVKU=;
        b=Kx0/ykfR7RmhnAyCWj0gL5Mt4aOhzzNYULxyecMrR6/V9JmUlvsgPiDi1fqTXxJypY
         DNUsL0RvGAoHcTxRg/vznYTvvbOze9akXtZG9GffEabsCfF9a87TMjOXL902J/whjVT3
         MhQwBbSMsKgYERhhz9RmbnfmEeC52z2uiVju2Zgjl00BUhmwpK4xgp5Ys213i2srp4rs
         x9bW+N4ppeYznmq/+y89ux7xwLlHGZ1UHvEasMMa5gX/Ba4b4Pl4Av73gyHPMm7wNrn3
         9W0a7+2TD0msl4QFYUNG2Qn1cWflg8gikqvjyQc9CozfMMsiRi3QOaBC3DZMCPCWVu9i
         tfwQ==
X-Forwarded-Encrypted: i=1; AL+hErHQydzLVVpqDGZUX4JvIwsu8R2fS5AQC2GGkuchILuqrCZgDh+RZcTz1bAXwDpVjRNIvc+fBw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHB3+fIBvqMr5Msq/YG6XH1KXxcOQKCVvQT0hZz3HuAlsJg/88A
	iHwaRMIxu90Ptpgu3GRTO6RLB5+eQYOvmZjiLxVFxOGYMJoPLv+sFvvTaD2ob0Zn
X-Gm-Gg: AZFdTZc13MuLwFM64sBb8kDJQ1Ha7Ujq26Y4L7BeAvHCiRvFHyGCa+gOeNgUEt2bX/e
	1po3M21NXifk9LN7Rs7dpipWhQ7kjqiKikUCgUHlLw1TKBHP6fTr84WganWtlXVjnZ5ajBtlgmO
	XVcwb6swJaKVYO4huR3iUw1YB8M4xhS9RF0IY0OEbJvEdOkFytX1PhFAAfo9VD2ERQ8pc5jULyF
	p6H0dM4jzL4z2nOBvK+lSv0oGldLOoDpdXGnQDTXToRw5P/NebtApMgKRVrhxLmnie7wAzN+KGy
	ud2gQ+nnK6DF4NV0E0hb8AeZJMA4bmDFhiVn5/UcAL7ESpC2A0IGSYF3n8kFvyb38BIjV8jAFyS
	dUSdcIEuyZZPMfRIBesOf3bBFtrGmW41VLRf1dq9QsPAPnqN2SDbcaVfbpuP8IOj7OAhiB2LbC7
	cm8hDJqQLUK4zt9g3Fr5fUfomI1fW3iNAzLKjhZWxr5JJk8b4ZKjGG46t4ud7Cfb5xyHx9sBw6M
	RJ76Ye16/BGtTnOteZI0TriSWiTgC0qnb0rCvXtd3C+nbS/DhKozLIgsHVeo8+Z2YsfpK4ODTah
	rPT2moq1/z+jmdTdnIeI2V/9ZpIIb6lmoo8vAklKnRRA4Jd9N3xLX6CraoEnepjgAaPnLIorjuK
	MlCE5I/UYRJmqAGe0v5kihuoOavR7QIUP9ReQULJD89GpXdmlBnWjGgdX
X-Received: by 2002:a05:620a:bc6:b0:94c:a0c9:4daf with SMTP id af79cd13be357-951df42e5a2mr56949585a.31.1797641913609;
        Fri, 18 Dec 2026 16:58:33 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe1709sm16925785a.37.2026.12.18.16.58.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:58:33 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christian Brauner <brauner@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: keep the current mount options on remount
Date: Fri, 18 Dec 2026 16:58:29 -0800
Message-Id: <20261219005829.91429-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261203212049.31360-1-evanfengff@gmail.com>
References: <20261203212049.31360-1-evanfengff@gmail.com>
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

A gentle ping on this patch.  It still applies to the master branch
of the ntfs3 tree (6ad211033e3e).

Without it, a remount that does not repeat uid=, gid=, umask= and the
other options puts them back to their defaults.

Thanks,
Yifan
