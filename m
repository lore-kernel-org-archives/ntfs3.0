Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797801248;
	b=Zl5T55Jerq1ZLTVo2dkZfXsHbAOnUfA8JeYDWlxCrAYj4FOSxwfw9OE2aIff9JMNpU34
	 rE5VZgfBoXp8gRVQoDGxV4Y/afvAtwz3It04dqIYBJTUBFPWkeo8qd5jDwq0OcyUmXjxA
	 jVtDEFHszjuC9uZI1FyEqqZ7nyaVHa9OMPmkF88DucFUPKnPfgeyPNnFXv0KSTGVCoguV
	 F1Bs/5OIf6O6KDFcyxl2ydW57WT4Wuq1Pkl4yb4lHxcejZGSptny29+T/AjoIrFrbVYr5
	 9WL/TIxbg1MkyVTZbl+cA7+fHWYaT5AoeXUfa9iXhB5mt0Kk50B4PkG9a8INbsE5zqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=BuV+YCyaMXrTA/ALayEvc/0u8kVUJajQuhi7LcpVZKQ=;
	b=qSGbgPVAssnlQzT9KjhWwrpuue+GqYhiGjNALMeWxoSTX41FqDGmRvWI6kMmi/Nus6jy
	 9UILkcS3V8bxxl6Bs/htFDyTnPAntoa+CblI8w+uzekeVZViv1j4QaPTlQ7rnMtGRJ2XF
	 CRritonzaZpbpGz3s2BuWxYhkK1C+5Wf42z3X3g1iiQOckuoi12o5J8gvMjBoVi7grUxm
	 XpVD0CvsL7G2VgmwyNSgCOUxeiuPnXU4HscACChq66clAFPt163eiH4hGuXK3K+5VmZvt
	 om1iOl2IyLwfYp1sA5vyPbHw+w6M/67ngZ1QM2+3yH+sfZxrDuvZKu8qlZlz9XtM8cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmDzDjFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611DB606A32F
	for <ntfs3@lists.linux.dev>; Sun, 20 Dec 2026 21:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmDzDjFk
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7ec222ea4so31553357b3.1
        for <ntfs3@lists.linux.dev>; Sun, 20 Dec 2026 13:14:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801247; cv=none;
        d=google.com; s=arc-20260327;
        b=U9Kla2Ncj/4qFby9IimROvcnJBBRlL7L6O3l/zY/7nmTaLsPw1GpZYGwYIXsOlIsuT
         UaoSwEOl7iMzwcKBKZGhelGWO8GBk/ZjFTYetx+Z8vg5XhojT3YIkk/CZCFNN/o6Oq+Q
         FCglr+JOyF7RHAMepZRNInTRmzjmHkjR/8WzIV23mBn7mxLyBvyntuaMwo/vtjrnoZzS
         QGbBQ8axlDUnhuv/38iFvaNlGfq0xJbHVRtdFgeTx+R1yNw3hvAmlYnkKHpvHcTb7P+d
         1Rh3dqike9iL2hxps/T+RYaIxjg3mp/JhA9hqxfKhlpqdLUyrMHE/SvVwfxYuGI9wi5C
         GiKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BuV+YCyaMXrTA/ALayEvc/0u8kVUJajQuhi7LcpVZKQ=;
        fh=8Mxx1paKBLL0xykYasOtZrCa9fkGidddz5kTCkBWAqo=;
        b=WoscGqV+HXrvWmoabgDxQTh/QC6WBtl8t6CI/xlmy/y4sG4F9klP4pp8RYl8UF7DJ0
         AFuvfQ7lc+940wk2CjM5Sue1XK4s7OEqQ2UmI48SCn6+zVYAW8jrK/d08f8pOcz2dSZD
         p+Qf92Yz2/G90LR1Tm0lWcY8RAjqzi28aeGHyWSLsm4DI3yTpCEqUY7HrtDV1xcY1Gtr
         7sB7Sgp5rkiNfjvM8sknfOeBfS6sOqOW9bQT/iOae5twUgULjJu9o835NOCZbSy/IRSz
         5s/XcACIXAysgVhnrgfsb8xFRzl4CKl+tVGV1IeF9RYZKNLo8C2dkO/sBitSb+WgH3jC
         eWug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801247; x=1798406047; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BuV+YCyaMXrTA/ALayEvc/0u8kVUJajQuhi7LcpVZKQ=;
        b=GmDzDjFkC9w4hY41yKszn8c74/uLgjVdlFC57BR6h3wzZw+fRC/1/V5YYx/LlVfCZa
         4BcMTGHGzzKXLpdwyvEn9XC2sD3r/ASzPjmjxhsVWGbVcyvZE4QNe8lADAQrqLZpmUuW
         w+qy8w52a3sguirFKoLHnxnQSHngh7ZQOZN9usgFNTRruyXnCQKMxHk/FcJcoJe9lLdW
         rcSaQE8dd5zLLfhmyqLBHcl97qhyS2xOHKD6c+rgiRLpY1f421erDnPYskX3LHa6Lag0
         y10+vzlMSMf6skphudsphrOdFEDMN9+UkBgJlUlDBekEjJ1YtP2mdnM02QPIMv0H3hY0
         joPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801247; x=1798406047;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BuV+YCyaMXrTA/ALayEvc/0u8kVUJajQuhi7LcpVZKQ=;
        b=L1aS2qXlENA4bT1Mw28LeZ7eJcLOHPbG7KR58sS/dBGpIZ0IgOuPpGGm523Fead7SO
         xAwNMEJi4xzQz5SXvq7Dn00QluYxe+dOAc2zcuZW/FwVdWKm3RNyu5dTkvTK2wMP0jTO
         rtqn25D4f6QElwd86JH5mfq+hCro7OJpJctbVfn5Ds431yq6OAXnyiYcjwBVUwLoCM47
         sSAgTmChXB7rAzxHK2bwc+qc2QXN8T7TSR22pT3tipf81TD2ZWgch0/RApiIYl6SZIT4
         ELNr8ocNzv+eF+QVOtmiTlqXCM/jEfFg9/pjTe90shHN2reOVpA3DW6iOu484t1qWJXc
         1dsA==
