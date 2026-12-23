Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050757;
	b=elsH/BZJWnB49U9B5ToyOrNrSZzh8COWOYpyi2wXO/ASC5CBUDCXkifgtzUWXzUOVIIg
	 MahPbttgVFumhSP+olc2ktcMaZHKnW/x5GvhrzfV9y9GNT/PgE7VDFtXwV4OmgVb7fed4
	 TREk8iWdgx6p+5OO1v+aoyb8R+v0eRjGZc852CIM9Bd15m3nEY6IgeyYJCwEbK5feaZmo
	 B6cZEz/PCZf/gDHZD8adohLlrj2towPbe2o0j6goBKJ4lF+NXvtft+UzXfR//INswa8xM
	 6dcekOScdkgJ9ay3V5TWcSo3qI2gl1l4BwQd565Ks7G699oZmj35tFgqcu6mW5WqtAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050757;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fs64dKSn4kTTS1XsLCOJyVxnbEJgj0ST38b/YWoibP4=;
	b=xMmBp9ml2cpWaH2BSmGkUb/q5CPyRXXGCkcppftiogL1+QcChXt2nHWCGTQ5/rQl2C7q
	 i2p8vdYqsO93wXfapbAbfUhqg6xK5LBt7a1N40Zbh77ukeikwvBa+XHpMaTFnaST/6Bjl
	 39PfYJzMgqNsE4d3SH18weRBIZLcYW92JAezUjYzdIEA5FQz2Dj/87gOO8rb384iDWaaE
	 HkQM6Js3TUjKfcQTglsgPd5vZtMuaY0bgnx7Rsv0KZ3QuRR3UHeL7M+E5mdcehjOY3Ev+
	 WG6URJHq8x/NUf/2zmveZw3DNk+9glpTJSdQisYZ/SlVxQgwtf9MHdlHEVlGCwIlQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.65
