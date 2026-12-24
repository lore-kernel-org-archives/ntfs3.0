Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123718;
	b=yX40UoXFU2BnNJKZT8FtjJhudskB1wsFRBqRa0ekOJLnqeMrvPMW3XrA3KYgJ8wZRRlR
	 hRLhW+Lk1oao6UT6/n5tbFZrJi/kfz1Xvnh1ry4WwzM9JE13I1fxjdgjO/SLiFKTmVvi8
	 zYMdEJWFA6BBvkOS00MA4ZyzxcVvOLnttbVYb6R5oE6JPgfT/vQdZMW0ZFCtAerUzwuQo
	 YuybZ9CXCjZgp8ayvZg7cJFmFkfLzAL90Y1RF/4fLboHvCqqVS4zAIWDb6pkzRBy2TjHv
	 4F0xFoZhciO1JYmX5w7ztiCkiKzR1c3/ff/B+Ku6usCN6oOolyF1+PF6HWxdJsKnVZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123718;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=F2s+qCT7SK4tWaHYvP729ypipaOTf2cPYip7hOUdK4I=;
	b=HwUdPCIMov7ECxBQg3m5t2V5qcNgUws0lXqPwgav2R/7MRymPAro85748qNOssLdCAxh
	 k85LHzhyRJCOCFF1p2W7Ckq47T7JfpaSLNdgkq+Lc/gjboYfiKveBii73IvZx8rtXXTre
	 SXdCX/eOvYT8bGt87nb6eutAfezWijsvvKBIcWq7T9wuFRlHxuBWVsJ9vboQPgyMuVS9g
	 A77KWboA8tT10IGKcZtCizFZT9/jNnKkEB6bOiKkKfI+8zBpoDexFo9QLSBk0fZ0idD44
	 hNno8oWqv6+L7OanapV97l5TQoEWtYBTJFEBtIOTlS238owBcJt3WwZXSr2TQ6Prf1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840CA606A31F
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 14:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58688320465so3350918b6e.1
        for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 06:48:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798123717; x=1798728517;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F2s+qCT7SK4tWaHYvP729ypipaOTf2cPYip7hOUdK4I=;
        b=hmDAIwRxcvqOFV4+ZWDQF0ANLz0VnZvqwMKf2ghgfCM+R57WLNdgcC1p63WJ97CfQ0
         LXWmsKHPMQlHl404uSP6b2JsQ3PIxmsMVEaEuQJ0y2yTpml0cnLvCsoOjX/BChORtFC1
         cKvaTVdG5CFagBdF95uURdk9FyPQDJxOTPEZYdul7iSUWgBdLHH7NT9m8FIRF0tnPhXs
         Gi2hgUhzAnTWtozqsRwwNkIQFioN3ZbbjK7EThApSNv23KuyV75EPc4xQXZokLgvcuQN
         k/raB7X2GXto7qNx6dbGHo6rGGuJVG/xO8GzrS4n9UlO6Xfe+5oaVPfdeGw5fEFyjaok
         qyOQ==
X-Forwarded-Encrypted: i=1; AL+hErF+pn+OFTaV0ceYZMmWwXZ4T2/tItv4GRX6aBVgNb8gwvavLOIu8HxrWdDZXTCFhkrS1GV2aQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGM+enNDYfHzSipSUQ9Z9yhDOBjUYy1g8PAGx0iz11IQaxCBNPK
	ONpgV3ZTlToBqGaPG70y96+LZ+PEmAxVb6WW5jjGe4ENGk8nkyOifbPjYZCze4Om1RcrKtVKNva
	ZO7d5FDb8xdYY9ixQZuto3bwYdXIS242sZIK75rd+6+5hu+1ga7armaPAxeg=
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1308:b0:586:59a8:f46e with SMTP id
 5614622812f47-5899dccf05amr7943774b6e.32.1798123717464; Thu, 24 Dec 2026
 06:48:37 -0800 (PST)
Date: Thu, 24 Dec 2026 06:48:37 -0800
In-Reply-To: <6b2c13c3.ae0c2b3a.1ce7c2.000f.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d30c5.7f7ffe79.20474.0000.GAE@google.com>
Subject: Re: [syzbot] [ntfs3?] KMSAN: uninit-value in ntfs_iomap_begin (3)
From: syzbot <syzbot+6e9a4e07b1542f705b62@syzkaller.appspotmail.com>
To: almaz.alexandrovich@paragon-software.com, linux-kernel@vger.kernel.org, 
	ntfs3@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=127da039580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=6e9a4e07b1542f705b62
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=10574fb5580000

