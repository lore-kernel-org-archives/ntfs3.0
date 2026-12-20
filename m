Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797766220;
	b=SHKFC5QzHl06gwc2g9/JSXDlYUOA9wZeBqXV5R44DfH/cVGO4l0JFHEKVQnXG1Umtbkz
	 xIif1e0KhHGplvseXFpb2v0/Iv0FTQHfrYm3zd98PR0a3ShVz5lBrtK7tGFBH7WOwQL+h
	 pDxU4w+MlRlUidgmg7VWaHyUhuqTloti5f1Y51Q23tau3YpGIz1gmk8mroAW3v14RwpIZ
	 lLUeaIn/Ar0qK5grzxCeSLehSPAzShwjksejJXILWVS9sIcFLlI1mYf1QNDDJC1xda7L5
	 vd4lTM6rqfmdhiIa/8xxD0T3IDXKoSSF1pi3dsCM5iJd8Wn2NrkLvy88pbL3UViI0mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=OuemmWJjG8MZMDn9wNYHNmfZZApxygrDr27R02Mq6ko=;
	b=v1P9f29ZUftrONd1p64wlqaIV1RUjroH1Mvm7PlaMl12IQDWc60nL1vuCa8pxf4bD5EC
	 Gtqt8dbRIhYC3Q5r9FduRWzSbhD5FVDzVhWakuiIh2/0y79LtcTFQwXj+x/45h5kpOeg+
	 G8TawYS5ehQjTspo1GZmzjj7WQ6o2SKbYRPCpjpm9bDrTZuflGsLF1OZ4Ei+HyOAocwWP
	 G+Qk4BWc4pcb0D6mnCwAfhS4JGfqmAART1qzREQVBNd7nvI3pN1q7BOh5gCZ+Yo+9Gjco
	 wMySe1DCDLh6wXLpZrLmM1olZ6A8CZyi8IOje1V91WYxCHUpOE0ffYSQ6UggIGDspRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHbyodIJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35E7606A32F
	for <ntfs3@lists.linux.dev>; Sun, 20 Dec 2026 11:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35E7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHbyodIJ
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da564d9f2so2887698d50.1
        for <ntfs3@lists.linux.dev>; Sun, 20 Dec 2026 03:30:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797766219; cv=none;
        d=google.com; s=arc-20260327;
        b=cF8g1N5Wq6G3T+SgkOwcfGG2hfb/r3bZ6SqQbqVtJWjbP33JUusR+VUQYX2+OYi2m/
         HFSMymGKxGcFaNhQgKLDR6CV8Td4QSUsaTNUaaJVRJA4GInG4e7DkV2TyXwzz0DTyEsg
         P4PId+/YIY2EeBhobE77VWASnkKVLmKms8J4axbhPlJEIK2wSy4QvlJO/N7XYdEHM2t8
         VdUyeWoZqr4UmPXjUtUa0LUggK3s+iPNwi75VgWWxTg1aXhMFz2L/izwIrt4pdYgH+fj
         JDYfEolhQlsDbvat8XoO3qU+PbD3NGFBO/ujy95p4eptcox9OnhDsW+b3Zs4JJOACDha
         SXeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=OuemmWJjG8MZMDn9wNYHNmfZZApxygrDr27R02Mq6ko=;
        fh=3t5ErjOmvDKflzP8FOCLvUz0IXNmnaeAezCxzznGVss=;
        b=NWgb9pXbd0QRJqpboCaFx/qEJUsm3y5Q5q4gx8tGxzDC205KQNs8MsN7+8uuiOQK+g
         VfDbN0rx8rREF6XPbsuof2ED3g+teiorvr04WLagrzb5MjexWEeGyDfjQxVeydgOVaek
         JRLRddaey+687s6l50xvcaJPOrgwQIypDVEEHprrrxhCHZ7MZEeKCPZmouUSpxG7lsFD
         KbdKJEceuNwFkAdPoR132TUQEPnOcAADeM2UV6xDL0RDCBEfWQUAATBxYZCPHmcAdklU
         0lfs8GUcyBmsB5BHHP78959ADhQUrCn09TPrC+7gaOXZ8/lu2UwH9ZJDMBLpWrOYvULE
         CstQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797766219; x=1798371019; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OuemmWJjG8MZMDn9wNYHNmfZZApxygrDr27R02Mq6ko=;
        b=HHbyodIJeNpztX9dsn7W8C4DNQCrCW6YLwGbw8Z8JXjJG2+jnDNbhTo5hpyi1Ncg14
         H2x4DdwL5fLUJemoQyOCsZST/awoJP024tROhJRLUjW6sAr1FHV/p+4QppUFcNitzIOZ
         AH3PZzm6GUSvQHiug9aF1TyItioAqUYlpSGuXHUmPE+bh96Ed1H4pQ6uZ8cPPRWR0+so
         svY2mbSdhIA3uPEcOmOqwuJZN8Y0ATn/gFAMfifu7u7/aBWlWBJsTAOWLTBBpScGadZu
         Kv1DSL353PRdydv3GA3cSwrxg8sA3i2fnmlVdmbCGuAtBVGotKU8UE3TAdVXy1Y6FeWp
         H6Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797766219; x=1798371019;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OuemmWJjG8MZMDn9wNYHNmfZZApxygrDr27R02Mq6ko=;
        b=2pVkWvB7ezHMEr4JknFLkoN2GtLeCWIDw95HBNEllX6waFPe0e4nblW6GqNSRV94pH
         D3BYJNrJkZ3H898//6ORik3gyQdJPzfXw2jrrlNF9fYRCFXaNsMx4BxN/7tyya0RtZLZ
         Zt+3U9+xq9kw6pUPx2PMQOT08sQN8/DI7R4OZp+PCpdf3bTKEhmu9yUivkeHoHiM4ZO8
         ZtUwJ4Flsv93szMm+AqEm+neR3otJzVlb+P5yD6EFbdnpnMF32avd23jq4p+5MHmLP8R
         6I9nps8EcsL9uNOmktYcLDes65xlOfT9r3lSdu1ImR7upuheh/ibjSWPrIwQvD+DJPc2
         jz6w==
