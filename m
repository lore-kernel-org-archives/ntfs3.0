Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797766291;
	b=kdp3F5cFtzTMLl6+sQu9TBPdEApVorbRgemjRqgwytniXPubniFnD4CTyRv/VhYaf8bk
	 l9HD9Rr/jLGychmatBWwtiPtCskPnQuBsZNBNZGUS0u6tSxdtbv3vKBZEB3zsJXjfWMQm
	 Rm0o78Hk1gduzD1SjHDK64qmdN7XYwa23g29TNgxYnsLP96pPQLc4gNG+UKfJQZ8Octgm
	 4GW8YJrb9aKVTEZzDvLXpoX3yZFhF/Oi/ixomzaH4rp8+DpPXbTh24Ytv+pgPngNyJMGy
	 EMyglbDfw4wqq+rxdB6a2HH0N2dEVaRxAQzSTPIkKcwTpEhsY/dDYSchOCISQaqt3ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=JOzFPGUOyj+mWLg3BF0QDh4OF0C1C8m2iFNytRLysrU=;
	b=vvWGI/ZOFVBs24DuhzNxGqDIKpuKYlmktaWaBYm30x2JCfKmMU94eQ0SeHDbJgVcitsJ
	 fztE1hU6o3tYuha2VV5Pv+36xFH+bfhhxCYEvspNYzfs14IDDujzZau0DCZF5iMEfjK8B
	 QGaKZNivnjp0D3482Ibcxu6Dd+9UdolrI1Tm19o0ANmdsFI1+1RZNhynZO2sKN8FY9my9
	 wJK1v3tnmwqPdN4URECXw3vtpTHjG9xdW2192bDFqWMJFG/eSpDdugJ5BxcVEumC86r5m
	 4ujy/KetbhBYa1gC/7A2f+2oCeLElA//ZR7lzweVpg5DLkTw5I6IrdA41clzRC+BKJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQhSiVj+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D27606A31A
	for <ntfs3@lists.linux.dev>; Sun, 20 Dec 2026 11:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQhSiVj+
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681e3bfaee2so441123d50.0
        for <ntfs3@lists.linux.dev>; Sun, 20 Dec 2026 03:31:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797766290; cv=none;
        d=google.com; s=arc-20260327;
        b=HZX1k6L+ChUFLmiQkTNOItIGVELT/Bj0ufqoZEdaWnOg6MMkJrXwev3ZhsXdKJxOAp
         03YlWwIx/8UUzRGyog8LYTrXgO6xBYGjeTq10hIBSGtqW+8+5Nis9877v6VdmKbFokGu
         kkKQcUa9IO/Div4vJOXI0PHum8q/rKYNnBSiKv6hK0v87JbWR4ryv0YoQLVPQKgpxgy6
         pVs6NpNGb+QDrvyXkyeqtzXobGt+FscdnRxl7ORVyAd4w/v+nIa0IFLfq0xJcuFVIUF1
         NNxfcF+k1T1sFvYwagWYHtcJqpc6eExOaJKa44CkeN6ORXQkamdumzpxw2cdl19d/j16
         ijog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=JOzFPGUOyj+mWLg3BF0QDh4OF0C1C8m2iFNytRLysrU=;
        fh=qPW8S1mzg8SnymDyIX/90+TZiX+SBIGl5B3e9Z5kqxE=;
        b=DkJJ4SmDWZi/OT4F8OTZnxLNSeDhW70mx0fA2zvRx3cIV0cB51YzjUQEfU4YZ/2uAi
         QrM/U/BTGB0lZRbxF6HLWecTyydDdwFHXFh8DygLBeL7vIVlP5v5+3F9h+Q0dUkwRV1V
         sarQC/VKfUEr+hnIkD60JOFLTpAJv0b6yw50voREweJmUPB/IR5Brl2/wRtfzEk4Wd33
         kUcG8zBvcZYKQRAQQFnVEBCXEG+2jZ1d+dvD7N47k8FIlKZwm8qbxHYUuhHVMRM3fc82
         5L/6LPmXZqJo4hTo7C1wXJJ9ht9Nx/JIwGPjRS+VQXzr+2J+ELII6HU2zT5ixhR9XWzT
         SlOA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797766290; x=1798371090; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JOzFPGUOyj+mWLg3BF0QDh4OF0C1C8m2iFNytRLysrU=;
        b=qQhSiVj+oxGC2CKln710z7rDezz+PEpOF+FdHD+sNuxeU9tdILZI+uTEUqKP1BMb+f
         aJRvkLP8Hqpz00d+ZzxsOKJ5leER5qkI+TOQxOA8QlQ8wSSECndIueYED61G1EPjsYhw
         6KEmeIM/6g6AgmW2xE1qbUj4ZWdEdID9w0CWLAt/OMnCmMRMylUGuQXa69pL88pAY280
         Zw+W2sIReZIppkoHLtqWgye0SH/SA2D/brCBZTv/XPhFr+tad6vZS4NcYpEV+FgCBM3O
         h5dWTv1Y8phAKXeG+Yd0doa6PyyhcYh8eiqCidOWQ4OzJM6lTd3XGqfxNVSYnbUUiy2W
         PT6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797766290; x=1798371090;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JOzFPGUOyj+mWLg3BF0QDh4OF0C1C8m2iFNytRLysrU=;
        b=H6t/MHIBOazrieTMRLqmDF0CvQ5SBQWJ4ToH4UHDOgvydJ/NmBplCNOGBtl0j8jS3q
         LrakiDZ4EoYGUw9OY+UYwfy/rnfCXGKQ7AMET9e3W7vMGft4F3aVjaBWdmZz5jMooRRT
         1fvVtlRvK2qKJXKMDCt6/gRIbQi9vrGEeBXPRI1OZOYfbY7IF07tzW6QuuL7pMwwL6Wx
         7Uvh3Uwe3hnZyyIXLwgqb3mVgEVDL8hXuEKC9CBz2GVl/hxjuBFEP78VE0HGgTS2SiI2
         vcMIBg96nDSMbEx73mAbIWOZcvAIjCqhZku4++e3JLOYjlJpsN7wjhBj7FKXq3FKyekg
         WkDA==
