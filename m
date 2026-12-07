Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646817;
	b=OFk48BB1WDD23tpBS/0vO/DrKP5n18av2LcuAdIguwv5tPi/6h+Z/WA/5hgp9vGwrhY7
	 g+5oa9Ma11WiBbVomOvBNVk+0CzjjS+2tsytGWKsHZv57avkfF6WY1vBdGPPn1oKzKc3c
	 Jb/Exi9L1vHcQ8GogEyFFGfHr9Q99Aekn2eFCYkxSV9M3TVeiZZe7ABn4z/az06SB/fyg
	 wtLMbqRhva9I4j+s5EjHWvFbD4sdaWHPsucDNByyMj0t5dFzL1dlnC8jtWOGXNjWKQKKE
	 V0CuzW2QQLdRjnWdD/qlS9DIQ/NAgmlQTtgoGFCse1Zd6xyIQcXP2O6Hii7EnHn+qIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646817;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=okrX5MXmbE7NS6YKvSikkHlf13lHnxQ77oz/k+JiBUw=;
	b=cHLcLIi8Oa2MPk9TuKNDMcBNG2tJ5+eLtsukw6J601dPrXXfwjRfdzQ+Pu5gUs3ckMln
	 gH5qVbjPG9kkaQmw/b6msU0trZcKJu9G0qSXS1K6Pbc0NflRFRdGsibaqdc4mRulza2kW
	 vXs5Xn9l8oONmPayKBUKb+Mep+BigY3vOb2OpAo8+2QXXzFQbBC0Koe15iVMASKXxHg2z
	 mTLLsQLUos/m3zbRtt3NSXXLJTrauq7uLp/wuCDhJo+YwGuZ2Cddoeb2EfqQhWSW/Vf9O
	 WEhkXEP+4DkuL8/DmnbPK6dKjVXKp+dCl/X27FN20rSY2idLzBeWJg0hZqpwMT4Sy8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077FC606A330
	for <ntfs3@lists.linux.dev>; Mon,  7 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 077FC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4fb73e868aaso3758743b6e.0
        for <ntfs3@lists.linux.dev>; Mon, 07 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646816; x=1797251616;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=okrX5MXmbE7NS6YKvSikkHlf13lHnxQ77oz/k+JiBUw=;
        b=faUZC00h1Uo7RQiZ+gNiVCjbjgrXtAsagQrpKd8/Cthk2jgPRjAWX+cYxJXuyiAxUo
         f1iyPlI0CEyJ92oTErx/x2OEXyQpcMaoQan+djbYimw1H/vy6jVET9RusiVYtmxf7yM1
         oEwzz4dxRYuOCpCyrIIbrpnd8ob8u0bDbjKYron/9L9iJfCLZ4hQuhtlIWehBoTLpTa4
         Hh52f4/qQmSRfEUtL+Ux+XZhuBoVnF+QB8WWwe6YBxkEKuHJMc0Dx4tsdIRdcGSVl5G6
         xwhU2N3wzPc4dn/Imyo+esspLo0YYHKOUBWzsZM0OxalWFdcEvf/w+/25mn5ebfqt579
         CQVg==
X-Forwarded-Encrypted: i=1; AL+hErFxLGT+yTL6CRFeoRsY9A0fByi6V9R29QGKPJA45SenUONTAD2OtAWLGBIjnwrGfIn1/o4tWg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+KD7h1ub/wZVRAIq2r4O/VbF8ELXRtHBQ5s/zJIthoAgiu2C0Z
	lkvTFsj0mUPg0Tewa1/Kykt8C+q+jaHOzaw+uwuCz6ZJpbpm4dsuvxxzNTphakrfN9T/PCGrxsx
	7uFuwx4cTUxVe69jkp+PQw9DW2g+Uug9h9E0uVwEzOdjtlqVhxho6XOh6I8k=
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a2a:b0:573:2f45:6441 with SMTP id
 5614622812f47-57f203ed1d2mr8617933b6e.5.1796646816174; Mon, 07 Dec 2026
 04:33:36 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:36 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a7a0.fe9f304b.d2479.019d.GAE@google.com>
Subject: [syzbot] Monthly ntfs3 report (Dec 2026)
From: syzbot <syzbot+listb6693818bc082ab7e69d@syzkaller.appspotmail.com>
To: almaz.alexandrovich@paragon-software.com, linux-kernel@vger.kernel.org, 
	ntfs3@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello ntfs3 maintainers/developers,

This is a 31-day syzbot report for the ntfs3 subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/ntfs3

During the period, 3 new issues were detected and 0 were fixed.
In total, 12 issues are still open and 85 have already been fixed.
There are also 4 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 704     Yes   possible deadlock in mi_read (2)
                  https://syzkaller.appspot.com/bug?extid=17f812893d5906837f33
<2> 21      Yes   WARNING in wnd_add_free_ext (4)
                  https://syzkaller.appspot.com/bug?extid=323f07d372f692a127b3
<3> 6       No    KASAN: slab-use-after-free Read in ntfs_iget5_flags
                  https://syzkaller.appspot.com/bug?extid=62769d828b0914efeb09

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