The issue was bisected by AI to:

commit 8100b9f6561f61529795bd271dd743bdeb06a073
Author: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Date:   Wed Oct 7 21:59:11 2026 +0000

    fs/ntfs3: allow a zero cluster count for resident attributes

reasoning:      https://syzkaller.appspot.com/ai_job?id=f727c472-69e5-4e18-9e96-ce620647394f

AI-generated root cause summary:
When mounting a corrupted NTFS volume whose non-resident $DATA attribute reports
alloc_size covering a VCN that is not mapped by its unpacked runlist,
attr_data_get_block_locked() in fs/ntfs3/attrib.c returns 0 (success) with *len
= 0 and leaves *lcn uninitialized when new == NULL. In ntfs_iomap_begin()
(fs/ntfs3/inode.c), local variable lcn is declared uninitialized and compared
against EOF_LCN (line 992) and RESIDENT_LCN (line 1008) before checking `if
(!clen)` (line 1026), triggering the KMSAN uninit-value report. Additionally,
the same contract violation affects ntfs_compress_write() (fs/ntfs3/file.c),
which compares uninitialized lcn against SPARSE_LCN without checking !clen,
potentially looping infinitely if lcn happens to equal SPARSE_LCN.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=6e9a4e07b1542f705b62

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+6e9a4e07b1542f705b62@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 8100b9f6561f ("fs/ntfs3: allow a zero cluster count for resident attributes")

loop0: detected capacity change from 0 to 2048
=====================================================
BUG: KMSAN: uninit-value in ntfs_iomap_begin+0x8bf/0x1610 fs/ntfs3/inode.c:992
 ntfs_iomap_begin+0x8bf/0x1610 fs/ntfs3/inode.c:992
 iomap_iter_next include/linux/iomap.h:389 [inline]
 ntfs_iomap_next+0xdff/0x1340 fs/ntfs3/inode.c:2339
 iomap_iter+0x67/0xbc0 fs/iomap/iter.c:122
 iomap_read_folio+0x6ad/0xe20 fs/iomap/buffered-io.c:688
 ntfs_read_folio+0x79b/0x7f0 fs/ntfs3/inode.c:863
 filemap_read_folio+0xcd/0x360 mm/filemap.c:2570
 do_read_cache_folio+0x8f6/0x10a0 mm/filemap.c:4221
 do_read_cache_page mm/filemap.c:4287 [inline]
 read_cache_page+0x63/0x1d0 mm/filemap.c:4296
 read_mapping_page include/linux/pagemap.h:957 [inline]
 inode_read_data+0xb3/0x4f0 fs/ntfs3/inode.c:1282
 ntfs_fill_super+0x8140/0x90c0 fs/ntfs3/super.c:1680
 get_tree_bdev_flags+0x6f2/0x930 fs/super.c:2111
 get_tree_bdev+0x38/0x50 fs/super.c:2134
 ntfs_fs_get_tree+0x35/0x40 fs/ntfs3/super.c:1870
 vfs_get_tree+0xae/0x5d0 fs/super.c:2171
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4094 [inline]
 do_new_mount+0x88a/0x1a60 fs/namespace.c:4170
 path_mount+0x7a2/0x2150 fs/namespace.c:4521
 do_mount fs/namespace.c:4534 [inline]
 __do_sys_mount fs/namespace.c:4761 [inline]
 __se_sys_mount+0x704/0x7f0 fs/namespace.c:4738
 __x64_sys_mount+0xed/0x180 fs/namespace.c:4738
 x64_sys_call+0xe65/0x3350 arch/x86/include/generated/asm/syscalls_64.h:166
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Local variable lcn created at:
 ntfs_iomap_begin+0x175/0x1610 fs/ntfs3/inode.c:953
 iomap_iter_next include/linux/iomap.h:389 [inline]
 ntfs_iomap_next+0xdff/0x1340 fs/ntfs3/inode.c:2339

CPU: 0 UID: 0 PID: 6131 Comm: syz-executor130 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================