Received: from mail-oa2-f1.google.com (mail-oa2-f1.google.com [74.125.231.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07E6606A31F
	for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 18:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f1.google.com with SMTP id 586e51a60fabf-50ff7cb181eso264163fac.0
        for <ntfs3@lists.linux.dev>; Wed, 23 Dec 2026 10:32:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050755; x=1798655555;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fs64dKSn4kTTS1XsLCOJyVxnbEJgj0ST38b/YWoibP4=;
        b=kNVzf/YweQ1k8TzTFqhV35W9zH+x5DU+uiv+8MAS5N+WFmuHfyYjJjle2vfrgyNsLD
         bAqZTG0uxqZsz9CUWeinbN1Otwc1UV2CXqoUaaRXRZsT68An/C++WPgSnENTrwuZHvAX
         cedg+C22CcF9snvAZnCGKU263+tJMYbNM5DkpdK3umUdgTglEvPIPIWENDlGbqAAbm9n
         gAcUokb8nsRWYz1PTBiWTYmfQFSbGzVTAj/29RZAZXvLbZd+kinyv/6zG0qknRKRmzQ1
         yEhd4Rl2w93CEanj5T+MK4Mh+THJbzUzw4SP/9Hiu90ojydK5iHQ/vSBfT7HAMw+xT1P
         nfOA==
X-Forwarded-Encrypted: i=1; AL+hErGSFSa+m3F85DuqrGPIUTvPuJmZSGXfxx6PumWWv6F/n9TSn3iUBV2rwAqbPApJhMAobvjb3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0uREmrdljd2U807KPnYtejki5sStWmK3jUZmq4gDCWH2D5cUY
	eRG5TmVhUNFRJFgafhanCwr3yh2sWa9UzM0q5sByryCLg6I01gJdw2KpeTMAKal6seY+ji1pepq
	+ahOIKkcSDT+JjqO5MPwqtq916h+NsxO8YGgPQsEJ118nXv3Cdxhy1A3E2PE=
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b0c:b0:585:3aa2:ef65 with SMTP id
 5614622812f47-5899b58ec4dmr5153206b6e.7.1798050755728; Wed, 23 Dec 2026
 10:32:35 -0800 (PST)
Date: Wed, 23 Dec 2026 10:32:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c13c3.ae0c2b3a.1ce7c2.000f.GAE@google.com>
Subject: [syzbot] [ntfs3?] KMSAN: uninit-value in ntfs_iomap_begin (3)
From: syzbot <syzbot+6e9a4e07b1542f705b62@syzkaller.appspotmail.com>
To: almaz.alexandrovich@paragon-software.com, linux-kernel@vger.kernel.org, 
	ntfs3@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    204d9a62039b Merge tag 'liveupdate-v7.5-rc1' of git://git...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=129e99e9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e827de4d0c646b4
dashboard link: https://syzkaller.appspot.com/bug?extid=6e9a4e07b1542f705b62
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/8ab3b45173a6/disk-204d9a62.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e76b1142288d/vmlinux-204d9a62.xz
kernel image: https://storage.googleapis.com/syzbot-assets/1520606c3d42/bzImage-204d9a62.xz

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

=====================================================
BUG: KMSAN: uninit-value in ntfs_iomap_begin+0x8bf/0x1610 fs/ntfs3/inode.c:992
 ntfs_iomap_begin+0x8bf/0x1610 fs/ntfs3/inode.c:992
 iomap_iter_next include/linux/iomap.h:389 [inline]
 ntfs_iomap_next+0xdff/0x1340 fs/ntfs3/inode.c:2339
 iomap_iter+0x67/0xbc0 fs/iomap/iter.c:122
 iomap_readahead+0x12de/0x1800 fs/iomap/buffered-io.c:763
 ntfs_readahead+0x264/0x280 fs/ntfs3/inode.c:887
 read_pages+0x151/0xe60 mm/readahead.c:174
 page_cache_ra_unbounded+0xd8f/0x10c0 mm/readahead.c:315
 do_page_cache_ra mm/readahead.c:348 [inline]
 page_cache_ra_order+0x1450/0x17c0 mm/readahead.c:562
 page_cache_sync_ra+0xc06/0x1240 mm/readahead.c:653
 filemap_get_pages+0xca2/0x34d0 mm/filemap.c:2764
 filemap_read+0x5be/0x2410 mm/filemap.c:2874
 generic_file_read_iter+0x10c/0xae0 mm/filemap.c:3066
 ntfs_file_read_iter+0xb30/0x17b0 fs/ntfs3/file.c:870
 __kernel_read+0x7e0/0xe20 fs/read_write.c:517
 integrity_kernel_read+0x77/0x90 security/integrity/iint.c:28
 ima_calc_file_hash_tfm security/integrity/ima/ima_crypto.c:222 [inline]
 ima_calc_file_hash+0xb50/0x1310 security/integrity/ima/ima_crypto.c:280
 ima_collect_measurement+0x8d7/0x1110 security/integrity/ima/ima_api.c:309
 process_measurement+0x2963/0x4260 security/integrity/ima/ima_main.c:427
 ima_file_check+0x91/0xd0 security/integrity/ima/ima_main.c:688
 security_file_post_open+0xbb/0x510 security/security.c:2810
 do_open fs/namei.c:4975 [inline]
 path_openat+0x2abb/0x37c0 fs/namei.c:5138
 do_file_open+0x2aa/0x680 fs/namei.c:5167
 do_sys_openat2+0x174/0x3f0 fs/open.c:1501
 do_sys_open fs/open.c:1507 [inline]
 __do_sys_openat fs/open.c:1523 [inline]
 __se_sys_openat fs/open.c:1518 [inline]
 __x64_sys_openat+0x240/0x300 fs/open.c:1518
 x64_sys_call+0x289b/0x3350 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Local variable lcn created at:
 ntfs_iomap_begin+0x175/0x1610 fs/ntfs3/inode.c:953
 iomap_iter_next include/linux/iomap.h:389 [inline]
 ntfs_iomap_next+0xdff/0x1340 fs/ntfs3/inode.c:2339

CPU: 1 UID: 0 PID: 20353 Comm: syz.6.5020 Tainted: G             L       syzkaller #0 PREEMPT(lazy) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
