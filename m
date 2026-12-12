Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077049;
	b=SCgTerPWOLeKRwYLPURJZubOJi+H9KymQ3reM9RzzqregkYpqOlw8TJIVWZrlLmFvI2+
	 SzMBBmDOaqRa6bcE4mBIzNmaxW4sFUumpK8JwXbsBMBDxdY9646M/fcU3fV8Wr/GdGyA2
	 TWn0iH0QXQ5lvFW62Wx29sbWqcU+5TeOgnypFYPjtvuGfzqTYx4REoM3/j7HtBfi3XJYg
	 Zz6RvgYoIzkZAzSDu5KDuLxD7e6ZPwAykxJUf62csxh3Fvb1CfB77Na0xVC9ttHCox2cb
	 vHy921etCWtL+MBm5xggEeljJbMD15rkUQmRHY9KukCQ71LaBeerJnGLBoKYT9kafuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9/JBfkkAHuHas2CenBbcLr4A9m85Op5f5X5xft3Uzao=;
	b=s4pgnqz5eWxmEzhm1B5iLNhTqbyNvoPfMCtI+MR/g5kOZFfjoSfaslxdT+TLzdXr3pRl
	 NJ1sR/19AGBvjudyI0/1wPBkTIFN+KoRarNOj4Yu1QFKrsxNl4OGBwo4KG+gLMCpH7l4d
	 jGRmBBaxZpYXO1Y4fzAF+cWXVBSZOf+B8loYd4Hl3HXcB+HwYGUv5VokfoqlGsxIBgPlo
	 btL9zqsJNdnex9YdeT34+KqcJlqAGHl2wHfLFfw55I8DRAZ/3xCfzc1WJl1IvQs8oHud4
	 Dh0tQ0b7Xt8+SrPDlDUdfdppiXG0r4ND/X/d7y/nqYbjemjzqhdmEnHyzDQWwHrtX/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fws8YGE5;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF20C606A325
	for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 12:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF20C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fws8YGE5
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03f3631b2so9423455ad.2
        for <ntfs3@lists.linux.dev>; Sat, 12 Dec 2026 04:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077048; x=1797681848; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/JBfkkAHuHas2CenBbcLr4A9m85Op5f5X5xft3Uzao=;
        b=Fws8YGE5xCB9CaQiaxB3L7VtpmB1W7jW4JYpy80RsjyF04rOlqtBwj0KQ8EIkGJ2Xb
         Jy8lO+h7+Cq4FvBn2SVuIFrF3UW1fHzX6bNcd0+0nm3+TNgFdT8zdUHGIYhwktxgNdjP
         mAJNPT5R3Yh/TuRkE5CxqT/4G47Lhx7xkemK4GI0iKj4snfw1TmOVrrCrIImLcf7YBNK
         Md4zlYgchyE4c4cs212hULvls8LHAY4Z3FL2lVCp9/rNcmSyNtTWh3bGBdDvvoJKpgWy
         iNg/+YZl0daXi86chYooPs68U3e88rnqttYTDC/fcbwvIBB1ZKyW7LK3UQQWzHH/sM0w
         Ev5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077048; x=1797681848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/JBfkkAHuHas2CenBbcLr4A9m85Op5f5X5xft3Uzao=;
        b=XSwrx5x5hGTFc6ymiTzj2CfDLMXPs+2/kdqiZ9gf8qieNZbeu06yVKbDmKUZ7bslMa
         IYp3BRcUWTKaixI7+YbhEluIFxWSHQtoL19Or6QGFtHnnZCUVSaMhYxZZVW+Dh1JIWYP
         cc0OJ/ySyppxiPyJsUebC+Lqff9b8YT2tPTH4bqkM+64NkE4wgseLm3UVUSkiBrpgbEL
         JM+95lXNEc/3bhowjkTM2/mY0UALAfq60zRYEC2amYnYkz1hlHCWUampz02j3jGEDKHw
         E2NwzNoQWIsciHQw7AXKgFCCALvdECqHQDDOpMGyFPwdlCpwEUEuACCIYHbqhWTdKFvy
         IDZQ==
