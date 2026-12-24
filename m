Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113844;
	b=DsNAVOqnhtrnCw346fPE3D12pRdztJiiFM4OoA5hWpe+Lh55eW7i0bjKlcq+XZA7ei7s
	 IDswnIcXpzaxrCXk3j0LCp5daG0p33Oe3+gRz1R/jRc/aMBPp8hbuvn4S6hsRHqMcKT9Y
	 B/fysjUhzEFKy8kt4tnsnXWhXKS8s9fjVpB4nDYwgq7mB6JlxytxVvqX34jpmXQfDD1ub
	 jgJab5QNb5eAGY4UVpNeJacVL11fEKCpGeh/87cnqaa2I5/tPB/6xAPA5TcDw04TUU/g5
	 YVQlQv/G2RdEMWM1kQezRHvj1EN3xCj2sHPxH+RKHUS3L2Z8SMeRVYNfsXHYSc1Q/6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113844;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xXJgmvUajJbzMwzfOwB2ATfU6X/KX0AkzNHPbkMFIFY=;
	b=Pu71VHyMc0UbqB1ho5NJC/wUWRqsUyzanxyU/EfgH4N78yh6WxS9e2WMK5cc4/qUeASv
	 75sqyVB7n5SMIRG/+/xsq6fKbIScAaYFOS5jlLjAr9HYiiwDtMJrcQZGlA9GbmaxDGgse
	 Yg/DB+Yz3RWUKUaxI16n9EgbkXuhMpQdPwf5fO273DcsVlDmL7GCbXJqABjpSSPP4WJpc
	 8ga8fYTFRPv8hYIVUXZdhqmGpOZQAcijvvCe6ATuVVwcF+VyMMvRiyOLsjk/RVsJF+3R8
	 qt/oKt4GcAnuN7y6N8UnL8FbjeAYxSlNsAh29KqBvASoz47ukzgOEqG22gYggSREWGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=MaJg7nJl;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80D9A606A321
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 12:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D9A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=MaJg7nJl
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A85ACC935A; Thu, 24 Dec 2026 21:04:02 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798113842;
	bh=T5PMOwLFeoiG/eoDh4E+GT3jR5KLM8N1Q+0o/KApOeo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=MaJg7nJlLSN6SrE32Ebib+GVA+40h2/nCHskXEUQsUw0FUEX32eRuHJUi3UxYLpGt
	 dqjF80COMWuxNiZAIukelg+qy7mRCRIaVadrD7R+V8xAdwsVScgVQ98SI28Hj2aoyB
	 ZX1DOm1BTg/NSs4CRww6IGg8b3LvTALu8zgfNd+2Et/JG/w/341sHP0MmFS32Z5Wk2
	 8fTjtFqFHCcIE+Gk3hPMdrBzK98vLNTF6HyH6MHWnGeSwaleYSJvCaiYLzeBStL3/n
	 WL5Mu2eQg2kyV875LMxmdYLTr7nvkFFgPNuXxHIU8pyGsEdwRPSBephxBNPQmLYpUh
	 jYpteS9tV1UjA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Richard Varone <rich.varone271@gmail.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kamil Chojnowski <contact@diath.net>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH 5/5] fs/ntfs3: write the MFT record when a named stream changes
Message-ID: <20261224-ntfs3-ads-re-varone@snowrabbit.org>
In-Reply-To: <20261223111144.998658-6-rich.varone271@gmail.com>
References: <20261223111144.998658-1-rich.varone271@gmail.com> <20261223111144.998658-6-rich.varone271@gmail.com>
Date: Thu, 24 Dec 2026 21:00:15 +0900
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
Content-Transfer-Encoding: 7bit

Hi Richard,

Thank you for this series, and for the detailed notes in the cover
letter. I ran it on the ntfs3 master branch (6ad211033e3e), together
with the two patches you list as needed.

I made 19 kinds of change to a stream and looked for them on the volume
after fsync(), sync, drop_caches and umount, with and without an
attribute list and -o delalloc, 22 combinations in all. Plain ntfs3
master lost 16 or 17 of the 19 each time, and 13 or 14 with the two
patches alone. With your series none were lost, except one: with
-o delalloc, a size extended by ftruncate() is still missing after
fsync(). That happens to ordinary files too, so it is not from this
series.

While another thread changed an xattr of the same file, fsync() of an
ordinary file returned 0 without writing in 794 of 3000 calls before the
series, and fsync() of a stream in all 3000. With the series both are 0.

My two "drop the mapping pairs" patches and your series apply in either
order and give the same tree.

I found one case in this patch that may need a small change. When a
stream is written back, ni_write_inode() also goes through
ni_update_parent(), and that puts the valid size of the unnamed data in
the record. If the file itself has new data that is not written yet, the
valid size reaches the disk before the data. After a crash the file then
shows what its new clusters held before.

I saw this by writing 1 MiB to a file, calling fsync() only on its
stream, and copying the disk image right after that. In the copy, all
1048576 bytes of the file came from a file deleted earlier. It does not
happen without the series. I have not tried a real power cut.

The diff below, on top of this patch, updates only the valid size of the
stream in that case. The base inode is still dirty, so its times, parent
entries and valid size go out with its own writeback. With it the copy
showed no old data, and the 22 combinations gave the same result as
before. Please use it in whatever form you like, or fix it another way
if you prefer.

I am also working on the clusters of a deleted stream that are not
freed, on top of your series.

Thanks,
Showta

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 96ec602..7123082 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -3278,6 +3278,15 @@ int ni_write_inode(struct inode *inode, int sync, bool wait, const char *hint)
 		bool modified = false;
 		struct timespec64 ts;
 
+		if (stream != ni) {
+			/*
+			 * The data of the base inode may not be written yet,
+			 * so leave its valid size to its own writeback.
+			 */
+			ni_update_stream_valid(stream);
+			goto update_list;
+		}
+
 		/* Update times in standard attribute. */
 		std = ni_std(ni);
 		if (!std) {
@@ -3331,9 +3340,7 @@ int ni_write_inode(struct inode *inode, int sync, bool wait, const char *hint)
 				ni->ni_flags &= ~NI_FLAG_UPDATE_PARENT;
 		}
 
-		if (stream != ni)
-			ni_update_stream_valid(stream);
-
+update_list:
 		/* Update attribute list. */
 		if (ni->attr_list.size && ni->attr_list.dirty) {
 			if (inode->i_ino != MFT_REC_MFT || sync) {