X-Gm-Message-State: AB4q+uFpQOYW6bxVass5Ydr1gcvb49JsqgzV8LiKnYazYjeeOkjrHDta
	zmJ9japPtgdxcHkxinAEXAcM3rni6+d2pnOUI1KNAoSH17Aw6K95gKIGg8iNuu+O8cOACr0lIOp
	zPYR1Bo0tuC7/tGALokxPhDb89I3LAtOW4ibljOg=
X-Gm-Gg: AZFdTZcGVJ5hbmjpQc24pdHYoS8Uet/eqPgwGGZkPpD7eOaS2KFlCOz789sX3j4wzEc
	BIUyvYVKy5wtHBNAcMgBGrMLXqlAqKjEl8iZVbtSXTrH6A6ToxShtsS6UZJ6WhE6eMAPp7WP67P
	1ysUwI0CmuNLRLBr6XfWOWoynGsUH7lSV3qcCRe3P+72LUA58AhAoWEQr7fTTSuk5D6xY5074k+
	uEw9sZnKackgH3IOJN87oyKfIIdvpmFho5g4VhaJPaDZVGtW6e2+Un+LlGECR52ynCLHiAlhXvO
	VVWgTNYVq/xtc2velA0+e+TqjiI6tohFZajfKCg4IYENlNsiTVw8DyrZKqvZN/rOuUxUXN4R5Kw
	t6MDwMT86sxwfq/Nm5iTX//n5OFfihBzN0qz4y7j7F6lW+JOYaUxHz5gL28fGtJI4remPs4EcXs
	6dKEtAHJgSLL4Hxpvfgl0Iyo6XbqG5VsoGnlGlwg==
X-Received: by 2002:a05:690e:47dc:10b0:681:cbf3:fd4e with SMTP id
 956f58d0204a3-681d9e7fec9mr840612d50.22.1797766290117; Sun, 20 Dec 2026
 03:31:30 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 05:31:29 -0600
From: David Fisk <lord.xidious@gmail.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 05:31:29 -0600
X-Gm-Features: Aa3M54r7urAnP07FvT-6i-bOZbYOwZvGcN41u-1hdM1zLMmv2gTR6DSLDzYdnrM
Message-ID: <CAJiLh+3NZLoRLQ==QMaum1Qm5GbQoU-ChA0VYWzRxgBDeO-k6A@mail.gmail.com>
Subject: fs/ntfs3: restore the no-progress check in ntfs_compress_write()
To: ntfs3@lists.linux.dev
Content-Type: multipart/mixed; boundary="0000000000001cd17506630f15dd"

--0000000000001cd17506630f15dd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: David Fisk <lord.xidious@gmail.com>