X-Forwarded-Encrypted: i=1; AL+hErGLsG8SU3dgd7kb8Zvshht6LxalTg59RcMweul0GAZ8JtXfFKjbltFbGsX8xDrJjEPez5taOA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHWjSHWhD9yVyT4Vtard0qHx7eAvgOHJG3Xnlw9HG/nJP8rZ4dQ
	6wsWQkMJothtLk7Q2kqeDQmXuwkdIt+8HtwMJ7P8S5so9djpx+kdMZnd
X-Gm-Gg: AZFdTZcayNM7v5kmeLwUhDbXevWYHarpRrwYyXa7EnRLy99BgMXK+ZI0Z31QMw2NPzi
	YCGLzehGmY4+oOdMeo+tNeYaOKfqvF+aNHogBgL7CrLBcwI7CIjC4LErf8Os9uxBYvTbQiVgZb2
	Btx6109NbPKA964YH6iRTcEihiK4voqTPYYaC6nq2oaR3jDiHX64kLhwpYLEF3k+cccz4+kcvEO
	/BGqmMH+/3NfzTEpzGv2xjEXonQMDKjll1lNs59IYC5Llcc6Xk/uXVrWVBwa7MNs0nI29V8UHTa
	bU+pbTp6iM14Ocq2zfSXaUPl78fS1ym/TAu4iWSBVmggxpSrX3iXqUUqI+u85X+iGDlHErXA/e+
	IvCdY3Ls9cre4XKiGSXzWHLMm/RZNg+pZ4IQo4+JlU9w5Ytbe3UeK84YckrwEq+s/q6nWtAx2up
	ufnpoz8EL2IYQZMqy0xKo2NGogR5eRLO72l0nmoy6F0k06dzMVKNTjsPEQJp0t74CmBRaLrfiWA
	x+w1KW/GwWWPycySO+6V7hYw/03iX601RJndbP5ncycrv/mP+IPKDH+jtR5f3KnCvX1FbQd5egP
	J4Xcz2I1iWxiSKg6nH48zoL5N9eTttl+hMkSAM13Frcv1FAfOFgJgRoQUhbk/QoSPYQ=
X-Received: by 2002:a17:903:160c:b0:2e9:5c55:c472 with SMTP id d9443c01a7336-2f49f558fc0mr10958635ad.42.1797077048040;
        Sat, 12 Dec 2026 04:04:08 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71b69sm1902125ad.47.2026.12.12.04.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:04:06 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: svechnikovstanislav8@gmail.com
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	Jonathan Pitre <jakeld@gmail.com>
Subject: Re: [PATCH] fs/ntfs3: accept $BadClus:$Bad one cluster past volume end
Date: Sat, 12 Dec 2026 20:04:01 +0800
Message-ID: <20261212120401.2070230-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210195757.9654-1-svechnikovstanislav8@gmail.com>
References: <20261210195757.9654-1-svechnikovstanislav8@gmail.com>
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

Hi Stanislav,

On Thu, Dec 10, 2026 at 10:57:57PM +0300, Svechnikov Stanislav wrote:
> Allow the one-cluster overshoot for the $BadClus:$Bad stream only.  All
> other attributes keep the strict volume boundary checks.

Jonathan Pitre reported this in [1], and I sent a fix in [2] that
relaxes the bound for all attributes.  Yours is narrower, so I would
rather see it applied than mine.  A v2 could carry:

Reported-by: Jonathan Pitre <jakeld@gmail.com>
Closes: https://lore.kernel.org/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T7V5Y+FNNHaGUNQ@mail.gmail.com/

Tested on 6ad211033e3e with 64K-cluster images of 4095 whole clusters
and $Bad forged in $MFT and $MFTMirr:

  $Bad covers      before     after
  4095 clusters    mounts     mounts
  4096 clusters    -EINVAL    mounts, write and remount work
  4097 clusters    -EINVAL    -EINVAL

Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

[1] https://lore.kernel.org/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T7V5Y+FNNHaGUNQ@mail.gmail.com/
[2] https://lore.kernel.org/all/20261119070319.3803611-1-zhanxusheng1024@gmail.com/

Thanks,
Zhan Xusheng