X-Gm-Message-State: AB4q+uEAkNrUkiKGL3WbYbTDQKRaixGMYZp+cHAo+xvTTx7hroGZOb0T
	3HgxrCsnHI0iZuyq6nThI0CHUIFiPnMTR0EWWfPDXVzTnlJZHqzAoM+ufaxlG76NRUPmkQ4NXqH
	l5zOWnrrVmdxV1cigOzq5+WOZw5F7JPQ=
X-Gm-Gg: AZFdTZdESfVAtPLRbT+GaeQZvf6LjDYxGEkZuozkisdYMMZMM5vqRk8JqGMCv+HQP/t
	LwYfypnnmlVhyWDF8puzWnEhOLHG7NtJRl/PTHsSZEV3trInZ/9iXl9nz5GpegTbbE5A7taTisT
	77+S5AhzWtbag23f7QOXWIgRdBqMdtyIZOM2w5CnGjtLcQTt8kW87nfEI96BcYSj6wu2d+UCKhU
	TbYia/mwzbrG0M14S0edBv9bigrbXRBljr4ICwxiY32nkfAyJ6LDEUzYdgdURLN/sUJ2g4a6dLm
	oLwW+N5QcpxMHcYY5q0AQBxgrU4oMmxljd9EEwLbXSKyQ1MjQb480bs0A3/OHdem6z8YKxT4Bf7
	COIK8Z6qKIuUWiwjxvOtBdsuBNDyt1f4cWHu+I8uL1Q9nnm6tU6kZcad33R/SgDy3YyKLU4rscG
	HE9mOh98e9AE5z/huu5L93ApXnHUQLkCM=
X-Received: by 2002:a05:690e:d55:b0:680:c077:b7a with SMTP id
 956f58d0204a3-681da78b02dmr1073506d50.78.1797801247355; Sun, 20 Dec 2026
 13:14:07 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 22:14:06 +0100
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: No Thanks <lord.xidious@gmail.com>
Date: Sun, 20 Dec 2026 22:14:06 +0100
X-Gm-Features: Aa3M54pD0cygZs4bK0Jq3OVvzKXo7v2oAEWMqqxB61mgihZ1mEznmUOe96IWI1Y
Message-ID: <CAJiLh+00izAuhjOGxSFOk6vHcwtO2f8XF65N0mn1M1yCTftJzw@mail.gmail.com>
Subject: ntfs3: infinite loop in ntfs_compress_write() sparse-run guard,
 reintroduced by delalloc support
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000b9eec906631738da"

--000000000000b9eec906631738da
Content-Type: text/plain; charset="UTF-8"

Hi Konstantin,

ntfs_compress_write() in fs/ntfs3/file.c can spin forever on a
compressed file whose sparse run does not advance i_valid. I checked
this directly against the current torvalds/linux tree, not against
any downstream report.

Current code (fs/ntfs3/file.c, around line 1048):

	if (lcn == SPARSE_LCN) {
		ni->i_valid = valid =
			frame_vbo + ((u64)clen << sbi->cluster_bits);
		continue;
	}

This loop (while (valid < pos)) only terminates if valid keeps
increasing. If attr_data_get_block() returns clen == 0 for a sparse
run at a frame-aligned offset, the computed valid equals frame_vbo,
which can equal the current valid, so the loop never progresses.

