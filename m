Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113301;
	b=ArvKBtoeO91gJgaV2HH2KUvwSXKnYe8YvOpZCbEx89LYVNXrq7aRYNwVF1X0IspI4TMn
	 pyKPD5w/IgbBkY1i19tvrCKz48vEX3Xwh/nW4Ir73sC0Wsk0RY/F1rm9BiIJ2icJ10JHr
	 0MMZMkAJrwxBA8MfcpVxNGe86eCzvQ6XoyI4hbKjgPa1ob7zTBU9El7Tf94dfa3LMqnKo
	 G8auvGrmbs62C7lL1LOGaFv0RrvxyTC0Dt72YplabBQh9kWqh/b6z5JNfztHzSo9Yg8NG
	 IFFKiF4eZ5LWK1IJBBtmzc+9Ou8Q2rmvHMdFNNWDODJLdIg2N//iisQ3XXXznMTAkGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JULgjY5rr7gee/9nDmEXcy/Bo8fP6MMo/dAUjwFYzXA=;
	b=pUZbjHhc4SSM6FkEaTUXqo9eNikf7MzwlwnUY4WoWvtMlxrOojhcoagcwwxH9z3ZXDOa
	 Z8Uer3xwd+lhAtwEwygEyy3Tvlh5zByK92yidgbFczxbhnM7MUt0ILLFfgpwEzXR4o+uA
	 rDnEaxnGASpHN9hub8w37kD7CEo2ZVzMbrP5Hotfffa1Ol7dB456RY7fNzH9wAAR0Cp5Q
	 8eMiCTJ0yHIsRk+3PtMW/TAv6yeOqlXCT620HUyg+GxFOXX1ldN83mxE486oizdQweUJQ
	 6IRmA7CEVdheEGDLn+m8MnHYK5mGRLqnipkv4/kClCBHvLIoIaWJZwhExTGzJYy7kEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIHhj7M6;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604C2606A31F
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 11:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 604C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIHhj7M6
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3873914c88.1
        for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 03:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113300; x=1798718100; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JULgjY5rr7gee/9nDmEXcy/Bo8fP6MMo/dAUjwFYzXA=;
        b=NIHhj7M6hd3S9VLHAnLbbJnYnhA2iYPAMd72hSzYyobMjXbuC3DdqlV79bE+P3z4GQ
         ERHoV91TgjwYgkPFZNs6ysyeX8C01HExRSZsOat18E5iBQn+gYCFT9TwtnVMPICSENzO
         SRgqPuwWGqScx0sUg9GAz7l7E564k4AVwvoN+K95e0dZnJvZ9XGMxV0a9ChfOoXZWeIe
         Icd5u+pLCr+ZxnLDYypZKNOTTJxmAjoFMd8HqMJ0nKnFaJ+nPdO4FvQNvCptc/oXEW0N
         o25aTaAqTiEra1wz7GSOmSOJ7UIbb6IUhp7N8hHK2Cfk7oOsqoddVKOPo5fixv8s5etq
         PwGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113300; x=1798718100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JULgjY5rr7gee/9nDmEXcy/Bo8fP6MMo/dAUjwFYzXA=;
        b=ETuC9XunYVWRMQPaKJFOHXQBFMKYUb8ldgcEWCtDFROpHSSuSDLwG1VqP7VKvi/W+d
         aA9oiJMftt5IuvAVwhz0zrU7MV1eLD7LJN2xMxd6G9BJ6iyHziFt71VfgzQ6t8jfLtOO
         avexf4BqFO05w22GGj1xYf3Lu7pO/ETBbF+6u/2+m4kQmd69CO0P2NGlJC2BdH6Td+ch
         FDcOaNULAFb1CX9lt4VGXzjP8JdHQF66c+RUhS6a6u9GNKt7dTOKfFwfOHaoQ9NsfMOo
         XbR0Pu30A0+KhFj36PbKglzyar91fMuZuvc/YfMh5XsKuWJKp1tXG95ys8++6gHvebtS
         ovGA==
X-Forwarded-Encrypted: i=1; AL+hErGdvo3ahimNB2WjhB+9Jx4jWahIjjdCj/3Odrbu1mbLIapMBEnRZrVsHDfJBdQS9U3UnBTu3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlkd4go8AvHBYde/JKdGMnQw1XjRtpB6hEYWjm2rNS9z5CRi//
	uY92EPV99SEsUM7pTjs/7NnYdses0uZ1afD+A2wgQ1Wv9H5vpueCPoh2