X-Gm-Message-State: AB4q+uF/wEJ1lQKgdXfed+XyolsgQL/4zJjHstaw0UByxSv/0i+jlj9V
	euZm8JLlOy8wGJZVPCtDI5An8kR50RBdNQSKLC/FEHCHD3GSGSxHboxYWBRW7kBsFSlgIf6REyd
	osM+t0rkqLKpJWLXYgqZ+E8wCWWBNSCHW9AK8/QQ=
X-Gm-Gg: AZFdTZcCvuWDnxVmB0ygKS19jwECft0eLCZkqmi4o2Ol4xEc/4LyUagqL+prGb3iYji
	9aJRGBzgKPRRJ0ddRXUP7D8WqIbzLe79gemAcRnNN2Oz2K3kZqHHK/G9SHAcRmslbSGZPxx/7/O
	jCPsI53XfDfPOwtrFLEn04ABm3LZ2geEAS6IWskd+khgab5AVzyx5HMykqjrAF8960w+n1k8GWz
	ljw4P6W22SecMJ95t5YIwsUoNSlQU1kTx5nwvjFQava+RoFrjflpry6YgxtTlZJx0BN2vNKNJ7Q
	p84p8beDDCIDq/F4RR+z17Kz56Vk36vVVFpRa64srYox/ujkmzb6F+h8NuyDfLqzVa3qHEPDeaU
	rF4Xeaa3mJ5fFRwCOrfVzqmB8RApJV+1LGLY/oHnTKau8d9pVtuoJTXWMwAka0h/UVYoEj+4Ln9
	PEgI62VrxZsd7AR2Vf8gVCZEK58bUj7XnHZOxR
