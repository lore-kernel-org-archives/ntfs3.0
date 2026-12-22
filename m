Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982324;
	b=lSW8XGVn8WgMv+4g6iufjVso46IAutC85PIOJ7qxK+QtNthHqLQQvwd78UIlAMdYnVkr
	 w0yTiYP+eV39504t2bz8y1t49tTxdpwl49A6dW6fNHhdD7q3DU6VUtl0aR6zoJH3CKptJ
	 Ng/XNXxDnFu8v25DPL8djTeK4qOPc5N3j2Awj5SkNWa93wymeCsS5BUSqQ6BlEgY+BDIV
	 3Z1UIj/4SRu+L/lgQ0aIAwhYDB1ceIlSuczkha2AoS9F/6uP4ymY1ihCw9rN/vM1R1DVL
	 eryJzX58TtG7SBFGnhxIzg5Fp+AUE9R7/wxhudXjI8TJ9B6VZXSeLdNfPjygsc90DPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JRCKitTyzA9S3jYVdl7wtetQqb9YXirLwzJ4Hmv2b7g=;
	b=QxMJexBZvdjCnq+BgA77qI6Qs7mJdqgY6E7Dh4AOOIZgaHaS6qK4ZcV+fvKvPg8iaf3w
	 S5K9Mz2ypwLZduselEIq/BLx5K6ZtcKv7ITcqVlEwVuN9X6yWb1oZBpI4KqdicQ7VWOwi
	 mtzKq4W84pM1o6N/vm3cqiPbn8vSMW7OlewK05IhO353F5e3qFYu/t1FCbW8286Flknte
	 rYDpzo3kohoK+kmZWDBqv5oJW5WuL1CWrBCYVPyYrg/jgqtEiAfd35PX3aSl/mQbIjO/t
	 xnHOzYt7qCX/ZJuqVKHno25+tCX7XMqeNlQlljNF/ZzuftQvFG0ZuVljc4KNY2Attag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLmOmsyG;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1BE606A31A
	for <ntfs3@lists.linux.dev>; Tue, 22 Dec 2026 23:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLmOmsyG
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92485961ff3so12314456d6.2
        for <ntfs3@lists.linux.dev>; Tue, 22 Dec 2026 15:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797982323; x=1798587123; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRCKitTyzA9S3jYVdl7wtetQqb9YXirLwzJ4Hmv2b7g=;
        b=uLmOmsyG/1d1HUEt6rRnc3kV6mNBvmK/B9W4HhnwAsdzjpVOXAtweJlev6Ynul4U2K
         BgOLzqgiKHjuN5u0Jvv2ZyEhmqeEe2m4WrRxV5NqhwpxOzPlVSzQI9XGg9YQ9lgG+C7v
         BN8xuqLeLotqRufdihUcfHsWd4T1boJrEdvVDUCmn1BX+5Md01U6KejkcFty+sUh27Os
         rhtRuz+yhYXgQ39ENeeonXpDWryIsINTpxjyUTG0ZNDKkjyhf0s3v+wmwjpsRoRF+FhR
         K8MnzK5Et+n0iD42r2jXmV1Tk36FnJqtWbHZXc702uV3dhyLnA5ASq5F7Khv4gF/rqwS
         OqrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797982323; x=1798587123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRCKitTyzA9S3jYVdl7wtetQqb9YXirLwzJ4Hmv2b7g=;
        b=fNRRA1lJCbLed9RGpgfU8Jq6V6Pnjboo2WyUQ0FEtn2Y8BgOpWwn0p/UVrUPSjb3bt
         SB6X7FcnAqmnAnHGknQ1j7pMqMH4DZYaeBhY95MRwCv9C4ei8rjDQ8iVTMgpqJPrJs2+
         Nya9vqdwzv8xvHSLBkem/V0f+kZutP6aLcSO/jiQx91oF796uLfc6d8jq34jFk2YSRC/
         +tFKQJcffM0EG7z4zPyVMykYLUdQ2mkl3aa47uoq1Z27+qhuwexe7NRi9lqdH1YMRdoN
         1SQLvFx/YqVJHGF2NzXVBPkS4W2vFAuf9VYiLUKVSHIAPq04vouQUGr23qS1wW1h5jCj
         3W8g==
