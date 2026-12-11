Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964977;
	b=Rpl0DcBwXv3oaFGAoUZRmQhemeWhD8eDmpOiexy5ZLw4N9hlbG4dZjrtzd3ALj8C9bJz
	 GssxwJvh9QQZzDyfetwxUzBAkZPOyECtl3g88NEiSLEt2xJs6py0v7GFZU3UtfXnL0xQW
	 Pd9IHZ+2lpNGPrkpCHnZS8qszqtjgDFAZcHWZnNtVaPw9s9ZoDR7tcBo3fsFcQVLGeLTh
	 /bgGomQcSQPyaZZf5z/I/4PS0gbB+HuJAeWaLEIZicN2Mx4N/CblGewGJiCumGWdokNq3
	 QXvaGVU3DrQdjIFPIGtwjoqhs8EV74tBp7oc6vmV49oSUz0KrcjmBjoJzUQQoM59wAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964977;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=zHp7pMJ8oKyHl8IHjL/DIyI0k4aFli5UtaYDo7owq4E=;
	b=B3R9jkOu3gD0pGbaKGi0kMB1vjCPwIQTLaZI1sUTRBCQltr3waMjaYiuHf9LYkYtM7qT
	 XFUcui/aX5kRj/gjOEhtQHSucyVDCiytMrqh5zh999bCMUnC5ZC4AihzXFR+Di2p8KEKd
	 ebZF88v3Ci2SZXhw6RuMlTEHgUfsBW4DL5IRNELufIiS8bHE4JBLFz6GldONXMc4Lp4kE
	 tUrlOdG3VbLJCrtuMmdPro91gyL+oKArX658A71qg6JOsj5hHkRB5Mi+Jv84muo/PQp97
	 WyG0ReV7ELwY1TPAuCSzNV7AIuA2EJYxkquYqeX8Cv9gnEaBogzbUy5xpACHr3U89eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=CcygBRci;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB13606A31D
	for <ntfs3@lists.linux.dev>; Fri, 11 Dec 2026 04:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=CcygBRci
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1796964968; bh=zHp7pMJ8oKyHl8IHjL/DIyI0k4aFli5UtaYDo7owq4E=;
	h=From:Message-ID:From;
	b=CcygBRciedXTlpvhu8n3nz6AF7Mcq4OsboaBhhATTHO7ougPuUpjGPhmj2DSTfcK8
	 Yy9u4VUlZLucqF8QixAfBvufDN4TbbVdzESO5N6Z0y4iN2Zezqb6/TTbbir3WdCC3u
	 CAROr/nkqEJ14uHvHTts8LumvZNtnJvTj20CQo5k=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 15170C0023;
	Fri, 11 Dec 2026 05:56:08 +0100 (CET)
Date: Fri, 11 Dec 2026 05:56:07 +0100
From: Willy Tarreau <w@1wt.eu>
To: kkU1444 <1691565877@qq.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
        ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: ntfs3: SetIndexEntryVcnAllocation OOB write -- new issue or
 CVE-2026-64532 follow-up?
Message-ID: <axuCZ6w03QVddtH4@1wt.eu>
References: <tencent_20F04476A561298B6D2460EA01009A7C1109@qq.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_20F04476A561298B6D2460EA01009A7C1109@qq.com>

On Fri, Dec 11, 2026 at 12:42:41PM +0800, kkU1444 wrote:
> Hi Konstantin,
> 
> TL;DR: I have a reproducible 8-byte out-of-bounds write in ntfs3's
> SetIndexEntryVcnAllocation on Linux 7.3.7; I would like your call on whether
> this is a new issue or an incomplete-fix follow-up to CVE-2026-64532.
> 
> Affected: Linux 7.3.7 (KASAN and non-KASAN) and 6.12.120. The same branch is
> still present in 7.3.8, 7.4-rc1 and current master. The report is not public;
                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^
Seriously ?

  https://lore.kernel.org/lkml/tencent_20F04476A561298B6D2460EA01009A7C1109@qq.com/T/#u

You posted this yourself to two public lists, how do you expect it not
to be public ?

> I have not requested a CVE.

Of course, it's not up to you to request a CVE, there's at team for this,
see Documentation/process/cve.rst

So basically you're reporting a security issue without having read the
security doc at all: Documentation/process/security-bugs.rst

Nothing goes well in your report: 
  - public repro
  - binary attachment
  - incomplete patch
  - markdown-littered reports