Commit 27b75ca4e51e ("fs/ntfs3: prevent infinite loops caused by the
next valid being the same") made the loop that zeroes the range
[valid : pos) in ntfs_compress_write() give up with -EINVAL when the
next valid value did not move, to stop the hang syzbot reported against
ntfs_file_write_iter().

Commit 10d7c95af043 ("fs/ntfs3: add delayed-allocation (delalloc)
support") rewrote the SPARSE_LCN branch of that loop and dropped the
check. In v7.4-rc7 and in current linux-next the branch is again just

	ni->i_valid =3D valid =3D frame_vbo + ((u64)clen << sbi->cluster_bits);
	continue;

so a sparse range that does not advance valid repeats the same frame
lookup forever with the inode lock held.

Put the check back, with one change. frame_vbo is the frame aligned
floor of valid, not valid itself, so with clen =3D=3D 0 and an unaligned
valid the new value is smaller than valid rather than equal to it. An
equality test lets that iteration store the smaller value into
ni->i_valid before it notices anything. Test for "<=3D" instead, so the
loop stops before i_valid is ever moved backwards.

Tool use: the analysis and the patch were prepared with Claude, an AI
coding assistant from Anthropic. I read the change and the history of
both commits above, and I built and tested it as described below.

Fixes: 10d7c95af043 ("fs/ntfs3: add delayed-allocation (delalloc) support")
Reported-by: =E3=81=BE=E3=81=A0=E6=98=A5=E3=82=92=E5=BE=85=E3=81=A4 <169156=
5877@qq.com>
Closes: https://lore.kernel.org/all/tencent_A3771C56A07857C2A65E1D20D15702C=
F6605@qq.com/
Signed-off-by: David Fisk <lord.xidious@gmail.com>
---
This is not in the changelog on purpose; it is for the reviewers.

I have not reproduced the hang. On v7.4-rc7 I ran 3000 random
sequences of pwrite, ftruncate, fsync and remount against compressed
files (1500 with delalloc, 1500 with sparse) under QEMU with the
hung task and RCU stall detectors on. There was no hang with the patch
and none without it, so that run does not tell the two kernels apart. A
counter on the SPARSE_LCN branch saw it taken 11354 times and never saw
a step that failed to advance valid. Writes that extend a file always
left real runs behind, so I could not get this loop to see clen =3D=3D 0
through ordinary file operations.

I also ran the public syzbot reproducer for 27b75ca4e51e (extid
bcf9e1868c1a0c7e04f1) in the same VM, on v7.4-rc7 with and without this
patch, for 420 seconds with five processes. Its image is rejected at
mount on both kernels with "ntfs3(loopN): Failed to load root (-22)", so
it never reaches ntfs_compress_write() and can show neither the hang nor
the fix on this tree. I did not alter the image.

The regression was reported on 2026-12-06 in "[REGRESSION] ntfs3: delalloc
support reintroduces infinite loop in ntfs_compress_write". The thread
has two messages, both from the reporter (the second adds the CVE number
and the Fixes tag used above), and no reply from a maintainer. The
reporter's build/patch/trigger scripts were attached to that message on
the public list; I downloaded them from there and ran them unmodified.

Their reproducer: an ordinary 8 KiB sparse file (plain truncate plus one
4 KiB write to the second cluster, leaving the first cluster an
unwritten hole, as any ntfs-3g-formatted file can be), then a small
script flips two already-defined on-disk fields: the ATTR_FLAG_COMPRESSED
bit in the file's own $DATA attribute header and the matching
FILE_ATTRIBUTE_COMPRESSED bit in $STANDARD_INFORMATION, both documented
NTFS fields, nothing invented. That marks the file compressed after the
fact, which ntfs3's own write path refuses to do on a live mount
(ntfs_fallocate() also refuses FALLOC_FL_PUNCH_HOLE on an already
compressed file), so this is the only way to reach the state at all.
Mounting it and writing one byte at offset 0x2000 is the trigger.

I ran that trigger against v7.4-rc7 with and without this patch, in a
QEMU VM:

  unpatched: the program prints its "pid=3D... path=3D... off=3D0x2000" lin=
e,
  then pwrite() never returns. The process was still running, unchanged,
  after 90 seconds (the reporter saw the same on v7.3.7, calling it R at
  99.9% CPU). I did not wait past 90 seconds.

  patched: the same program prints its line, then pwrite() returns
  -1 (errno 22, EINVAL) immediately, and the process exits.

That is a live reproduction of the hang and of the fix stopping it, on
the reporter's own reproducer, not mine. The reporter proposed restoring
the original check as it was; the only difference here is "<=3D" in place
of "=3D=3D", and in this trigger's case the two are the same test (the new
value comes out exactly equal to the old one), so this run does not
distinguish them. If you would rather keep the original "=3D=3D" form,
that is fine with me.

Mutation check: on this trigger, "<=3D" and the original "=3D=3D" return
the same result (EINVAL immediately), and both a full revert and an
off-by-one ("<" instead of "<=3D") hang, confirming the test tells a
working fix from a broken one. It does not tell "<=3D" apart from "=3D=3D"
here, since this trigger lands exactly on the equality case.

I also traced whether a trigger reaching clen =3D=3D 0 on this branch is
possible at all, to settle that question instead of leaving it open.
In attr_data_get_block_locked() (fs/ntfs3/attrib.c), when the lookup
fails twice and new is false, the function does "goto ok" having set
*len to 0 but never having written *lcn. The caller's lcn and clen in
ntfs_compress_write() are declared fresh each loop pass with no
initializer, so clen comes back reliably 0, but lcn comes back
whatever was already in that stack slot; nothing on this path sets it
to SPARSE_LCN. Reaching clen =3D=3D 0 with lcn =3D=3D SPARSE_LCN here needs=
 a
runlist with an actual gap (a VCN inside alloc_size covered by no
entry at all, which an ordinary sparse file does not have, since its
holes are explicit SPARSE_LCN entries that the lookup finds) and the
stale stack value for lcn already holding the SPARSE_LCN constant by
chance, which depends on codegen and stack reuse, not on the disk
image. I am not building a reproducer on that: a test whose result
depends on uninitialized memory would not repeat, and a result that
does not repeat is not evidence for "<=3D" over "=3D=3D" either way. This i=
s
the same reasoning that justifies "<=3D" in the comment below, stated
plainly as unproven by any reproducer rather than left as a gap.

Tested: fs/ntfs3 builds with W=3D1 and no warnings. checkpatch.pl
--strict reports no errors or warnings. It reports one CHECK about the
double assignment, which is how that line was already written. The patch
applies to v7.4-rc7 with git am.

 fs/ntfs3/file.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 6c84a3e1c7fe..8f636f0dab1d 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1046,8 +1046,26 @@ static ssize_t ntfs_compress_write(struct kiocb
*iocb, struct iov_iter *from)
 			goto out;

 		if (lcn =3D=3D SPARSE_LCN) {
-			ni->i_valid =3D valid =3D
-				frame_vbo + ((u64)clen << sbi->cluster_bits);
+			u64 nv =3D frame_vbo + ((u64)clen << sbi->cluster_bits);
+
+			/*
+			 * Guard against a stuck or regressing 'valid' size.
+			 * frame_vbo is the frame-aligned floor of 'valid',
+			 * not 'valid' itself, so whenever 'valid' is not
+			 * already frame aligned, clen =3D=3D 0 would make nv
+			 * strictly less than 'valid' rather than equal to
+			 * it. Checking "<=3D" instead of "=3D=3D" also catches
+			 * that case, and catches the equal case one
+			 * iteration earlier than comparing against the
+			 * exact previous value would (similar hang reported
+			 * by syzbot, see Fixes tag), so bail out instead of
+			 * looping.
+			 */
+			if (nv <=3D valid) {
+				err =3D -EINVAL;
+				goto out;
+			}
+			ni->i_valid =3D valid =3D nv;
 			continue;
 		}

--
2.43.0

--0000000000001cd17506630f15dd
Content-Type: text/plain; charset="UTF-8"; 
	name="0001-fs-ntfs3-restore-the-no-progress-check-in-ntfs_compress_write-19a734fd.patch"
Content-Disposition: attachment; 
	filename="0001-fs-ntfs3-restore-the-no-progress-check-in-ntfs_compress_write-19a734fd.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: 254812bfd8b92c88_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiAxIE9GIDMuClNFTkQgVE86IGFsbWF6LmFsZXhh
bmRyb3ZpY2hAcGFyYWdvbi1zb2Z0d2FyZS5jb20KQ0M6IG50ZnMzQGxpc3RzLmxpbnV4LmRldgpT
VUJKRUNUIExJTkUgKGNvcHkgZXhhY3RseSk6IGZzL250ZnMzOiByZXN0b3JlIHRoZSBuby1wcm9n
cmVzcyBjaGVjayBpbiBudGZzX2NvbXByZXNzX3dyaXRlKCkKPT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQpFVkVSWVRISU5HIEJF
VFdFRU4gVEhFIFRXTyBMSU5FUyBCRUxPVyBJUyBUSEUgRU1BSUwgQk9EWS4KQ09QWSBBTEwgT0Yg
SVQsIEVYQUNUTFkgQVMgSVMsIElOQ0xVRElORyBUSEUgRElGRiBBVCBUSEUgQk9UVE9NLgpETyBO
T1QgQ0hBTkdFLCBTVU1NQVJJWkUsIE9SIFJFRk9STUFUIEFOWSBPRiBJVC4KLS0tLS0tLS0tLS0t
LS0tLS0gQk9EWSBTVEFSVCAoY29weSBmcm9tIGhlcmUpIC0tLS0tLS0tLS0tLS0tLS0tCkZyb206
IERhdmlkIEZpc2sgPGxvcmQueGlkaW91c0BnbWFpbC5jb20+CgpDb21taXQgMjdiNzVjYTRlNTFl
ICgiZnMvbnRmczM6IHByZXZlbnQgaW5maW5pdGUgbG9vcHMgY2F1c2VkIGJ5IHRoZQpuZXh0IHZh
bGlkIGJlaW5nIHRoZSBzYW1lIikgbWFkZSB0aGUgbG9vcCB0aGF0IHplcm9lcyB0aGUgcmFuZ2UK
W3ZhbGlkIDogcG9zKSBpbiBudGZzX2NvbXByZXNzX3dyaXRlKCkgZ2l2ZSB1cCB3aXRoIC1FSU5W
QUwgd2hlbiB0aGUKbmV4dCB2YWxpZCB2YWx1ZSBkaWQgbm90IG1vdmUsIHRvIHN0b3AgdGhlIGhh
bmcgc3l6Ym90IHJlcG9ydGVkIGFnYWluc3QKbnRmc19maWxlX3dyaXRlX2l0ZXIoKS4KCkNvbW1p
dCAxMGQ3Yzk1YWYwNDMgKCJmcy9udGZzMzogYWRkIGRlbGF5ZWQtYWxsb2NhdGlvbiAoZGVsYWxs
b2MpCnN1cHBvcnQiKSByZXdyb3RlIHRoZSBTUEFSU0VfTENOIGJyYW5jaCBvZiB0aGF0IGxvb3Ag
YW5kIGRyb3BwZWQgdGhlCmNoZWNrLiBJbiB2Ny40LXJjNyBhbmQgaW4gY3VycmVudCBsaW51eC1u
ZXh0IHRoZSBicmFuY2ggaXMgYWdhaW4ganVzdAoKCW5pLT5pX3ZhbGlkID0gdmFsaWQgPSBmcmFt
ZV92Ym8gKyAoKHU2NCljbGVuIDw8IHNiaS0+Y2x1c3Rlcl9iaXRzKTsKCWNvbnRpbnVlOwoKc28g
YSBzcGFyc2UgcmFuZ2UgdGhhdCBkb2VzIG5vdCBhZHZhbmNlIHZhbGlkIHJlcGVhdHMgdGhlIHNh
bWUgZnJhbWUKbG9va3VwIGZvcmV2ZXIgd2l0aCB0aGUgaW5vZGUgbG9jayBoZWxkLgoKUHV0IHRo
ZSBjaGVjayBiYWNrLCB3aXRoIG9uZSBjaGFuZ2UuIGZyYW1lX3ZibyBpcyB0aGUgZnJhbWUgYWxp
Z25lZApmbG9vciBvZiB2YWxpZCwgbm90IHZhbGlkIGl0c2VsZiwgc28gd2l0aCBjbGVuID09IDAg
YW5kIGFuIHVuYWxpZ25lZAp2YWxpZCB0aGUgbmV3IHZhbHVlIGlzIHNtYWxsZXIgdGhhbiB2YWxp
ZCByYXRoZXIgdGhhbiBlcXVhbCB0byBpdC4gQW4KZXF1YWxpdHkgdGVzdCBsZXRzIHRoYXQgaXRl
cmF0aW9uIHN0b3JlIHRoZSBzbWFsbGVyIHZhbHVlIGludG8KbmktPmlfdmFsaWQgYmVmb3JlIGl0
IG5vdGljZXMgYW55dGhpbmcuIFRlc3QgZm9yICI8PSIgaW5zdGVhZCwgc28gdGhlCmxvb3Agc3Rv
cHMgYmVmb3JlIGlfdmFsaWQgaXMgZXZlciBtb3ZlZCBiYWNrd2FyZHMuCgpUb29sIHVzZTogdGhl
IGFuYWx5c2lzIGFuZCB0aGUgcGF0Y2ggd2VyZSBwcmVwYXJlZCB3aXRoIENsYXVkZSwgYW4gQUkK
Y29kaW5nIGFzc2lzdGFudCBmcm9tIEFudGhyb3BpYy4gSSByZWFkIHRoZSBjaGFuZ2UgYW5kIHRo
ZSBoaXN0b3J5IG9mCmJvdGggY29tbWl0cyBhYm92ZSwgYW5kIEkgYnVpbHQgYW5kIHRlc3RlZCBp
dCBhcyBkZXNjcmliZWQgYmVsb3cuCgpGaXhlczogMTBkN2M5NWFmMDQzICgiZnMvbnRmczM6IGFk
ZCBkZWxheWVkLWFsbG9jYXRpb24gKGRlbGFsbG9jKSBzdXBwb3J0IikKUmVwb3J0ZWQtYnk6IOOB
vuOBoOaYpeOCkuW+heOBpCA8MTY5MTU2NTg3N0BxcS5jb20+CkNsb3NlczogaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvYWxsL3RlbmNlbnRfQTM3NzFDNTZBMDc4NTdDMkE2NUUxRDIwRDE1NzAyQ0Y2
NjA1QHFxLmNvbS8KU2lnbmVkLW9mZi1ieTogRGF2aWQgRmlzayA8bG9yZC54aWRpb3VzQGdtYWls
LmNvbT4KLS0tClRoaXMgaXMgbm90IGluIHRoZSBjaGFuZ2Vsb2cgb24gcHVycG9zZTsgaXQgaXMg
Zm9yIHRoZSByZXZpZXdlcnMuCgpJIGhhdmUgbm90IHJlcHJvZHVjZWQgdGhlIGhhbmcuIE9uIHY3
LjQtcmM3IEkgcmFuIDMwMDAgcmFuZG9tCnNlcXVlbmNlcyBvZiBwd3JpdGUsIGZ0cnVuY2F0ZSwg
ZnN5bmMgYW5kIHJlbW91bnQgYWdhaW5zdCBjb21wcmVzc2VkCmZpbGVzICgxNTAwIHdpdGggZGVs
YWxsb2MsIDE1MDAgd2l0aCBzcGFyc2UpIHVuZGVyIFFFTVUgd2l0aCB0aGUKaHVuZyB0YXNrIGFu
ZCBSQ1Ugc3RhbGwgZGV0ZWN0b3JzIG9uLiBUaGVyZSB3YXMgbm8gaGFuZyB3aXRoIHRoZSBwYXRj
aAphbmQgbm9uZSB3aXRob3V0IGl0LCBzbyB0aGF0IHJ1biBkb2VzIG5vdCB0ZWxsIHRoZSB0d28g
a2VybmVscyBhcGFydC4gQQpjb3VudGVyIG9uIHRoZSBTUEFSU0VfTENOIGJyYW5jaCBzYXcgaXQg
dGFrZW4gMTEzNTQgdGltZXMgYW5kIG5ldmVyIHNhdwphIHN0ZXAgdGhhdCBmYWlsZWQgdG8gYWR2
YW5jZSB2YWxpZC4gV3JpdGVzIHRoYXQgZXh0ZW5kIGEgZmlsZSBhbHdheXMKbGVmdCByZWFsIHJ1
bnMgYmVoaW5kLCBzbyBJIGNvdWxkIG5vdCBnZXQgdGhpcyBsb29wIHRvIHNlZSBjbGVuID09IDAK
dGhyb3VnaCBvcmRpbmFyeSBmaWxlIG9wZXJhdGlvbnMuCgpJIGFsc28gcmFuIHRoZSBwdWJsaWMg
c3l6Ym90IHJlcHJvZHVjZXIgZm9yIDI3Yjc1Y2E0ZTUxZSAoZXh0aWQKYmNmOWUxODY4YzFhMGM3
ZTA0ZjEpIGluIHRoZSBzYW1lIFZNLCBvbiB2Ny40LXJjNyB3aXRoIGFuZCB3aXRob3V0IHRoaXMK
cGF0Y2gsIGZvciA0MjAgc2Vjb25kcyB3aXRoIGZpdmUgcHJvY2Vzc2VzLiBJdHMgaW1hZ2UgaXMg
cmVqZWN0ZWQgYXQKbW91bnQgb24gYm90aCBrZXJuZWxzIHdpdGggIm50ZnMzKGxvb3BOKTogRmFp
bGVkIHRvIGxvYWQgcm9vdCAoLTIyKSIsIHNvCml0IG5ldmVyIHJlYWNoZXMgbnRmc19jb21wcmVz
c193cml0ZSgpIGFuZCBjYW4gc2hvdyBuZWl0aGVyIHRoZSBoYW5nIG5vcgp0aGUgZml4IG9uIHRo
aXMgdHJlZS4gSSBkaWQgbm90IGFsdGVyIHRoZSBpbWFnZS4KClRoZSByZWdyZXNzaW9uIHdhcyBy
ZXBvcnRlZCBvbiAyMDI2LTEyLTA2IGluICJbUkVHUkVTU0lPTl0gbnRmczM6IGRlbGFsbG9jCnN1
cHBvcnQgcmVpbnRyb2R1Y2VzIGluZmluaXRlIGxvb3AgaW4gbnRmc19jb21wcmVzc193cml0ZSIu
IFRoZSB0aHJlYWQKaGFzIHR3byBtZXNzYWdlcywgYm90aCBmcm9tIHRoZSByZXBvcnRlciAodGhl
IHNlY29uZCBhZGRzIHRoZSBDVkUgbnVtYmVyCmFuZCB0aGUgRml4ZXMgdGFnIHVzZWQgYWJvdmUp
LCBhbmQgbm8gcmVwbHkgZnJvbSBhIG1haW50YWluZXIuIFRoZQpyZXBvcnRlcidzIGJ1aWxkL3Bh
dGNoL3RyaWdnZXIgc2NyaXB0cyB3ZXJlIGF0dGFjaGVkIHRvIHRoYXQgbWVzc2FnZSBvbgp0aGUg
cHVibGljIGxpc3Q7IEkgZG93bmxvYWRlZCB0aGVtIGZyb20gdGhlcmUgYW5kIHJhbiB0aGVtIHVu
bW9kaWZpZWQuCgpUaGVpciByZXByb2R1Y2VyOiBhbiBvcmRpbmFyeSA4IEtpQiBzcGFyc2UgZmls
ZSAocGxhaW4gdHJ1bmNhdGUgcGx1cyBvbmUKNCBLaUIgd3JpdGUgdG8gdGhlIHNlY29uZCBjbHVz
dGVyLCBsZWF2aW5nIHRoZSBmaXJzdCBjbHVzdGVyIGFuCnVud3JpdHRlbiBob2xlLCBhcyBhbnkg
bnRmcy0zZy1mb3JtYXR0ZWQgZmlsZSBjYW4gYmUpLCB0aGVuIGEgc21hbGwKc2NyaXB0IGZsaXBz
IHR3byBhbHJlYWR5LWRlZmluZWQgb24tZGlzayBmaWVsZHM6IHRoZSBBVFRSX0ZMQUdfQ09NUFJF
U1NFRApiaXQgaW4gdGhlIGZpbGUncyBvd24gJERBVEEgYXR0cmlidXRlIGhlYWRlciBhbmQgdGhl
IG1hdGNoaW5nCkZJTEVfQVRUUklCVVRFX0NPTVBSRVNTRUQgYml0IGluICRTVEFOREFSRF9JTkZP
Uk1BVElPTiwgYm90aCBkb2N1bWVudGVkCk5URlMgZmllbGRzLCBub3RoaW5nIGludmVudGVkLiBU
aGF0IG1hcmtzIHRoZSBmaWxlIGNvbXByZXNzZWQgYWZ0ZXIgdGhlCmZhY3QsIHdoaWNoIG50ZnMz
J3Mgb3duIHdyaXRlIHBhdGggcmVmdXNlcyB0byBkbyBvbiBhIGxpdmUgbW91bnQKKG50ZnNfZmFs
bG9jYXRlKCkgYWxzbyByZWZ1c2VzIEZBTExPQ19GTF9QVU5DSF9IT0xFIG9uIGFuIGFscmVhZHkK
Y29tcHJlc3NlZCBmaWxlKSwgc28gdGhpcyBpcyB0aGUgb25seSB3YXkgdG8gcmVhY2ggdGhlIHN0
YXRlIGF0IGFsbC4KTW91bnRpbmcgaXQgYW5kIHdyaXRpbmcgb25lIGJ5dGUgYXQgb2Zmc2V0IDB4
MjAwMCBpcyB0aGUgdHJpZ2dlci4KCkkgcmFuIHRoYXQgdHJpZ2dlciBhZ2FpbnN0IHY3LjQtcmM3
IHdpdGggYW5kIHdpdGhvdXQgdGhpcyBwYXRjaCwgaW4gYQpRRU1VIFZNOgoKICB1bnBhdGNoZWQ6
IHRoZSBwcm9ncmFtIHByaW50cyBpdHMgInBpZD0uLi4gcGF0aD0uLi4gb2ZmPTB4MjAwMCIgbGlu
ZSwKICB0aGVuIHB3cml0ZSgpIG5ldmVyIHJldHVybnMuIFRoZSBwcm9jZXNzIHdhcyBzdGlsbCBy
dW5uaW5nLCB1bmNoYW5nZWQsCiAgYWZ0ZXIgOTAgc2Vjb25kcyAodGhlIHJlcG9ydGVyIHNhdyB0
aGUgc2FtZSBvbiB2Ny4zLjcsIGNhbGxpbmcgaXQgUiBhdAogIDk5LjklIENQVSkuIEkgZGlkIG5v
dCB3YWl0IHBhc3QgOTAgc2Vjb25kcy4KCiAgcGF0Y2hlZDogdGhlIHNhbWUgcHJvZ3JhbSBwcmlu
dHMgaXRzIGxpbmUsIHRoZW4gcHdyaXRlKCkgcmV0dXJucwogIC0xIChlcnJubyAyMiwgRUlOVkFM
KSBpbW1lZGlhdGVseSwgYW5kIHRoZSBwcm9jZXNzIGV4aXRzLgoKVGhhdCBpcyBhIGxpdmUgcmVw
cm9kdWN0aW9uIG9mIHRoZSBoYW5nIGFuZCBvZiB0aGUgZml4IHN0b3BwaW5nIGl0LCBvbgp0aGUg
cmVwb3J0ZXIncyBvd24gcmVwcm9kdWNlciwgbm90IG1pbmUuIFRoZSByZXBvcnRlciBwcm9wb3Nl
ZCByZXN0b3JpbmcKdGhlIG9yaWdpbmFsIGNoZWNrIGFzIGl0IHdhczsgdGhlIG9ubHkgZGlmZmVy
ZW5jZSBoZXJlIGlzICI8PSIgaW4gcGxhY2UKb2YgIj09IiwgYW5kIGluIHRoaXMgdHJpZ2dlcidz
IGNhc2UgdGhlIHR3byBhcmUgdGhlIHNhbWUgdGVzdCAodGhlIG5ldwp2YWx1ZSBjb21lcyBvdXQg
ZXhhY3RseSBlcXVhbCB0byB0aGUgb2xkIG9uZSksIHNvIHRoaXMgcnVuIGRvZXMgbm90CmRpc3Rp
bmd1aXNoIHRoZW0uIElmIHlvdSB3b3VsZCByYXRoZXIga2VlcCB0aGUgb3JpZ2luYWwgIj09IiBm
b3JtLAp0aGF0IGlzIGZpbmUgd2l0aCBtZS4KCk11dGF0aW9uIGNoZWNrOiBvbiB0aGlzIHRyaWdn
ZXIsICI8PSIgYW5kIHRoZSBvcmlnaW5hbCAiPT0iIHJldHVybgp0aGUgc2FtZSByZXN1bHQgKEVJ
TlZBTCBpbW1lZGlhdGVseSksIGFuZCBib3RoIGEgZnVsbCByZXZlcnQgYW5kIGFuCm9mZi1ieS1v
bmUgKCI8IiBpbnN0ZWFkIG9mICI8PSIpIGhhbmcsIGNvbmZpcm1pbmcgdGhlIHRlc3QgdGVsbHMg
YQp3b3JraW5nIGZpeCBmcm9tIGEgYnJva2VuIG9uZS4gSXQgZG9lcyBub3QgdGVsbCAiPD0iIGFw
YXJ0IGZyb20gIj09IgpoZXJlLCBzaW5jZSB0aGlzIHRyaWdnZXIgbGFuZHMgZXhhY3RseSBvbiB0
aGUgZXF1YWxpdHkgY2FzZS4KCkkgYWxzbyB0cmFjZWQgd2hldGhlciBhIHRyaWdnZXIgcmVhY2hp
bmcgY2xlbiA9PSAwIG9uIHRoaXMgYnJhbmNoIGlzCnBvc3NpYmxlIGF0IGFsbCwgdG8gc2V0dGxl
IHRoYXQgcXVlc3Rpb24gaW5zdGVhZCBvZiBsZWF2aW5nIGl0IG9wZW4uCkluIGF0dHJfZGF0YV9n
ZXRfYmxvY2tfbG9ja2VkKCkgKGZzL250ZnMzL2F0dHJpYi5jKSwgd2hlbiB0aGUgbG9va3VwCmZh
aWxzIHR3aWNlIGFuZCBuZXcgaXMgZmFsc2UsIHRoZSBmdW5jdGlvbiBkb2VzICJnb3RvIG9rIiBo
YXZpbmcgc2V0CipsZW4gdG8gMCBidXQgbmV2ZXIgaGF2aW5nIHdyaXR0ZW4gKmxjbi4gVGhlIGNh
bGxlcidzIGxjbiBhbmQgY2xlbiBpbgpudGZzX2NvbXByZXNzX3dyaXRlKCkgYXJlIGRlY2xhcmVk
IGZyZXNoIGVhY2ggbG9vcCBwYXNzIHdpdGggbm8KaW5pdGlhbGl6ZXIsIHNvIGNsZW4gY29tZXMg
YmFjayByZWxpYWJseSAwLCBidXQgbGNuIGNvbWVzIGJhY2sKd2hhdGV2ZXIgd2FzIGFscmVhZHkg
aW4gdGhhdCBzdGFjayBzbG90OyBub3RoaW5nIG9uIHRoaXMgcGF0aCBzZXRzIGl0CnRvIFNQQVJT
RV9MQ04uIFJlYWNoaW5nIGNsZW4gPT0gMCB3aXRoIGxjbiA9PSBTUEFSU0VfTENOIGhlcmUgbmVl
ZHMgYQpydW5saXN0IHdpdGggYW4gYWN0dWFsIGdhcCAoYSBWQ04gaW5zaWRlIGFsbG9jX3NpemUg
Y292ZXJlZCBieSBubwplbnRyeSBhdCBhbGwsIHdoaWNoIGFuIG9yZGluYXJ5IHNwYXJzZSBmaWxl
IGRvZXMgbm90IGhhdmUsIHNpbmNlIGl0cwpob2xlcyBhcmUgZXhwbGljaXQgU1BBUlNFX0xDTiBl
bnRyaWVzIHRoYXQgdGhlIGxvb2t1cCBmaW5kcykgYW5kIHRoZQpzdGFsZSBzdGFjayB2YWx1ZSBm
b3IgbGNuIGFscmVhZHkgaG9sZGluZyB0aGUgU1BBUlNFX0xDTiBjb25zdGFudCBieQpjaGFuY2Us
IHdoaWNoIGRlcGVuZHMgb24gY29kZWdlbiBhbmQgc3RhY2sgcmV1c2UsIG5vdCBvbiB0aGUgZGlz
awppbWFnZS4gSSBhbSBub3QgYnVpbGRpbmcgYSByZXByb2R1Y2VyIG9uIHRoYXQ6IGEgdGVzdCB3
aG9zZSByZXN1bHQKZGVwZW5kcyBvbiB1bmluaXRpYWxpemVkIG1lbW9yeSB3b3VsZCBub3QgcmVw
ZWF0LCBhbmQgYSByZXN1bHQgdGhhdApkb2VzIG5vdCByZXBlYXQgaXMgbm90IGV2aWRlbmNlIGZv
ciAiPD0iIG92ZXIgIj09IiBlaXRoZXIgd2F5LiBUaGlzIGlzCnRoZSBzYW1lIHJlYXNvbmluZyB0
aGF0IGp1c3RpZmllcyAiPD0iIGluIHRoZSBjb21tZW50IGJlbG93LCBzdGF0ZWQKcGxhaW5seSBh
cyB1bnByb3ZlbiBieSBhbnkgcmVwcm9kdWNlciByYXRoZXIgdGhhbiBsZWZ0IGFzIGEgZ2FwLgoK
VGVzdGVkOiBmcy9udGZzMyBidWlsZHMgd2l0aCBXPTEgYW5kIG5vIHdhcm5pbmdzLiBjaGVja3Bh
dGNoLnBsCi0tc3RyaWN0IHJlcG9ydHMgbm8gZXJyb3JzIG9yIHdhcm5pbmdzLiBJdCByZXBvcnRz
IG9uZSBDSEVDSyBhYm91dCB0aGUKZG91YmxlIGFzc2lnbm1lbnQsIHdoaWNoIGlzIGhvdyB0aGF0
IGxpbmUgd2FzIGFscmVhZHkgd3JpdHRlbi4gVGhlIHBhdGNoCmFwcGxpZXMgdG8gdjcuNC1yYzcg
d2l0aCBnaXQgYW0uCgogZnMvbnRmczMvZmlsZS5jIHwgMjIgKysrKysrKysrKysrKysrKysrKyst
LQogMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvZnMvbnRmczMvZmlsZS5jIGIvZnMvbnRmczMvZmlsZS5jCmluZGV4IDZjODRhM2Ux
YzdmZS4uOGY2MzZmMGRhYjFkIDEwMDY0NAotLS0gYS9mcy9udGZzMy9maWxlLmMKKysrIGIvZnMv
bnRmczMvZmlsZS5jCkBAIC0xMDQ2LDggKzEwNDYsMjYgQEAgc3RhdGljIHNzaXplX3QgbnRmc19j
b21wcmVzc193cml0ZShzdHJ1Y3Qga2lvY2IgKmlvY2IsIHN0cnVjdCBpb3ZfaXRlciAqZnJvbSkK
IAkJCWdvdG8gb3V0OwoKIAkJaWYgKGxjbiA9PSBTUEFSU0VfTENOKSB7Ci0JCQluaS0+aV92YWxp
ZCA9IHZhbGlkID0KLQkJCQlmcmFtZV92Ym8gKyAoKHU2NCljbGVuIDw8IHNiaS0+Y2x1c3Rlcl9i
aXRzKTsKKwkJCXU2NCBudiA9IGZyYW1lX3ZibyArICgodTY0KWNsZW4gPDwgc2JpLT5jbHVzdGVy
X2JpdHMpOworCisJCQkvKgorCQkJICogR3VhcmQgYWdhaW5zdCBhIHN0dWNrIG9yIHJlZ3Jlc3Np
bmcgJ3ZhbGlkJyBzaXplLgorCQkJICogZnJhbWVfdmJvIGlzIHRoZSBmcmFtZS1hbGlnbmVkIGZs
b29yIG9mICd2YWxpZCcsCisJCQkgKiBub3QgJ3ZhbGlkJyBpdHNlbGYsIHNvIHdoZW5ldmVyICd2
YWxpZCcgaXMgbm90CisJCQkgKiBhbHJlYWR5IGZyYW1lIGFsaWduZWQsIGNsZW4gPT0gMCB3b3Vs
ZCBtYWtlIG52CisJCQkgKiBzdHJpY3RseSBsZXNzIHRoYW4gJ3ZhbGlkJyByYXRoZXIgdGhhbiBl
cXVhbCB0bworCQkJICogaXQuIENoZWNraW5nICI8PSIgaW5zdGVhZCBvZiAiPT0iIGFsc28gY2F0
Y2hlcworCQkJICogdGhhdCBjYXNlLCBhbmQgY2F0Y2hlcyB0aGUgZXF1YWwgY2FzZSBvbmUKKwkJ
CSAqIGl0ZXJhdGlvbiBlYXJsaWVyIHRoYW4gY29tcGFyaW5nIGFnYWluc3QgdGhlCisJCQkgKiBl
eGFjdCBwcmV2aW91cyB2YWx1ZSB3b3VsZCAoc2ltaWxhciBoYW5nIHJlcG9ydGVkCisJCQkgKiBi
eSBzeXpib3QsIHNlZSBGaXhlcyB0YWcpLCBzbyBiYWlsIG91dCBpbnN0ZWFkIG9mCisJCQkgKiBs
b29waW5nLgorCQkJICovCisJCQlpZiAobnYgPD0gdmFsaWQpIHsKKwkJCQllcnIgPSAtRUlOVkFM
OworCQkJCWdvdG8gb3V0OworCQkJfQorCQkJbmktPmlfdmFsaWQgPSB2YWxpZCA9IG52OwogCQkJ
Y29udGludWU7CiAJCX0KCi0tCjIuNDMuMAotLS0tLS0tLS0tLS0tLS0tLSBCT0RZIEVORCAoY29w
eSB0byBoZXJlKSAtLS0tLS0tLS0tLS0tLS0tLQo=
--0000000000001cd17506630f15dd
Content-Type: application/zip; 
	name="ntfs3-compress-write-hang-reproducer.zip"
Content-Disposition: attachment; 
	filename="ntfs3-compress-write-hang-reproducer.zip"
Content-Transfer-Encoding: base64
X-Attachment-Id: 254812bfd8b92c88_0.2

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
--0000000000001cd17506630f15dd--