X-Received: by 2002:a05:690e:b86:b0:67d:bfa8:5d7a with SMTP id
 956f58d0204a3-681d9e7f9b2mr1607546d50.91.1797766217931; Sun, 20 Dec 2026
 03:30:17 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 12:30:17 +0100
From: No Thanks <lord.xidious@gmail.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:30:17 +0100
X-Gm-Features: Aa3M54qFcNWsz-xZUC6h7teqAvsUbSwIZ_ze14hFxe1R-Tl9MCAvv5kC5F2mmyM
Message-ID: <CAJiLh+2J2TeOaEHVBtwy=v0Z0OpogxXT6eda87CzOjqpoVHn5A@mail.gmail.com>
Subject: Re: [REGRESSION] ntfs3: delalloc support reintroduces infinite loop
 in ntfs_compress_write
To: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev
Content-Type: multipart/mixed; boundary="000000000000cf5ad306630f10fe"

--000000000000cf5ad306630f10fe
Content-Type: text/plain; charset="UTF-8"

Hi,

I ran your build_hang.sh, patch_hang.py and hang_write.c, unmodified,
against v7.4-rc7. The hang is still there, and a small patch fixes it.

Setup: truncate -s 64M, mkntfs -F -Q -s 512 -c 4096, then your
build_hang.sh (truncate the trigger file to 8192, dd one 4 KiB block
into the second cluster, leaving the first an unwritten hole), then
your patch_hang.py to flip the compressed bit in $DATA and
$STANDARD_INFORMATION. I ran hang_write against the resulting hang.img
in a QEMU VM on two builds of v7.4-rc7.

Unpatched: hang_write prints its pid/path/off line, then pwrite()
never returns. I left it running and checked back at 90 seconds; it
was still there, unchanged. That matches what you saw on v7.3.7 (R at
99.9% CPU).

With a patch that restores the dropped guard: pwrite() returns -1
with errno 22 (EINVAL) right away, and hang_write exits.

The patch puts back a check in the SPARSE_LCN branch of
ntfs_compress_write(), guarding against the next valid value failing
to move forward. It differs from the original 27b75ca4e51e guard in
one way: it tests "nv <= valid" instead of "nv == valid". frame_vbo is
the frame aligned floor of valid, so if clen were ever 0 with valid
unaligned, the computed value would come out less than valid rather
than equal to it, and an equality test would let that one iteration
through before noticing. I looked into whether that is reachable: in
attr_data_get_block_locked(), the path that can leave clen at 0 also
leaves lcn unset, so getting SPARSE_LCN out of it needs the caller's
uninitialized stack slot to already hold that value by chance, not
anything a runlist or an on-disk layout can force. So I am not
claiming "<=" catches a real case "==" misses, only that it is no
weaker and happens to read slightly clearer to me. In your trigger
the new value comes out exactly equal to the old one, so this run
does not tell the two forms apart; either stops it. I have no
objection to carrying the original "==" form instead if that is
preferred.

Patch:

Fixes: 10d7c95af043 ("fs/ntfs3: add delayed-allocation (delalloc) support")

--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1046,8 +1046,16 @@ static ssize_t ntfs_compress_write(struct kiocb
*iocb, struct iov_iter *from)
 			goto out;

 		if (lcn == SPARSE_LCN) {
-			ni->i_valid = valid =
-				frame_vbo + ((u64)clen << sbi->cluster_bits);
+			u64 nv = frame_vbo + ((u64)clen << sbi->cluster_bits);
+
+			if (nv <= valid) {
+				err = -EINVAL;
+				goto out;
+			}
+			ni->i_valid = valid = nv;
 			continue;
 		}

It builds with W=1 and no warnings, and checkpatch.pl --strict reports
no errors or warnings (one CHECK about the double assignment, which
was already in the line before this change).

The analysis and the patch were prepared with the help of Claude, an
AI coding assistant. I read the change, your scripts and your report,
and ran the test myself.

Tested-by: David Fisk <lord.xidious@gmail.com>