X-Forwarded-Encrypted: i=1; AL+hErERBtzct1fJLk1pTsnx72xUOYM8QpyIMJSYkDBow0AHndfiOMv7oa0eIa26TxtJIR+7E+g1cQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFEOkXMsOX+pjHURaj9aJnKKsXwELbRTw07wGgCy2TGK2OMEA+U
	rFIS88EX2bwm4GWhl5wKT2jksbMYCXH72eAM+N6I+Yamsn1v4zsmYqR9
X-Gm-Gg: AZFdTZdSe5qa09fN2Y9w0ZY7qlDbN8Y1k6k5kkISNT3MBTPp3qOeIjtbulh1pR7lp+9
	oDU/MUEz0rjBBS54N4UXiCUmW4q06LnTSuQoGJq9SRCtRlz0e4mik4Eo4SdoN6FekYxC2E6+Y7N
	REjTiJlJDyGb/d6TFy8UrKS59Mmh4U2LEqYSQidtLXFtQKd4wXYmhEZ8Krv3oUG7B13Gvj+RmLW
	5H0A2lM7vxu8b6yA56ICPUYg+269Ts1/2G2mhWC6MKY6HcUlHTk8wIeGzTKUfoT1M9OVxhXEPaA
	jD81Ucba1aHffi7t86UkS7lnY/2lMRmVm8x1s8vq5g2EGGKy13jN8QIr7n4T9d6ZPA7/MtSvbNO
	oTZcLGB+qxlr0BmV9yckBau+FD/JsA4bphZoR7/Hdd+wGhag/81Z7YQLQxtPByLaz9vY+ax9+nv
	sCJbyn/83IxSedLVNgVKvtOSwSsSD6SNHYiWerZs6cTxzrenKr7HZ53TdBTpQVhnvKnOvm/AUrf
	gclZhYcX/+xwvCdjfNsyDa/JT8Z+qJl/fnV+euQtSkzVc2O7cSY8Bme84zCZgstXW7lBeFZbdVq
	9+tlmGrdAs1Yz4JKoNUJP0fWvMW3vB+nlLy3sE1fq0F/KG+a9Md7FuEUdMZDWjhqdwi8pvmOPL9
	NK/xzrNtwg+OBx8riIZRVzcheFgM8aLS+UwWBMwP3pBZryyGiKQnX
X-Received: by 2002:ad4:5e88:0:b0:924:9a05:9ae with SMTP id 6a1803df08f44-9249fb7c446mr70826526d6.3.1797982322369;
        Tue, 22 Dec 2026 15:32:02 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4057fsm91055446d6.35.2026.12.22.15.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:32:02 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: zakinko@snowrabbit.org
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Date: Tue, 22 Dec 2026 18:31:59 -0500
Message-ID: <20261222233159.761986-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125-ntfs3-03-v1@snowrabbit.org>
References: <20261125-ntfs3-03-v1@snowrabbit.org>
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

On Wed, 25 Nov 2026 23:18:20 +0900, Showta Ishizaki wrote:
> When a non-resident attribute is truncated to nothing,
> attr_set_size_ex() sets evcn to -1 and leaves the old mapping pairs in
> the record.  chkdsk on Windows reports such a record as corrupt:

Thanks for this fix. I hit the same bug, and it does more than upset
chkdsk: on Windows 11 (26300.10251) a program that opens such a file hangs
in the open.

I tested your patch on mainline 204d9a62039b with 24 files and named
streams, in one piece, in eight pieces and spread over several MFT records,
cut with truncate() and with O_TRUNC, on 4 and 64 KiB clusters:

- Without the patch, the open hangs on Windows for all 24, and chkdsk
  exits 3.
- With it, all 24 open and read as empty, and chkdsk exits 0.
- In QEMU with KASAN and lockdep, writing the files again, growing them and
  truncating them a second time works, and ntfsck finds nothing.

To repeat this with named streams, touch the file itself after changing
the stream. Otherwise ntfs3 does not write the change to disk, which is a
separate bug. I did not test compressed or sparse files.

Because of the hang, I think this should have a Cc: stable.

An AI assistant (Claude) wrote and ran these tests and drafted this mail.

Tested-by: Richard Varone <rich.varone271@gmail.com>
