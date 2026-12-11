Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972684;
	b=cTv5ZCZ16OBpPcjc4gBoHoEx47LocIX21jX3wwZ+zrBR6uWZGDG6Wo+il8ojaYVsUJzD
	 ZmQLOIYllM54/O7F4p8CCCyZnA5Diin+co8fOHgf5vogKFd6XnfUN9OhJt1yo6+zkgFML
	 G1/TEGXJFi8xr5QDX8gyGFTsrbNF872YFtvIy9LznW246/kYmMh1enFiicYCEP/U1zSBt
	 wJrJWx/e115Ro4KsYW5t45PIF/Nk9/IH6DF2JVZdp2n3Sa/a57gG0+JcNngQlC0IK1Bx6
	 KWTOfA4ZTdwPaI2k1WR1BrECEBPSKZFoX41Dsa763zUA6vMOAtBHFnVy6k0KNk9JC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972684;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=0iON1EX8LXDTu+dg87JkateyDMWmGghp6QsysNOWwAM=;
	b=aLCnhG8lBwUwXAart0Ht87l10zihdmF6A2WzMbgchjc5NryiW4u8McD2XWbp/ZNApxiL
	 vUVkkPFp27UuYJKlgEgKXhAjfjpW+bbE2ZKEhk7ZtReCuqVfS8NgnOTmHT5BRj9ckNgWE
	 Jz/P3v1fKXVML1juXCnZ7FId3mcDbUDgQ8gxsi2j6TT56UW2kF75TqI9irMaFEUakIZ/x
	 YDXZEOSFyKpWt5wJIsSpxe4ZtpZ0zjMv5yqFKQhqpY8+wOdFx1CD9drzhq83biKzvQiUK
	 ZaGBFh+tnbOOp6WxdLQlh3Y+Z/odBZLoayPjtvjR5d9iDEYSOYQaF3WFgctd27UOogA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X6Tq0AZz;
	arc=none smtp.remote-ip=203.205.221.205
Received: from out203-205-221-205.mail.qq.com (out203-205-221-205.mail.qq.com [203.205.221.205])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7339606A31D
	for <ntfs3@lists.linux.dev>; Fri, 11 Dec 2026 07:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7339606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X6Tq0AZz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796972679; bh=0iON1EX8LXDTu+dg87JkateyDMWmGghp6QsysNOWwAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X6Tq0AZzKKsN4ru8Viu4uxvvVtlvFdnLAwYWYUzGQ3RcwpnajwwRut6Fh8/UoMfMt
	 v8h8Xq6Cuq+21MwEGtmh73Ij81gHI7HgtUM+2h15Hzb7QNIEbya0vPabK9WuDPuOER
	 EgnXrTxpx0VOzgNzSEfjON0YA6k7Xx5gJdfTOScQ=