I now urge you to read the security doc above or its online version:

  https://www.kernel.org/doc/html/latest/process/security-bugs.html

and to provide an applicable patch to help fix up this mess.

Willy

> Path:
>   check_if_alloc_index() accepts attr_off == hdr->used when the last valid
>   entry ends exactly at used.
>   SetIndexEntryVcnAllocation() then does:
>       e = Add2Ptr(ib, aoff);
>       de_set_vbn_le(e, ...);
>   de_set_vbn_le() reads e->size at e+0x8 and writes e + e->size - 8.
> 
> PoC (7.3.7 KASAN):
>   aoff = used = 0xEF0, e = buffer + 0xFF0, e->size = 0x20,
>   destination = buffer + 0x1008, 8 bytes past a 4096-byte kmalloc-4k object.
>   Result:
>     BUG: KASAN: slab-out-of-bounds in do_action.isra.0
>     Write of size 8 at addr ...3008
>     The buggy address belongs to the object ...2000
>     kmalloc-4k
>     8 bytes to the right of 4096-byte region
>   mount returns 0.
> 
> Desktop PR:L (G4 PASS):
>   Debian trixie XFCE guest, LightDM autologin, labuser uid 1000 (no sudo).
>   The session is an active local X11 session:
>     uid=1000(labuser)
>     Active=yes, Type=x11, Remote=no
>   udisksctl mount -b /dev/sda succeeded without an administrator password:
>     Mounted /dev/sda at /media/labuser/P1BASE512
>     /dev/sda ntfs3 rw,nosuid,nodev,relatime,uid=1000,gid=1000,iocharset=utf8,prealloc,ads
>   The same mount produced:
>     BUG: KASAN: slab-out-of-bounds in do_action+0x6fb4/0x7c90
>     Write of size 8 at addr ...eef008 by task pool-0/275
>     kmalloc-4k; 8 bytes to the right
>   mount.ntfs-3g is not installed. This is the standard udisks2 desktop path,
>   not a root shell; udisksd performs the mount as a root daemon for the
>   unprivileged local user. The task name pool-0 is that root worker, not
>   evidence that the local user obtained root.
> 
> Cross-object evidence (G5 PASS):
>   On a non-KASAN 7.3.7 build I placed a live AF_UNIX SOCK_DGRAM skb data
>   object in the adjacent kmalloc-4k slot. The 8-byte store changed the
>   victim payload at offset 8 to 0x4141414141414141. The same path's
>   ntfs_fix_pre_write() also read 0x4242 at victim+0xFE and wrote the fixup
>   sample 0x0002 there.
> 
>   Vulnerable run:
>     EOSALLOC ... e=...8ff0 esize=20 dest=...9008 val=4141414141414141
>     NTFS3-FIX ptr=...90fe before=4242 sample=0002
>     SKB_HIT i=231 off=8 first32=42...41...42...
>     SKB_RECEIVED=192 SKB_HITS=1
>     MOUNT_RC=0
> 
>   Fixed control with the boundary check below:
>     Mark volume as dirty due to NTFS errors
>     SKB_HITS=0
>     MOUNT_RC=0
> 
> Fix:
>   Reject when
>     aoff + sizeof(*e) > used ||
>     e->size < sizeof(*e) ||
>     aoff + e->size > used
>   and route to dirty_vol.
> 
> Question:
>   Is this a new CVE, or should it be handled as an incomplete-fix follow-up
>   to CVE-2026-64532? The published CVE-2026-64532 fix adds view.data_off checks
>   to UpdateRecordDataRoot/UpdateRecordDataAllocation; it does not touch
>   SetIndexEntryVcnAllocation or the e->size use in de_set_vbn_le.
> 
> Attachments:
>   REPORT.md
>   poc_alloc_eos_oob.img.gz
>   dmesg-7.3.7-oob.txt
>   guest-7.3.7-oob.out
>   fix-alloc-boundary.patch
>   G5-CROSS-OBJECT-REPORT-20261210.md
>   G4-ACCEPTANCE-20261210.md
>   G4-ACCEPTANCE-20261210.json
>   SHA256SUMS.txt
> 
> Hashes are in SHA256SUMS.txt. I have not posted this publicly.