This guard was already fixed once: commit
27b75ca4e51e3e4554dc85dbf1a0246c66106fd3
("fs/ntfs3: prevent infinite loops caused by the next valid being the
same") added exactly this check:

	if (lcn == SPARSE_LCN) {
		valid = frame_vbo + ((u64)clen << sbi->cluster_bits);
		if (ni->i_valid == valid) {
			err = -EINVAL;
			goto out;
		}
		ni->i_valid = valid;
		continue;
	}

It was then dropped by commit 10d7c95af043b45a85dc738c3271bf760ff3577e
("fs/ntfs3: add delayed-allocation (delalloc) support"), which
replaced the guarded version with the unguarded one shown above. I
confirmed both commits and the current state with git blame and git
show against torvalds/linux directly; this is not secondhand.

I reproduced the hang with a small constructed NTFS image (64 MiB,
512-byte sector, 4 KiB cluster) containing a compressed file with a
sparse run at VCN 0 and a real cluster at VCN 1, then issuing
pwrite(fd, "A", 1, 0x2000) past valid_size. The write never returns;
a second writer on the same inode goes to D state in
ntfs_file_write_iter.

Suggested fix: restore the equality check before assigning i_valid,
the same way 27b75ca4e51e did:

	if (lcn == SPARSE_LCN) {
		valid = frame_vbo + ((u64)clen << sbi->cluster_bits);
		if (ni->i_valid == valid) {
			err = -EINVAL;
			goto out;
		}
		ni->i_valid = valid;
		continue;
	}

Fixes: 10d7c95af043 ("fs/ntfs3: add delayed-allocation (delalloc) support")

This is a kernel-side spin holding the inode lock, reachable from a
mounted, write-enabled, malicious or corrupted NTFS image; I have not
found any memory corruption alongside it, just the hang.

Thanks,
David Fisk

--000000000000b9eec906631738da
Content-Type: text/plain; charset="US-ASCII"; name="ntfs3-report-verified.txt"
Content-Disposition: attachment; filename="ntfs3-report-verified.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 42301313a0f9fbce_0.1

SGkgS29uc3RhbnRpbiwKCm50ZnNfY29tcHJlc3Nfd3JpdGUoKSBpbiBmcy9udGZzMy9maWxlLmMg
Y2FuIHNwaW4gZm9yZXZlciBvbiBhCmNvbXByZXNzZWQgZmlsZSB3aG9zZSBzcGFyc2UgcnVuIGRv
ZXMgbm90IGFkdmFuY2UgaV92YWxpZC4gSSBjaGVja2VkCnRoaXMgZGlyZWN0bHkgYWdhaW5zdCB0
aGUgY3VycmVudCB0b3J2YWxkcy9saW51eCB0cmVlLCBub3QgYWdhaW5zdAphbnkgZG93bnN0cmVh
bSByZXBvcnQuCgpDdXJyZW50IGNvZGUgKGZzL250ZnMzL2ZpbGUuYywgYXJvdW5kIGxpbmUgMTA0
OCk6CgoJaWYgKGxjbiA9PSBTUEFSU0VfTENOKSB7CgkJbmktPmlfdmFsaWQgPSB2YWxpZCA9CgkJ
CWZyYW1lX3ZibyArICgodTY0KWNsZW4gPDwgc2JpLT5jbHVzdGVyX2JpdHMpOwoJCWNvbnRpbnVl
OwoJfQoKVGhpcyBsb29wICh3aGlsZSAodmFsaWQgPCBwb3MpKSBvbmx5IHRlcm1pbmF0ZXMgaWYg
dmFsaWQga2VlcHMKaW5jcmVhc2luZy4gSWYgYXR0cl9kYXRhX2dldF9ibG9jaygpIHJldHVybnMg
Y2xlbiA9PSAwIGZvciBhIHNwYXJzZQpydW4gYXQgYSBmcmFtZS1hbGlnbmVkIG9mZnNldCwgdGhl
IGNvbXB1dGVkIHZhbGlkIGVxdWFscyBmcmFtZV92Ym8sCndoaWNoIGNhbiBlcXVhbCB0aGUgY3Vy
cmVudCB2YWxpZCwgc28gdGhlIGxvb3AgbmV2ZXIgcHJvZ3Jlc3Nlcy4KClRoaXMgZ3VhcmQgd2Fz
IGFscmVhZHkgZml4ZWQgb25jZTogY29tbWl0IDI3Yjc1Y2E0ZTUxZTNlNDU1NGRjODVkYmYxYTAy
NDZjNjYxMDZmZDMKKCJmcy9udGZzMzogcHJldmVudCBpbmZpbml0ZSBsb29wcyBjYXVzZWQgYnkg
dGhlIG5leHQgdmFsaWQgYmVpbmcgdGhlCnNhbWUiKSBhZGRlZCBleGFjdGx5IHRoaXMgY2hlY2s6
CgoJaWYgKGxjbiA9PSBTUEFSU0VfTENOKSB7CgkJdmFsaWQgPSBmcmFtZV92Ym8gKyAoKHU2NClj
bGVuIDw8IHNiaS0+Y2x1c3Rlcl9iaXRzKTsKCQlpZiAobmktPmlfdmFsaWQgPT0gdmFsaWQpIHsK
CQkJZXJyID0gLUVJTlZBTDsKCQkJZ290byBvdXQ7CgkJfQoJCW5pLT5pX3ZhbGlkID0gdmFsaWQ7
CgkJY29udGludWU7Cgl9CgpJdCB3YXMgdGhlbiBkcm9wcGVkIGJ5IGNvbW1pdCAxMGQ3Yzk1YWYw
NDNiNDVhODVkYzczOGMzMjcxYmY3NjBmZjM1NzdlCigiZnMvbnRmczM6IGFkZCBkZWxheWVkLWFs
bG9jYXRpb24gKGRlbGFsbG9jKSBzdXBwb3J0IiksIHdoaWNoCnJlcGxhY2VkIHRoZSBndWFyZGVk
IHZlcnNpb24gd2l0aCB0aGUgdW5ndWFyZGVkIG9uZSBzaG93biBhYm92ZS4gSQpjb25maXJtZWQg
Ym90aCBjb21taXRzIGFuZCB0aGUgY3VycmVudCBzdGF0ZSB3aXRoIGdpdCBibGFtZSBhbmQgZ2l0
CnNob3cgYWdhaW5zdCB0b3J2YWxkcy9saW51eCBkaXJlY3RseTsgdGhpcyBpcyBub3Qgc2Vjb25k
aGFuZC4KCkkgcmVwcm9kdWNlZCB0aGUgaGFuZyB3aXRoIGEgc21hbGwgY29uc3RydWN0ZWQgTlRG
UyBpbWFnZSAoNjQgTWlCLAo1MTItYnl0ZSBzZWN0b3IsIDQgS2lCIGNsdXN0ZXIpIGNvbnRhaW5p
bmcgYSBjb21wcmVzc2VkIGZpbGUgd2l0aCBhCnNwYXJzZSBydW4gYXQgVkNOIDAgYW5kIGEgcmVh
bCBjbHVzdGVyIGF0IFZDTiAxLCB0aGVuIGlzc3VpbmcKcHdyaXRlKGZkLCAiQSIsIDEsIDB4MjAw
MCkgcGFzdCB2YWxpZF9zaXplLiBUaGUgd3JpdGUgbmV2ZXIgcmV0dXJuczsKYSBzZWNvbmQgd3Jp
dGVyIG9uIHRoZSBzYW1lIGlub2RlIGdvZXMgdG8gRCBzdGF0ZSBpbgpudGZzX2ZpbGVfd3JpdGVf
aXRlci4KClN1Z2dlc3RlZCBmaXg6IHJlc3RvcmUgdGhlIGVxdWFsaXR5IGNoZWNrIGJlZm9yZSBh
c3NpZ25pbmcgaV92YWxpZCwKdGhlIHNhbWUgd2F5IDI3Yjc1Y2E0ZTUxZSBkaWQ6CgoJaWYgKGxj
biA9PSBTUEFSU0VfTENOKSB7CgkJdmFsaWQgPSBmcmFtZV92Ym8gKyAoKHU2NCljbGVuIDw8IHNi
aS0+Y2x1c3Rlcl9iaXRzKTsKCQlpZiAobmktPmlfdmFsaWQgPT0gdmFsaWQpIHsKCQkJZXJyID0g
LUVJTlZBTDsKCQkJZ290byBvdXQ7CgkJfQoJCW5pLT5pX3ZhbGlkID0gdmFsaWQ7CgkJY29udGlu
dWU7Cgl9CgpGaXhlczogMTBkN2M5NWFmMDQzICgiZnMvbnRmczM6IGFkZCBkZWxheWVkLWFsbG9j
YXRpb24gKGRlbGFsbG9jKSBzdXBwb3J0IikKClRoaXMgaXMgYSBrZXJuZWwtc2lkZSBzcGluIGhv
bGRpbmcgdGhlIGlub2RlIGxvY2ssIHJlYWNoYWJsZSBmcm9tIGEKbW91bnRlZCwgd3JpdGUtZW5h
YmxlZCwgbWFsaWNpb3VzIG9yIGNvcnJ1cHRlZCBOVEZTIGltYWdlOyBJIGhhdmUgbm90CmZvdW5k
IGFueSBtZW1vcnkgY29ycnVwdGlvbiBhbG9uZ3NpZGUgaXQsIGp1c3QgdGhlIGhhbmcuCgpUaGFu
a3MsCkRhdmlkIEZpc2sK
--000000000000b9eec906631738da--
