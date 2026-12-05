Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.11.79.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511224;
	b=aMNnUK9rTnVBEZdk93csSHVchVd0CA935ZXqlP2MIuGr/YMo3+BF0jdGyssdq3Uoyw36
	 250pQIN0LwuKWUDUHh7ZdZMOULBUwGQr8dWTVEU+xrYzufaJryyFueeA5d+WxGXpA1U//
	 zVF//POt1n344FcQeZAmXAxNXQPjuZoQvtIVkwJpC3RhQHGUhK9fVK8N4bQEIXEBN7Nch
	 uPTQtU3akBfZAxswl1XQ7zTY3rRa3Xr6lkaN5UBTfzxcycKnGVKJRUXviKXI6tGoWb5j7
	 USgbp4mirsFBFcHpUnFCv4KYcZ3gwe0FO1u3ZOwv1eC2qRltRbCM06oqalwuGEi6zuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511224;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer-Info:Subject:
	 From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:
	 Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
	b=f5sw0FjP7AXc4FZ0Ic1PmJl9/6Jx88q/VhT2If9TTtOM5yS2A3t38BBy7T7Pi2SkqkLJ
	 7cO0pRbk1bbpji+Qm5acTlClbbFdCOF3VNfQn/h4UpOWlxSIidVLV1iMo4In2sQkEz+in
	 JaCmuPSQMrzOtPamZmWatl+ce/JCyu71JbqBNhm5erW2wdfzlwmO/aVE8ciOCRxl835Ji
	 6MTPm3LQJlndTGtpaFOJYrpw/KES+hLhB57p+dCd7o2f2k7cJv5i7zEnR56Pg93OE6HN/
	 E8Sua/DIB8GCITs/3FkgfRNy/P+r6VHXylRKMFjgRPAMAUL4H8nhnP+Aq/TdYFsQRiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hatchling.org;
	spf=pass smtp.mailfrom=mta.hatchling.org;
	dkim=pass header.d=hatchling.org header.i=@hatchling.org header.a=rsa-sha256 header.s=mlsend2 header.b=EvdTncq4;
	dkim=pass header.d=mailersend.net header.i=@mailersend.net header.a=rsa-sha256 header.s=ms1 header.b=P2rTf6eq;
	arc=none smtp.remote-ip=212.11.79.128
Received: from mail128.mailersend.net (mail128.mailersend.net [212.11.79.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AA4606A336
	for <ntfs3@lists.linux.dev>; Sat,  5 Dec 2026 22:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42AA4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hatchling.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mta.hatchling.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hatchling.org header.i=@hatchling.org header.a=rsa-sha256 header.s=mlsend2 header.b=EvdTncq4;
	dkim=pass (2048-bit key) header.d=mailersend.net header.i=@mailersend.net header.a=rsa-sha256 header.s=ms1 header.b=P2rTf6eq
DKIM-Signature: a=rsa-sha256; bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
 c=relaxed/relaxed; d=hatchling.org;
 h=DKIM-Signature:X-Mailer-Info:Subject:From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
 s=mlsend2; t=1796511215; v=1;
 b=EvdTncq4O1zgMtFytYRwIM/pg4btMh/mIrZ7yGAFhRw7PBxNjLv4Bs4qIEu5QwysTCnpcpMg
 3gn4AMwkQLZiK29XJ7mXXAXv6j6OcOC1eUtLGUcWXOpFgUtPUlqYG/yJkBa8GdGBlMIDjWEMJxU
 QBy/OaIjGuRtGzZkKncW+AJM=
DKIM-Signature: a=rsa-sha256; bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
 c=relaxed/relaxed; d=mailersend.net;
 h=X-Mailer-Info:Subject:From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
 s=ms1; t=1796511215; v=1;
 b=P2rTf6eqn5Gk7Ggzfn1dNP7VzK12EItdJp3Ysh/C9oL0R107ZR8eOD8kLi6umQwvXEs+Yk1n
 q+J4rDTj0mVcT9j9ZKamfXzdZ+QxHKSC6j3iy9T1tuL/jhevlqGnm9SDRYM5eSylwZkk2i4CwLv
 tA4W93VDr2vh712Brnx1VtSLTxpEy77gZpnHqZEYe9WNpzSZiFCYVvaI3FhYNzMtRxxvGOC/3xo
 kqem2TKfORvw8TqrHKpeOia49TMSXF1nxdKY1nBSJrTFk3Wik1CRqOCvOF75UmhJyy7trYy/D/Y
 K3PQ3ql269D7m8Zd7SIszJLojc+cASW3zMk6kFuxMK/kA==
X-Mailer-Info: 10.AZlZWY1xGd.AZlZWY1xGd0MTN5UzN.uRnZzNDQsl2c0NnLslmb1hnLkVmd.
 gNhJDOmFWM0IGOmZjYhVzY2MmYjVDO4gzK0MTN5UzN....
Subject: Re: [regression] WOF compressed files broken in ntfs3 since 7.0-rc1;
 fixes exists, but are ignored
From: Senjin <senjin@hatchling.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 ntfs3@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 Marcin Mennemann <marcin@mennemann.net>,
 linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>
Date: 05 Dec 2026 22:53:35 -0000
Received: from 10.8.6.187 by 10.132.0.99 with http; 05 Dec 2026 22:53:35 +0000
Message-ID: <6b1495ef8bfbc9860c571d92@mailersend.net>
X-MailerSend-RecipientID: 6b1495ef8bfbc9860c571d92;6a28fa14b8f6ba5c6cbc5888;r9084zv9678gw63d
Feedback-ID: r9084zv9678gw63d:MailerSend
X-MailerSend-MessageID: 6b1495efb64cfe4a8189b502
In-Reply-To: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>
References: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>
Reply-To: senjin@hatchling.org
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
Content-Transfer-Encoding: quoted-printable

(Resending as plain text, my first reply was rejected by the lists
for containing HTML. Sorry for the duplicate.)

Hi Thorsten, all,

Thanks for picking this up. Marcin's patch is the better fix of the
two: it is smaller, handles the case in ntfs_llseek() by falling back
to generic_file_llseek_size() as before the regression, and also
covers deduplicated files, which mine does not. Please consider my
patch [1] superseded by his.

I tested it on 7.3.7 against WOF compressed files on an NTFS data
volume: without a fix SEEK_DATA returns -ENXIO and cp produces
all-zero copies; with Marcin's patch SEEK_DATA/SEEK_HOLE return 0 and
i_size, and cp copies match a plain read byte for byte. A regular
uncompressed file behaves the same either way.

Tested-by: Senjin <senjin@hatchling.org>

[1] https://lore.kernel.org/ntfs3/6adc95fc26efdd1658b01fc5@mailersend.ne=
t/

Thanks,
Senjin