> # NTFS3-EOS-ALLOC-001 ??? `SetIndexEntryVcnAllocation` boundary OOB write
> 
> Status: **NEW CANDIDATE / internal only / not sent / G4 PR:L PASS**
> Date: 2026-12-10 (Asia/Shanghai)
> Target: Linux 7.3.7 `fs/ntfs3` (also reproduced on 6.12.120; source still vulnerable in v7.3.8, v7.4-rc1 and master). **7.3.7 already contains the CVE-2026-64532 `view.data_off` fix; this PoC still triggers, so the public fix is incomplete for this branch.**
> Class: CWE-787 out-of-bounds write
> Primitive: 8-byte write, 8 bytes past a 4096-byte `kmalloc-4k` object
> 
> ## 1. Result
> 
> A crafted NTFS `$LogFile` reaches `do_action()` case `SetIndexEntryVcnAllocation` (0x12).
> `check_if_alloc_index()` accepts `attr_off == hdr->used`, although no `NTFS_DE` exists at that offset. The branch then computes:
> 
> ```
> e = Add2Ptr(ib, aoff);          // e == end of the validated entry chain
> de_set_vbn_le(e, *(__le64 *)data);
> ```
> 
> `de_set_vbn_le()` resolves the destination from `e->size` at `e + 0x8`:
> 
> ```
> *(__le64 *)Add2Ptr(e, le16_to_cpu(e->size) - 8) = vcn;
> ```
> 
> The bytes at `e + 0x8` are outside the validated `used` region but still inside the 4096-byte index-buffer read. With `e->size = 0x20`, the write is `e + 0x18`, exactly **8 bytes past** the `kmalloc(4096)` allocation.
> 
> KASAN on 7.3.7:
> 
> ```
> BUG: KASAN: slab-out-of-bounds in do_action.isra.0+0x6b1e/0x73a0
> Write of size 8 at addr ffff88800b2e3008 by task mount/758
> ...
> The buggy address belongs to the object at ffff88800b2e2000
>   which belongs to the cache kmalloc-4k of size 4096
> The buggy address is located 8 bytes to the right of
>   allocated 4096-byte region [ffff88800b2e2000, ffff88800b2e3000)
> ```
> 
> Disassembly of the 7.3.7 `do_action.isra.0` store site confirms the source:
> 
> ```
> movzwl 0x8(%rbp),%eax        ; e->size at e + 8
> lea    -0x8(%rbp,%rax,1),%rbp ; dest = e + e->size - 8
> ...
> mov    %r14,0x0(%rbp)        ; 8-byte store
> call   ntfs_fix_pre_write
> ```
> 
> `MOUNT_RC=0` even with KASAN: the write is reported and the mount proceeds. With `e->size` left at the on-disk `0xffff`, the same path produced a wild write into a freed `names_cache` object (earlier variant; evidence kept separately).
> 
> ## 2. Root cause
> 
> `check_if_alloc_index()`:
> 
> ```
> u32 de_off = le32_to_cpu(hdr->de_off);
> u32 o = offsetof(struct INDEX_BUFFER, ihdr) + de_off;
> const struct NTFS_DE *e = Add2Ptr(hdr, de_off);
> u32 used = le32_to_cpu(hdr->used);
> 
> while (o < attr_off) {
>     u16 esize;
>     if (de_off >= used)
>         break;
>     esize = le16_to_cpu(e->size);
>     if (!esize)
>         break;
>     o += esize;
>     de_off += esize;
>     e = Add2Ptr(e, esize);
> }
> return o == attr_off;
> ```
> 
> If the last entry ends exactly at `used`, then `attr_off = used` returns true. No entry starts at `attr_off`; `SetIndexEntryVcnAllocation` still treats `e` as one and reads `e->size` from beyond `used`.
> 
> The same helper is used by other allocation branches. `AddIndexEntryAllocation` legitimately permits `attr_off == used` as an append point, so the general helper cannot simply reject equality; the update branches must require a complete entry at `attr_off`.
> 
> ## 3. Reproduction
> 
> Final image:
> 
> ```
> poc_alloc_eos_oob.img
> SHA-256 8c50dd19cfd9736cc220e5f8b2fbf288b1f38e61e0a2466d04859e18beaee8e8
> 512 MiB
> ```
> 
> Generator: `craft_alloc_eos.py` reproduces the image byte-for-byte when run against `/tmp/p1base512.img` (fresh mkntfs 512 MiB base, SHA-256 `86ce5a0f3e7801138a329785bb47d2a4495b7fe665090641e787321005be42bc`; the 512 MiB base itself is not duplicated in this directory to save space).
> 
> Run:
> 
> ```
> qemu-system-x86_64 -m 2048 -smp 2 -display none -serial file:serial.log \
>   -kernel bzImage-7.3.7-kasan -append "root=/dev/sda console=ttyS0 rw nokaslr" \
>   -hda rootfs-debian-trixie-clean.img -snapshot -hdb poc_alloc_eos_oob.img
> # guest:
> mount -t ntfs3 -o rw,force /dev/sdb /mnt/dirty
> ```
> 
> Evidence:
> - `dmesg-7.3.7-oob.txt` ??? KASAN report, 7.3.7, `kmalloc-4k`, 8 bytes right of 4096.
> - `guest-7.3.7-oob.out` ??? `MOUNT_RC=0`, mount succeeds.
> - `dmesg-6.12-oob.txt` ??? same root cause on 6.12.120 KASAN (earlier image variant; `de_set_vbn_le` at `fslog.c:3746` / `ntfs.h:640`).
> - `serial-7.3.7-oob.log`.
> 
> Image layout:
> - 512 MiB, cluster 4096, MFT record 1024.
> - Inode 5 `$I30` `ATTR_ALLOC`: run at LCN `0x4005`, one 4096-byte cluster.
> - `$LogFile`: LCN `0x10000`, `L_SIZE=0x28e000`, 45 sequence-number bits.
> - Log action 0x12: `record_off=0x100`, `attr_off=0xEF0`, `target_vcn=0`, `lcns_follow=1`, `lcns=(0x4005)`, `redo_len=8`.
> - Index buffer: dummy `INDX` at buffer+0, malicious `INDEX_BUFFER` at buffer+0x100.
> - Malicious `ihdr`: `de_off=0x28`, `used=0xEF0`, `total=0xEF0`; one last entry at `ib+0x40`, `size=0xEB0`, ending at `ib+0xEF0`.
> - `e = ib + 0xEF0 = buffer + 0xFF0`; `e->size` is at `buffer + 0xFF8`, set to `0x20`; the byte at `buffer+0xFF0` is the `view.data_off` field and is not used by this branch.
> - `de_set_vbn_le` writes at `buffer + 0x1008`.
> 
> `bytes = max(bytes_per_index=0xF00, lco-cbo) + roff = 0x1000`; `kmalloc(0x1000)`.
> 
> ## 4. Fix test
> 
> A minimal branch-local fix was applied to 7.3.7:
> 
> ```
> if (aoff + sizeof(*e) > le32_to_cpu(hdr->used) ||
>     le16_to_cpu(e->size) < sizeof(*e) ||
>     aoff + le16_to_cpu(e->size) > le32_to_cpu(hdr->used))
>     goto dirty_vol;
> ```
> 
> Result with the same PoC:
> - no KASAN;
> - `ntfs3(sdb): Mark volume as dirty due to NTFS errors`;
> - `MOUNT_RC=0` (volume dirty / repair path, no out-of-bounds write).
> 
> Patch: `fix-alloc-boundary.patch`.
> Evidence: `dmesg-7.3.7-fix.txt`, `guest-7.3.7-fix.out`.
> 
> ## 5. Public status / duplicate risk
> 
> NVD keyword queries (2026-12-10):
> - `SetIndexEntryVcnAllocation` ??? 0 results.
> - `de_set_vbn_le` ??? 0 results.
> - `check_if_alloc_index` ??? 1 result: **CVE-2026-64532**.
> 
> CVE-2026-64532 is adjacent but not the same write:
> - It covers `UpdateRecordDataRoot` and `UpdateRecordDataAllocation` (`view.data_off` memmove).
> - Its fix adds `view.data_off + dlen <= e->size` checks at those two sites only.
> - It does **not** touch `SetIndexEntryVcnAllocation`, and does not validate `e->size`/`de_set_vbn_le`.
> - 7.3.7 already contains those two `view.data_off` checks (`fslog.c:3595` and `fslog.c:3806`), and this PoC still triggers. The public fix is therefore incomplete for the `SetIndexEntryVcnAllocation` path.
> - The vulnerable code is unchanged in v7.3.8, v7.4-rc1 and current master (`fslog.c` `case SetIndexEntryVcnAllocation`).
> 
> The two bugs share the weak `check_if_alloc_index()` helper. A maintainer could treat this as a variant of CVE-2026-64532 rather than a new CVE. That duplicate decision is the main open risk; the trigger, operation code (0x12 vs 0x21/0x22), field (`e->size` vs `view.data_off`) and write site are distinct, and the public fix does not mitigate this PoC.
> 
> ## 6. Severity / PR:L
> 
> G4 verified the desktop `PR:L` path on 2026-12-10 in a Debian trixie XFCE guest:
> 
> - `labuser` UID 1000, no sudo, active local X11 session (`Active=yes`, `Type=x11`, `Remote=no`).
> - `udisksctl mount -b /dev/sda` succeeded without an administrator password.
> - `findmnt` reported `/dev/sda ntfs3 rw,...`; `mount.ntfs-3g` was absent.
> - The same mount logged `BUG: KASAN: slab-out-of-bounds in do_action+0x6fb4/0x7c90` and `Write of size 8 ... task pool-0/275`.
> 
> The `task pool-0` KASAN task is a udisksd root worker; the mount request came from `labuser`. That is the standard udisks2 desktop architecture, not a root shell. G4 evidence: `g4-prl-20261210/G4-ACCEPTANCE-20261210.md`.
> 
> Verified CVSS 3.1 range:
> 
> ```
> AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:H = 7.1
> AV:L/AC:L/PR:L/UI:N/S:U/C:L/I:H/A:H = 7.3
> ```
> 
> - G5 proves the cross-object 8-byte write (`I:H`).
> - `C:H` is not proven; the fixup read is visible only in the lab kernel log.
> - `A:H` is treated as a potential availability impact; no panic was observed in the G4 run.
> - **Do not use 7.8.** It is an upper-bound hypothesis requiring `C:H`; it is not supported by the evidence.
> 
> PR:L chain (now reproduced, not merely assessed):
> 
> 1. A local user inserts a crafted NTFS USB/removable volume.
> 2. The desktop udisks2/GVFS mount service mounts it with the kernel `ntfs3` driver, without an administrator password.
> 3. The mount path reaches `ntfs_log_replay` and the crafted 0x12 action.
> 4. The attacker's privilege is the local desktop user; the write is in kernel context.
> 
> ## 7. Artifacts
> 
> Under `/home/user/vulnlab/ntfs3-alloc-eos-20261210/`:
> - `poc_alloc_eos_oob.img` ??? final PoC image (512 MiB).
> - `craft_alloc_eos.py` ??? final generator (includes the `e->size` at `e+8` correction).
> - `SHA256SUMS.txt`.
> - `dmesg-7.3.7-oob.txt`, `guest-7.3.7-oob.out`, `serial-7.3.7-oob.log`.
> - `dmesg-6.12-oob.txt`, `guest-6.12-oob.out` (earlier variant, same root cause).
> - `dmesg-7.3.7-fix.txt`, `guest-7.3.7-fix.out`, `fix-alloc-boundary.patch`.
> - `/tmp/linux-7.3.7` official source and `/tmp/fslog-v7.3.7.c` / `v7.3.8` / `v7.4-rc1` snapshots used for comparison.
> 
> ## 8. Next actions
> 
> 1. G4 is complete; do not re-run unless a regression is suspected.
> 2. Decide whether this is a new CVE or a CVE-2026-64532 variant; send the prepared G6 draft only after explicit `SEND G6`.
> 3. Audit other `de_set_vbn_le` / `e->size` callers for the same boundary pattern.


> bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
> [   59.012974] ==================================================================
> [   59.014861] BUG: KASAN: slab-out-of-bounds in do_action.isra.0+0x6b1e/0x73a0
> [   59.015629] Write of size 8 at addr ffff88800b2e3008 by task mount/758
> 
> [   59.016438] CPU: 1 UID: 0 PID: 758 Comm: mount Not tainted 7.3.7 #1 PREEMPT(lazy) 
> [   59.016649] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
> [   59.016836] Call Trace:
> [   59.016922]  <TASK>
> [   59.017004]  dump_stack_lvl+0x55/0x70
> [   59.017083]  print_report+0xcb/0x5e0
> [   59.017115]  ? do_action.isra.0+0x6b1e/0x73a0
> [   59.017140]  kasan_report+0xb8/0xf0
> [   59.017160]  ? do_action.isra.0+0x6b1e/0x73a0
> [   59.017181]  do_action.isra.0+0x6b1e/0x73a0
> [   59.017206]  ? read_next_log_rec+0x449/0xb80
> [   59.017225]  ? __pfx_do_action.isra.0+0x10/0x10
> [   59.017243]  ? run_lookup_entry+0xc2/0x360
> [   59.017260]  ? __pfx_read_next_log_rec+0x10/0x10
> [   59.017278]  ? __pfx_run_lookup_entry+0x10/0x10
> [   59.017298]  log_replay+0x8737/0xccb0
> [   59.017354]  ? __pfx_log_replay+0x10/0x10
> [   59.017378]  ? __pfx_ntfs_iget5_flags+0x10/0x10
> [   59.017408]  ntfs_loadlog_and_replay+0x3e2/0x500
> [   59.017429]  ? __pfx_ntfs_loadlog_and_replay+0x10/0x10
> [   59.017447]  ? __pfx_ni_find_attr+0x10/0x10
> [   59.017468]  ? iput+0x3c6/0x600
> [   59.017490]  ntfs_fill_super+0x1ce9/0x3f10
> [   59.017523]  ? __pfx_ntfs_fill_super+0x10/0x10
> [   59.017540]  ? __pfx_snprintf+0x10/0x10
> [   59.017570]  ? _raw_spin_lock+0x80/0xe0
> [   59.017590]  ? __pfx__raw_spin_lock+0x10/0x10
> [   59.017609]  ? sb_set_blocksize+0xd6/0x200
> [   59.017632]  ? setup_bdev_super+0x3ea/0x5e0
> [   59.017653]  ? __pfx_ntfs_fill_super+0x10/0x10
> [   59.017670]  get_tree_bdev_flags+0x2ea/0x550
> [   59.017690]  ? __pfx_get_tree_bdev_flags+0x10/0x10
> [   59.017707]  ? vfs_read+0x17a/0x910
> [   59.017726]  ? __pfx_vfs_read+0x10/0x10
> [   59.017744]  vfs_get_tree+0x83/0x2f0
> [   59.017764]  vfs_cmd_create+0xad/0x240
> [   59.017784]  __do_sys_fsconfig+0x6aa/0x7b0
> [   59.017802]  ? __pfx___do_sys_fsconfig+0x10/0x10
> [   59.017820]  ? handle_softirqs+0x17f/0x590
> [   59.017842]  ? fpregs_assert_state_consistent+0x5e/0xf0
> [   59.017866]  do_syscall_64+0xee/0x500
> [   59.017887]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> [   59.018027] RIP: 0033:0x7f70ec09946a
> [   59.018345] Code: 73 01 c3 48 8b 0d a6 39 0d 00 f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 00 00 00 00 66 90 49 89 ca b8 af 01 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d 76 39 0d 00 f7 d8 64 89 01 48
> [   59.018659] RSP: 002b:00007ffe2f88b7e8 EFLAGS: 00000246 ORIG_RAX: 00000000000001af
> [   59.019381] RAX: ffffffffffffffda RBX: 000055c704557a80 RCX: 00007f70ec09946a
> [   59.019419] RDX: 0000000000000000 RSI: 0000000000000006 RDI: 0000000000000003
> [   59.019454] RBP: 000055c704558c30 R08: 0000000000000000 R09: 0000000000000000
> [   59.019487] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> [   59.019518] R13: 00007f70ec229580 R14: 00007f70ec22b26c R15: 00007f70ec2103d6
> [   59.019578]  </TASK>
> 
> [   59.019659] Allocated by task 758:
> [   59.019746]  kasan_save_stack+0x24/0x50
> [   59.020058]  kasan_save_track+0x14/0x30
> [   59.020077]  __kasan_kmalloc+0x7f/0x90
> [   59.020091]  __kmalloc_noprof+0x1cd/0x4a0
> [   59.020110]  do_action.isra.0+0x14fc/0x73a0
> [   59.020126]  log_replay+0x8737/0xccb0
> [   59.020140]  ntfs_loadlog_and_replay+0x3e2/0x500
> [   59.020156]  ntfs_fill_super+0x1ce9/0x3f10
> [   59.020171]  get_tree_bdev_flags+0x2ea/0x550
> [   59.020188]  vfs_get_tree+0x83/0x2f0
> [   59.020203]  vfs_cmd_create+0xad/0x240
> [   59.020217]  __do_sys_fsconfig+0x6aa/0x7b0
> [   59.020230]  do_syscall_64+0xee/0x500
> [   59.020248]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> [   59.020320] The buggy address belongs to the object at ffff88800b2e2000
>                 which belongs to the cache kmalloc-4k of size 4096
> [   59.020363] The buggy address is located 8 bytes to the right of
>                 allocated 4096-byte region [ffff88800b2e2000, ffff88800b2e3000)
> 
> [   59.020479] The buggy address belongs to the physical page:
> [   59.020780] page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0xb2e0
> [   59.021209] head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
> [   59.021238] flags: 0x100000000000040(head|node=0|zone=1)
> [   59.021601] page_type: f5(slab)
> [   59.021825] raw: 0100000000000040 ffff888007042140 dead000000000122 0000000000000000
> [   59.021846] raw: 0000000000000000 0000000000040004 00000000f5000000 0000000000000000
> [   59.021893] head: 0100000000000040 ffff888007042140 dead000000000122 0000000000000000
> [   59.021924] head: 0000000000000000 0000000000040004 00000000f5000000 0000000000000000
> [   59.021938] head: 0100000000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
> [   59.021952] head: 0000000000000000 0000000000000000 00000000ffffffff 0000000000000000
> [   59.021990] page dumped because: kasan: bad access detected
> 
> [   59.022015] Memory state around the buggy address:
> [   59.022187]  ffff88800b2e2f00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> [   59.022218]  ffff88800b2e2f80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> [   59.022245] >ffff88800b2e3000: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
> [   59.022267]                       ^
> [   59.022329]  ffff88800b2e3080: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
> [   59.022342]  ffff88800b2e3100: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
> [   59.022371] ==================================================================
> [   59.036020] Disabling lock debugging due to kernel taint

> bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
> bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
> + dmesg -C
> + mkdir -p /mnt/dirty
> + mount -t ntfs3 -o rw,force /dev/sdb /mnt/dirty
> + RC=0
> + echo MOUNT_RC=0
> MOUNT_RC=0
> + mount
> + grep -E 'dirty|sdb'
> /dev/sdb on /mnt/dirty type ntfs3 (rw,relatime,uid=0,gid=0,force,iocharset=utf8,prealloc,ads)
> + head -20
> + ls -la /mnt/dirty
> total 5
> drwxrwxrwx 1 root root 4096 Dec  9 17:38 .
> drwxr-xr-x 3 root root 1024 Dec  9 20:01 ..
> + dmesg
> + tail -80
> [   59.017298]  log_replay+0x8737/0xccb0
> [   59.017354]  ? __pfx_log_replay+0x10/0x10
> [   59.017378]  ? __pfx_ntfs_iget5_flags+0x10/0x10
> [   59.017408]  ntfs_loadlog_and_replay+0x3e2/0x500
> [   59.017429]  ? __pfx_ntfs_loadlog_and_replay+0x10/0x10
> [   59.017447]  ? __pfx_ni_find_attr+0x10/0x10
> [   59.017468]  ? iput+0x3c6/0x600
> [   59.017490]  ntfs_fill_super+0x1ce9/0x3f10
> [   59.017523]  ? __pfx_ntfs_fill_super+0x10/0x10
> [   59.017540]  ? __pfx_snprintf+0x10/0x10
> [   59.017570]  ? _raw_spin_lock+0x80/0xe0
> [   59.017590]  ? __pfx__raw_spin_lock+0x10/0x10
> [   59.017609]  ? sb_set_blocksize+0xd6/0x200
> [   59.017632]  ? setup_bdev_super+0x3ea/0x5e0
> [   59.017653]  ? __pfx_ntfs_fill_super+0x10/0x10
> [   59.017670]  get_tree_bdev_flags+0x2ea/0x550
> [   59.017690]  ? __pfx_get_tree_bdev_flags+0x10/0x10
> [   59.017707]  ? vfs_read+0x17a/0x910
> [   59.017726]  ? __pfx_vfs_read+0x10/0x10
> [   59.017744]  vfs_get_tree+0x83/0x2f0
> [   59.017764]  vfs_cmd_create+0xad/0x240
> [   59.017784]  __do_sys_fsconfig+0x6aa/0x7b0
> [   59.017802]  ? __pfx___do_sys_fsconfig+0x10/0x10
> [   59.017820]  ? handle_softirqs+0x17f/0x590
> [   59.017842]  ? fpregs_assert_state_consistent+0x5e/0xf0
> [   59.017866]  do_syscall_64+0xee/0x500
> [   59.017887]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> [   59.018027] RIP: 0033:0x7f70ec09946a
> [   59.018345] Code: 73 01 c3 48 8b 0d a6 39 0d 00 f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 00 00 00 00 66 90 49 89 ca b8 af 01 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d 76 39 0d 00 f7 d8 64 89 01 48
> [   59.018659] RSP: 002b:00007ffe2f88b7e8 EFLAGS: 00000246 ORIG_RAX: 00000000000001af
> [   59.019381] RAX: ffffffffffffffda RBX: 000055c704557a80 RCX: 00007f70ec09946a
> [   59.019419] RDX: 0000000000000000 RSI: 0000000000000006 RDI: 0000000000000003
> [   59.019454] RBP: 000055c704558c30 R08: 0000000000000000 R09: 0000000000000000
> [   59.019487] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> [   59.019518] R13: 00007f70ec229580 R14: 00007f70ec22b26c R15: 00007f70ec2103d6
> [   59.019578]  </TASK>
> 
> [   59.019659] Allocated by task 758:
> [   59.019746]  kasan_save_stack+0x24/0x50
> [   59.020058]  kasan_save_track+0x14/0x30
> [   59.020077]  __kasan_kmalloc+0x7f/0x90
> [   59.020091]  __kmalloc_noprof+0x1cd/0x4a0
> [   59.020110]  do_action.isra.0+0x14fc/0x73a0
> [   59.020126]  log_replay+0x8737/0xccb0
> [   59.020140]  ntfs_loadlog_and_replay+0x3e2/0x500
> [   59.020156]  ntfs_fill_super+0x1ce9/0x3f10
> [   59.020171]  get_tree_bdev_flags+0x2ea/0x550
> [   59.020188]  vfs_get_tree+0x83/0x2f0
> [   59.020203]  vfs_cmd_create+0xad/0x240
> [   59.020217]  __do_sys_fsconfig+0x6aa/0x7b0
> [   59.020230]  do_syscall_64+0xee/0x500
> [   59.020248]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> [   59.020320] The buggy address belongs to the object at ffff88800b2e2000
>                 which belongs to the cache kmalloc-4k of size 4096
> [   59.020363] The buggy address is located 8 bytes to the right of
>                 allocated 4096-byte region [ffff88800b2e2000, ffff88800b2e3000)
> 
> [   59.020479] The buggy address belongs to the physical page:
> [   59.020780] page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0xb2e0
> [   59.021209] head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
> [   59.021238] flags: 0x100000000000040(head|node=0|zone=1)
> [   59.021601] page_type: f5(slab)
> [   59.021825] raw: 0100000000000040 ffff888007042140 dead000000000122 0000000000000000
> [   59.021846] raw: 0000000000000000 0000000000040004 00000000f5000000 0000000000000000
> [   59.021893] head: 0100000000000040 ffff888007042140 dead000000000122 0000000000000000
> [   59.021924] head: 0000000000000000 0000000000040004 00000000f5000000 0000000000000000
> [   59.021938] head: 0100000000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
> [   59.021952] head: 0000000000000000 0000000000000000 00000000ffffffff 0000000000000000
> [   59.021990] page dumped because: kasan: bad access detected
> 
> [   59.022015] Memory state around the buggy address:
> [   59.022187]  ffff88800b2e2f00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> [   59.022218]  ffff88800b2e2f80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> [   59.022245] >ffff88800b2e3000: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
> [   59.022267]                       ^
> [   59.022329]  ffff88800b2e3080: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
> [   59.022342]  ffff88800b2e3100: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
> [   59.022371] ==================================================================
> [   59.036020] Disabling lock debugging due to kernel taint

> --- a/fs/ntfs3/fslog.c
> +++ b/fs/ntfs3/fslog.c
> @@ -3733,6 +3733,12 @@
>  			goto dirty_vol;
>  		}
>  
> +		/* attr_off must address a complete NTFS_DE inside used. */
> +		if (aoff + sizeof(*e) > le32_to_cpu(hdr->used) ||
> +		    le16_to_cpu(e->size) < sizeof(*e) ||
> +		    aoff + le16_to_cpu(e->size) > le32_to_cpu(hdr->used))
> +			goto dirty_vol;
> +
>  		de_set_vbn_le(e, *(__le64 *)data);
>  
>  		a_dirty = true;