--000000000000cf5ad306630f10fe
Content-Type: text/plain; charset="US-ASCII"; 
	name="0003-reply-ntfs3-reporter-test-results-73544700.txt"
Content-Disposition: attachment; 
	filename="0003-reply-ntfs3-reporter-test-results-73544700.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: d968cd39b4eb1082_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiAzIE9GIDMuClNFTkQgVE86IGFsbWF6LmFsZXhh
bmRyb3ZpY2hAcGFyYWdvbi1zb2Z0d2FyZS5jb20KQ0M6IG50ZnMzQGxpc3RzLmxpbnV4LmRldiwg
bGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZywgc3RhYmxlQHZnZXIua2VybmVsLm9yZywgcmVn
cmVzc2lvbnNAbGlzdHMubGludXguZGV2LCAxNjkxNTY1ODc3QHFxLmNvbQpTVUJKRUNUIExJTkUg
KGNvcHkgZXhhY3RseSk6IFJlOiBbUkVHUkVTU0lPTl0gbnRmczM6IGRlbGFsbG9jIHN1cHBvcnQg
cmVpbnRyb2R1Y2VzIGluZmluaXRlIGxvb3AgaW4gbnRmc19jb21wcmVzc193cml0ZQo9PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
CkVWRVJZVEhJTkcgQkVUV0VFTiBUSEUgVFdPIExJTkVTIEJFTE9XIElTIFRIRSBFTUFJTCBCT0RZ
LgpDT1BZIEFMTCBPRiBJVCwgRVhBQ1RMWSBBUyBJUywgSU5DTFVESU5HIFRIRSBESUZGLgpETyBO
T1QgQ0hBTkdFLCBTVU1NQVJJWkUsIE9SIFJFRk9STUFUIEFOWSBPRiBJVC4KLS0tLS0tLS0tLS0t
LS0tLS0gQk9EWSBTVEFSVCAoY29weSBmcm9tIGhlcmUpIC0tLS0tLS0tLS0tLS0tLS0tCkhpLAoK
SSByYW4geW91ciBidWlsZF9oYW5nLnNoLCBwYXRjaF9oYW5nLnB5IGFuZCBoYW5nX3dyaXRlLmMs
IHVubW9kaWZpZWQsCmFnYWluc3QgdjcuNC1yYzcuIFRoZSBoYW5nIGlzIHN0aWxsIHRoZXJlLCBh
bmQgYSBzbWFsbCBwYXRjaCBmaXhlcyBpdC4KClNldHVwOiB0cnVuY2F0ZSAtcyA2NE0sIG1rbnRm
cyAtRiAtUSAtcyA1MTIgLWMgNDA5NiwgdGhlbiB5b3VyCmJ1aWxkX2hhbmcuc2ggKHRydW5jYXRl
IHRoZSB0cmlnZ2VyIGZpbGUgdG8gODE5MiwgZGQgb25lIDQgS2lCIGJsb2NrCmludG8gdGhlIHNl
Y29uZCBjbHVzdGVyLCBsZWF2aW5nIHRoZSBmaXJzdCBhbiB1bndyaXR0ZW4gaG9sZSksIHRoZW4K
eW91ciBwYXRjaF9oYW5nLnB5IHRvIGZsaXAgdGhlIGNvbXByZXNzZWQgYml0IGluICREQVRBIGFu
ZAokU1RBTkRBUkRfSU5GT1JNQVRJT04uIEkgcmFuIGhhbmdfd3JpdGUgYWdhaW5zdCB0aGUgcmVz
dWx0aW5nIGhhbmcuaW1nCmluIGEgUUVNVSBWTSBvbiB0d28gYnVpbGRzIG9mIHY3LjQtcmM3LgoK
VW5wYXRjaGVkOiBoYW5nX3dyaXRlIHByaW50cyBpdHMgcGlkL3BhdGgvb2ZmIGxpbmUsIHRoZW4g
cHdyaXRlKCkKbmV2ZXIgcmV0dXJucy4gSSBsZWZ0IGl0IHJ1bm5pbmcgYW5kIGNoZWNrZWQgYmFj
ayBhdCA5MCBzZWNvbmRzOyBpdAp3YXMgc3RpbGwgdGhlcmUsIHVuY2hhbmdlZC4gVGhhdCBtYXRj
aGVzIHdoYXQgeW91IHNhdyBvbiB2Ny4zLjcgKFIgYXQKOTkuOSUgQ1BVKS4KCldpdGggYSBwYXRj
aCB0aGF0IHJlc3RvcmVzIHRoZSBkcm9wcGVkIGd1YXJkOiBwd3JpdGUoKSByZXR1cm5zIC0xCndp
dGggZXJybm8gMjIgKEVJTlZBTCkgcmlnaHQgYXdheSwgYW5kIGhhbmdfd3JpdGUgZXhpdHMuCgpU
aGUgcGF0Y2ggcHV0cyBiYWNrIGEgY2hlY2sgaW4gdGhlIFNQQVJTRV9MQ04gYnJhbmNoIG9mCm50
ZnNfY29tcHJlc3Nfd3JpdGUoKSwgZ3VhcmRpbmcgYWdhaW5zdCB0aGUgbmV4dCB2YWxpZCB2YWx1
ZSBmYWlsaW5nCnRvIG1vdmUgZm9yd2FyZC4gSXQgZGlmZmVycyBmcm9tIHRoZSBvcmlnaW5hbCAy
N2I3NWNhNGU1MWUgZ3VhcmQgaW4Kb25lIHdheTogaXQgdGVzdHMgIm52IDw9IHZhbGlkIiBpbnN0
ZWFkIG9mICJudiA9PSB2YWxpZCIuIGZyYW1lX3ZibyBpcwp0aGUgZnJhbWUgYWxpZ25lZCBmbG9v
ciBvZiB2YWxpZCwgc28gaWYgY2xlbiB3ZXJlIGV2ZXIgMCB3aXRoIHZhbGlkCnVuYWxpZ25lZCwg
dGhlIGNvbXB1dGVkIHZhbHVlIHdvdWxkIGNvbWUgb3V0IGxlc3MgdGhhbiB2YWxpZCByYXRoZXIK
dGhhbiBlcXVhbCB0byBpdCwgYW5kIGFuIGVxdWFsaXR5IHRlc3Qgd291bGQgbGV0IHRoYXQgb25l
IGl0ZXJhdGlvbgp0aHJvdWdoIGJlZm9yZSBub3RpY2luZy4gSSBsb29rZWQgaW50byB3aGV0aGVy
IHRoYXQgaXMgcmVhY2hhYmxlOiBpbgphdHRyX2RhdGFfZ2V0X2Jsb2NrX2xvY2tlZCgpLCB0aGUg
cGF0aCB0aGF0IGNhbiBsZWF2ZSBjbGVuIGF0IDAgYWxzbwpsZWF2ZXMgbGNuIHVuc2V0LCBzbyBn
ZXR0aW5nIFNQQVJTRV9MQ04gb3V0IG9mIGl0IG5lZWRzIHRoZSBjYWxsZXIncwp1bmluaXRpYWxp
emVkIHN0YWNrIHNsb3QgdG8gYWxyZWFkeSBob2xkIHRoYXQgdmFsdWUgYnkgY2hhbmNlLCBub3QK
YW55dGhpbmcgYSBydW5saXN0IG9yIGFuIG9uLWRpc2sgbGF5b3V0IGNhbiBmb3JjZS4gU28gSSBh
bSBub3QKY2xhaW1pbmcgIjw9IiBjYXRjaGVzIGEgcmVhbCBjYXNlICI9PSIgbWlzc2VzLCBvbmx5
IHRoYXQgaXQgaXMgbm8Kd2Vha2VyIGFuZCBoYXBwZW5zIHRvIHJlYWQgc2xpZ2h0bHkgY2xlYXJl
ciB0byBtZS4gSW4geW91ciB0cmlnZ2VyCnRoZSBuZXcgdmFsdWUgY29tZXMgb3V0IGV4YWN0bHkg
ZXF1YWwgdG8gdGhlIG9sZCBvbmUsIHNvIHRoaXMgcnVuCmRvZXMgbm90IHRlbGwgdGhlIHR3byBm
b3JtcyBhcGFydDsgZWl0aGVyIHN0b3BzIGl0LiBJIGhhdmUgbm8Kb2JqZWN0aW9uIHRvIGNhcnJ5
aW5nIHRoZSBvcmlnaW5hbCAiPT0iIGZvcm0gaW5zdGVhZCBpZiB0aGF0IGlzCnByZWZlcnJlZC4K
ClBhdGNoOgoKRml4ZXM6IDEwZDdjOTVhZjA0MyAoImZzL250ZnMzOiBhZGQgZGVsYXllZC1hbGxv
Y2F0aW9uIChkZWxhbGxvYykgc3VwcG9ydCIpCgotLS0gYS9mcy9udGZzMy9maWxlLmMKKysrIGIv
ZnMvbnRmczMvZmlsZS5jCkBAIC0xMDQ2LDggKzEwNDYsMTYgQEAgc3RhdGljIHNzaXplX3QgbnRm
c19jb21wcmVzc193cml0ZShzdHJ1Y3Qga2lvY2IgKmlvY2IsIHN0cnVjdCBpb3ZfaXRlciAqZnJv
bSkKIAkJCWdvdG8gb3V0OwoKIAkJaWYgKGxjbiA9PSBTUEFSU0VfTENOKSB7Ci0JCQluaS0+aV92
YWxpZCA9IHZhbGlkID0KLQkJCQlmcmFtZV92Ym8gKyAoKHU2NCljbGVuIDw8IHNiaS0+Y2x1c3Rl
cl9iaXRzKTsKKwkJCXU2NCBudiA9IGZyYW1lX3ZibyArICgodTY0KWNsZW4gPDwgc2JpLT5jbHVz
dGVyX2JpdHMpOworCisJCQlpZiAobnYgPD0gdmFsaWQpIHsKKwkJCQllcnIgPSAtRUlOVkFMOwor
CQkJCWdvdG8gb3V0OworCQkJfQorCQkJbmktPmlfdmFsaWQgPSB2YWxpZCA9IG52OwogCQkJY29u
dGludWU7CiAJCX0KCkl0IGJ1aWxkcyB3aXRoIFc9MSBhbmQgbm8gd2FybmluZ3MsIGFuZCBjaGVj
a3BhdGNoLnBsIC0tc3RyaWN0IHJlcG9ydHMKbm8gZXJyb3JzIG9yIHdhcm5pbmdzIChvbmUgQ0hF
Q0sgYWJvdXQgdGhlIGRvdWJsZSBhc3NpZ25tZW50LCB3aGljaAp3YXMgYWxyZWFkeSBpbiB0aGUg
bGluZSBiZWZvcmUgdGhpcyBjaGFuZ2UpLgoKVGhlIGFuYWx5c2lzIGFuZCB0aGUgcGF0Y2ggd2Vy
ZSBwcmVwYXJlZCB3aXRoIHRoZSBoZWxwIG9mIENsYXVkZSwgYW4KQUkgY29kaW5nIGFzc2lzdGFu
dC4gSSByZWFkIHRoZSBjaGFuZ2UsIHlvdXIgc2NyaXB0cyBhbmQgeW91ciByZXBvcnQsCmFuZCBy
YW4gdGhlIHRlc3QgbXlzZWxmLgoKVGVzdGVkLWJ5OiBEYXZpZCBGaXNrIDxsb3JkLnhpZGlvdXNA
Z21haWwuY29tPgotLS0tLS0tLS0tLS0tLS0tLSBCT0RZIEVORCAoY29weSB0byBoZXJlKSAtLS0t
LS0tLS0tLS0tLS0tLQo=
--000000000000cf5ad306630f10fe--
