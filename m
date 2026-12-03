Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312715;
	b=HGxIIgaE92CXsa6VFLevJB7XNdgccuoiLUBouVSmopEvUO+WeooQBO/FABYOnEVLewIS
	 fxntcvN5VvGyBCe4i3nrdlGLmiBSh6OBuj1Fyx7FLQfeW28nYi1MTe0kegG6odrKb0l+o
	 4s4ur77plOrMCk7vKqIvBS9v/OghUncK5Fr/ab1BroF/1WOQN0WTv+8LIta1MWBnlD8K1
	 5FiTf8I0z6ETWLZQAgLtVBk2CKVxJGMJUjxgO9zIu93xL6lE0eKzZzT3WsGgFB3iTTa2a
	 YIS7AdkcJn+72G+PSd1h2Adad6qgfyVieykVTnLdz0Lcky5FHWrbiVfw2WTjje+EtTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312715;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Tested-by:
	 Content-Transfer-Encoding;
	bh=tycrH24XbSnfqhk0SFZrv7y01d7Pf9WzcCvarWniYK0=;
	b=J+RpBpF8pPq3Ncwj2qs+epywCo4AV6Ishfj+wKCIePnfoK7hIR0IKUMuHScd3kJnliEH
	 nAY3H2De2Uwb2myqenBCmj1bq2B/3MPKeVX4SwxayXMJOhpMO0wCcDU4KbxKN007qCbYA
	 dJIVG8nUMJxG1e0gt0gVNnOP/OGm+bhkbp3c+LQ3Ej8s78wbQTojfN6K13ET+tPSqNgVi
	 /wyVhpabo2VnAENLNdZFmB1w5Mwwc5qJlX6D5ljng/NY/3wkLCv0uc/7DfCkhfRaF2rEp
	 4ZwF9bNPOMJBQM/Vo1hjoyJgLb3ZvZZS6GKVPEbELWOwi7st5uBEtszo8f9cNNEMs1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=qMLJYVja;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BFF606A335
	for <ntfs3@lists.linux.dev>; Thu,  3 Dec 2026 15:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6BFF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=qMLJYVja
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796312713; bh=tycrH24XbSnfqhk0SFZrv7y01d7Pf9WzcCvarWniYK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qMLJYVjar0INM9bxnXTYJY/7qKBSrPt5LoWP2h/Si8D0K3363iFNs9AR0A54ERE9K
	 gFEXTOw38/PAcQDVF9MOpP6sMYyGjPCVLtDvVr0BiA7dSmP2ypKAo32oydLXdXm5oP
	 ipv03jjhIsfqxcrUbBprqRx7RRdYSc3sTPK761DU=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id B4A902A0; Thu, 03 Dec 2026 23:45:10 +0800
X-QQ-mid: xmsmtpt1796312710tk2egyhwx
Message-ID: <tencent_7AE9551612F994263DDC0FB1F1891AF76B07@qq.com>
X-QQ-XMAILINFO: NDiTMgVNbn1g7XyEA8Q222P2DH8d7agNv0PuxUt/gk/nSqR9A0197B/1qZnIsi
	 6AkyjWXXUUgCQBNKdGmDRWpiPNI7Te9dcEunNZYzjXmEY8GJLOEknUwADMKFGAkhoN8gfGT3x8mJ
	 TXPUPSm4ZZcwchps/KIp97xw4LaXm3++Zj+1VFE0inrXeeY7AFjGyVQDeMoHm5p8r9Gera9K6RaG
	 R67VlYuk6wI0qkL6U88QdJjdC4DD7d3JSLfLa1zw0VFEqjxJWK7EDMoUECdtoSWaZtgdG9j5ylWv
	 DHUCKduWqZRq9OGJYHYlTCuR1AWvGu7Dn3bwERgQfTimpeheeZAxwjj5lu75xqmAPaaJVN4QPnE2
	 zyTdMkPxRB6W/mHl7fe10BoU5zfzJdkDxG4gPKMSIcXtdgj2t47M2Wyb5g5XoH8s3w4Z2+U1lYcW
	 Jhz7frcK6pVitfhIxfg67bI/lJ+tZ9uH5g+c0dnKXRDnA8XXdf3k1H8iqvmN6Pmgu+3M6CKnlFAK
	 0A66XXDp8XjALSh7y/ZBWWWDr5IlSnLMWC3Pv5ApyZf8m1zhRHpGoa/8iQcgOrd/oIRgZXAEHHan
	 YpPHKHKDE/kh97Wa6rJRDPA1JztNsoW/DnJff+5nYaCslWa4nSnLUIRyXWf+A7KEB1FYkHJb1MP8
	 nhE9ZyFf3a8dSr64w/kaO6vdRJ7UHAFZzn3lPH7bdJ+e7WfzHx5bypOK067PsH0scokv6WlaRIEM
	 yMEGoE4HJRnE5NXsAUB0VtArFbr0PGXnaTp9kfXYBPNY0M08kkzP2j4hqyKlQ1FSNh6Qiq3GOLWl
	 pojcH6Tt5jxjS5uE9O1cnQahb5squaTQ24DsA26HKI34qdc/gkrzfXeD5m/0NFflWVHXe8azBijz
	 Hu6b+Zq64SFncFFaBW+uT/4nlFQpvo7m9F9liPZ5fhWNqTttipFSLot5N7VdbrGmH4W6P47aIPUY
	 Etz+ssNpSoaaIxApWo6fxKWzOqvaeqrISfDrMXL2C3qP5Py087bEC9fCUfMnFUjyGFL9ZuzoQyp1
	 +NyZ3SDnc4KopjNH5oZ9rgofam1rts/nYfWFihYwLCpEUqyV5l9xTWNoRwN74=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Shuai Liu <847807867@qq.com>
To: chenaibing@cmss.chinamobile.com
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	syzbot+7f14bc1da1f4da6518e5@syzkaller.appspotmail.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ntfs3: avoid freeing the primary MFT record during attribute list removal
Date: Thu,  3 Dec 2026 23:45:10 +0800
X-OQ-MSGID: <20261203154510.620238-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261114153319.658-1-chenaibing@cmss.chinamobile.com>
References: <20261114153319.658-1-chenaibing@cmss.chinamobile.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Tested-by: Shuai Liu <847807867@qq.com>
Content-Transfer-Encoding: 8bit

Hi Aibing,

I verified this patch against the syzbot report [1] on top of master
commit d06ce6f1eb5ee, using the syzbot kernel configuration
(CONFIG_KASAN=y with KASAN_INLINE, CONFIG_PROVE_LOCKING=y) and the
syzbot C reproducer running in QEMU.

Baseline (unpatched), reproduced twice:

  BUG: KASAN: slab-use-after-free in ntfs_read_hdr+0xa1f/0xb70
  Freed by task ...:
   kfree
   ni_write_inode            <- inlined ni_try_remove_attr_list()
   __writeback_single_inode
   write_inode_now
   ntfs_file_fsync

which matches the syzbot report: the free comes from the error path of
ni_try_remove_attr_list() during writeback while ntfs_readdir() walks
the root index header with ni_lock already dropped (7a5aa6c45072).

With this patch applied, two consecutive runs of the reproducer are
clean: the error path still executes (restore path reached), the
primary record buffer stays alive, and no KASAN report appears.

Thanks,
Shuai Liu

[1] https://syzkaller.appspot.com/bug?extid=7f14bc1da1f4da6518e5