X-Gm-Gg: AZFdTZeYCsBa1d/OZVZBEkGXj10SxJZkigvbFH1Kp/KYz/VWME8Tw7jq/2ZokzfARNp
	4jwECA+ST5vqdSQVaB8ZsAD/4sgwbwQpTYl0oPboy9KM0rbUf8Y95s0rkulixprl55qsTJ8s4h3
	YnYBw2MhFZYWnte8nAJJQ2GL7EfrjjWwMxCgRiI9Y5zGoPz39qdMOty0KXXrQ4ibYpeNNdRNAd+
	UVR+pZZTLo18CXEMiiGYqJHZMX3DRUOPLlqsgHpgSpA4rdk7DwDXmnOxY/HpruH3dFHMHwEoJND
	0/k14Sgsq1SC53uxFyHdOb5CTm2vttRIhJ7yuDKrpGEkOxwZvMoj/9hHs/45upkWDN1MEzdKCp2
	jCEfDg9zTspW9Pn60YLEnhORZPLXIYmS61HyKcPRuxy/gaHl6u8Ae3yUDMnXLH9EbSHkOLbPX6H
	e04AZvc546L8iQfl0ogSH4NtH/GiX/wk+6SfTYH35J5OmwuMLrvDQlrRLZkywgBe4jIh26GEyoV
	Po86a8rlj6G+WWS4JNjL1Grugs8vjiPt3T9JizcguKoCZtgxmJtJwCLuKrlyO5gGDOph8OSM4nM
	Ye73mqOOYUWSG73+UjVFHrGYE1tIMfSOmLm3EcV/qGUCou6kBhipZWRz
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11934357eec.8.1798113300349;
        Thu, 24 Dec 2026 03:55:00 -0800 (PST)
Received: from [172.18.0.1] ([156.229.166.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm3838219eec.27.2026.12.24.03.54.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:55:00 -0800 (PST)
Message-ID: <8d5d1997-17ed-4a21-87ce-df5f1f9f9bc0@gmail.com>
Date: Thu, 24 Dec 2026 19:54:56 +0800
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] fs/ntfs3: drop the mapping pairs when a file loses
 all its clusters
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 Richard Varone <rich.varone271@gmail.com>, ntfs3@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223-ntfs3-03-0-v2@snowrabbit.org>
 <20261223-ntfs3-03-2-v2@snowrabbit.org>
Content-Language: en-US
From: FantasyKX <fantasykx10@gmail.com>
In-Reply-To: <20261223-ntfs3-03-2-v2@snowrabbit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Showta,

> When a non-resident attribute is truncated to nothing,
> attr_set_size_ex() sets evcn to -1 and leaves the old mapping pairs in
> the record.  chkdsk on Windows reports such a record as corrupt:

I found the same on-disk inconsistency on a dual-boot system using
ntfs3 on 7.3.9-1-cachyos. Windows flagged the volume as dirty, and
fsutil file queryfileid returned error 1392 for all three affected
files. On the next Linux boot, ntfs3 refused to mount the volume.

The files were in a game's CEF cache shared between Wine and Windows.
Before repair, I saved the three MFT records from the unmounted volume.
All three had an unnamed, non-resident $DATA attribute with svcn = 0,
evcn = -1 and allocated, data and initialized sizes all zero. None had
an attribute list. Each attribute was 0x48 bytes long. The mapping
pairs at run_off 0x40 were:

   Cookies-journal            41 10 d1 df f4 07 00 00
   Reporting and NEL-journal  41 10 bf ef f1 07 00 00
   QuotaManager-journal       41 10 98 cf f4 07 00 00

Each still encodes 16 clusters (64 KiB). CHKDSK reported a highest
VCN of 0x0 where it expected 0x10 for attribute 0x80, instance 3.

The last-write times fall within Linux game sessions. Two are about 9 ms
apart, just before the game exited. systemd logged a successful
unmount about 22 minutes later. Windows detected the errors the next
day. I did not trace the writes or test the patch; the volume has since
been repaired in Windows.

Thanks for including stable. I can share the full $DATA attribute
hex dumps if helpful.

An AI assistant (GPT) helped analyze the saved records and draft this
reply.