Received: from [127.0.0.1] ([14.103.216.145])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 125982AE; Fri, 11 Dec 2026 15:04:37 +0800
X-QQ-mid: xmsmtpt1796972677ts17jj6mn
Message-ID: <tencent_6852A2A61E0840C5171B8F679712B6AED805@qq.com>
X-QQ-XMAILINFO: NTROUgtLnrF72eN0hf+kqrSBPWmcmDZ2l+vcmMyu7C03Yce/FJElcQ/WTnuOUi
	 XdPXZCMO6pj/UFNGYyCTz9rFPGjY/Y/+2ktLu7+mBTe931T7WUT+urk7xZL66cKYtZ0yrCNaBL1k
	 A12EcZBBRxmT/iwgT2UjM8wMHG5gwrJuq8D4pO8HOEi2QQgjCgr9Yo/hr9Xfk4HkVZntcy/XSJ3I
	 /pFD3UUIaBW4SH//XuVY3ss1PbaZoUEwlmnvG0YtVqXRs1DFJQGwWrcZw2Fimvsu89mO4gSs4MLO
	 rLu9hqP5OINyUiIK3uEW3fIDj5VyxyUsO7XCjr/BNCk6kHcwmj/Vyv4NR8nSIF8mmecdZxJ8PzZu
	 bQVTZ2yhRWydglHPp+/x9hTaU/GcG3SihAy7p2IcC7wswlTrS9M42RB2DD/P1uVXSM8ej4F4AwiP
	 eCMAeR6OQOu9Vo4v+pCEE9+Es+7CyBqOF1y9Nuod5Ni1jkv9JhM7Wj0iVGDKW3jNEWQhxwISkw8E
	 U3VVBx5oJcRXEOMPylNpCuWP/RtLT9hV7Ht8QaG5v29KrjVZpxDZ4kNqARCuqj8e+1iNFZundSp7
	 bJc1R58vM/L8nS/z1sxpSUX3sUcaPeoFPqmf8Rn6jgKIrLvFmlDWm/WpcThPUnbMoGBaOIkNZ8Rf
	 AczwKuEAMwvFuCBn/ZhySU7BQ5SWlNGEj0v4KkPCSPxglcULNS+FCXLIQPCkyS7fYrRPLKbKe9wb
	 i5+PG6mzjsKXcsqMxmt/EmMjfc2hIwwNoHqn2O1M/aie7msDvYA5CbmsQiv8xEWlnrQArVDxhU4T
	 rSI5L5LkGu43Aya4pRvPj5Ri2Gk3AHDe11c1UjE768RYp4VtWEIwPOf9Fv0/BdzH+XQKGOPD/7/V
	 gpPGiTcUPk833hsrsvid/6HCaB0A5DIpGr18u+hufZuNctM9YB3QG4LNwOegLF6MAKLLkccGacbW
	 8QssiijmNGVLzmSRbZCN9ir+l/izNPKP+rOy+dFbYsiR9jxDtJoDbwLIr464OqKJN1Ya+eQkFaz2
	 nkSQyADQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: kkU1444 <1691565877@qq.com>
To: Willy Tarreau <w@1wt.eu>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: ntfs3: SetIndexEntryVcnAllocation OOB write -- new issue or
 CVE-2026-64532 follow-up?
Date: Fri, 11 Dec 2026 15:04:37 +0800
X-OQ-MSGID: <1796972677.4976.0x12@qq.com>
In-Reply-To: <axuCZ6w03QVddtH4@1wt.eu>
References: <tencent_20F04476A561298B6D2460EA01009A7C1109@qq.com>
 <axuCZ6w03QVddtH4@1wt.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Konstantin, all,

You are right on every point. I have now read Documentation/process/security-bugs.rst
and Documentation/process/cve.rst. The report should have gone to the security team
first, as plain text, without a binary image and with a patch that actually applies.
Requesting a CVE myself was wrong as well; that is the kernel CNA's call. The public
posting was my mistake and I will not repeat it.

Below is a proper patch against current mainline. It also applies to the 7.3.7
snapshot I used (offset +2), and it compiles cleanly against a 6.12.120 tree
(fs/ntfs3/fslog.o, no new warnings).

What it does: check_if_alloc_index() accepts attr_off == end of the used region,
because AddIndexEntryAllocation() needs that offset for an insert. The two update
actions then dereference an entry that does not exist. The new helper requires a
complete NTFS_DE that fits inside used, so the record goes to dirty_vol instead of
de_set_vbn_le() storing to e + e->size - 8.

The same predicate was already run against the reproducer image in a 7.3.7 guest:
the cross-object run went from SKB_HITS=1 with the 8-byte store at victim+8 to
SKB_HITS=0 with mount rc 0. This submission only factors that predicate into a
helper and applies it to UpdateFileNameAllocation as well, which has the same
pattern (e + 1).

I am not asking for a CVE here. If this should be tracked separately from
CVE-2026-64532, that is your and the CNA's decision and I will follow it. If you
want it as a formal [PATCH] to ntfs3/linux-fsdevel rather than inside this thread,
say so and I will send it that way.

Patch follows.

From: kkU1444 <1691565877@qq.com>
Date: Fri, 11 Dec 2026 15:03:40 +0800
Subject: [PATCH] ntfs3: validate index entry bounds before updating VCN

When a log record replays SetIndexEntryVcnAllocation or
UpdateFileNameAllocation, do_action() takes attr_off from the record,
checks with check_if_alloc_index() that it is a boundary of the entry
chain, and dereferences the entry at that offset.

check_if_alloc_index() walks the entries and returns true when the walk
ends exactly on attr_off.  That includes the end of the used region,
which is the offset AddIndexEntryAllocation() uses to insert a new
entry.  For the two update actions there is no entry at that offset:
de_set_vbn_le() reads e->size from outside the used region and stores to
e + e->size - 8, and UpdateFileNameAllocation() writes the duplicated
information at e + 1.

With attr_off at the end of a 4096-byte index buffer and e->size left at
0x20, the store in de_set_vbn_le() lands 8 bytes past the allocation:

  BUG: KASAN: slab-out-of-bounds in do_action.isra.0
  Write of size 8 at addr ffff88800b2e3008 by task mount/758
  The buggy address is located 8 bytes to the right of
    allocated 4096-byte region

Reject attr_off unless it addresses a complete NTFS_DE that fits in the
used region, and route such a record to dirty_vol.

Link: https://lore.kernel.org/lkml/tencent_20F04476A561298B6D2460EA01009A7C1109@qq.com/
Signed-off-by: kkU1444 <1691565877@qq.com>
---
 fs/ntfs3/fslog.c | 36 ++++++++++++++++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40b..0657399 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -2997,6 +2997,36 @@ static inline bool check_if_alloc_index(const struct INDEX_HDR *hdr,
 	return o == attr_off;
 }
 
+/*
+ * check_existing_alloc_index - Check that attr_off addresses a complete
+ * NTFS_DE inside the used region of an allocation index buffer.
+ *
+ * check_if_alloc_index() accepts the offset of the end of the entry chain
+ * as well, which is what AddIndexEntryAllocation() needs for an insert.
+ * The actions that update an existing entry must not accept it: there is
+ * no NTFS_DE at that offset, so e->size and the destination computed from
+ * it point past the used region.
+ */
+static inline bool check_existing_alloc_index(const struct INDEX_BUFFER *ib,
+					      const struct INDEX_HDR *hdr,
+					      u32 attr_off)
+{
+	u32 off = offsetof(struct INDEX_BUFFER, ihdr);
+	u32 used = le32_to_cpu(hdr->used);
+	const struct NTFS_DE *e;
+	u32 esize;
+
+	if (attr_off < off || attr_off - off > used ||
+	    used - (attr_off - off) < sizeof(struct NTFS_DE))
+		return false;
+
+	e = Add2Ptr(ib, attr_off);
+	esize = le16_to_cpu(e->size);
+
+	return esize >= sizeof(struct NTFS_DE) &&
+	       esize <= used - (attr_off - off);
+}
+
 static inline void change_attr_size(struct MFT_REC *rec, struct ATTRIB *attr,
 				    u32 nsize)
 {
@@ -3727,7 +3757,8 @@ move_data:
 		if (!check_lsn(&ib->rhdr, rlsn))
 			goto out;
 		if (!check_index_buffer(ib, bytes) ||
-		    !check_if_alloc_index(hdr, aoff)) {
+		    !check_if_alloc_index(hdr, aoff) ||
+		    !check_existing_alloc_index(ib, hdr, aoff)) {
 			goto dirty_vol;
 		}
 
@@ -3748,7 +3779,8 @@ move_data:
 		if (!check_lsn(&ib->rhdr, rlsn))
 			goto out;
 		if (!check_index_buffer(ib, bytes) ||
-		    !check_if_alloc_index(hdr, aoff)) {
+		    !check_if_alloc_index(hdr, aoff) ||
+		    !check_existing_alloc_index(ib, hdr, aoff)) {
 			goto dirty_vol;
 		}
 

