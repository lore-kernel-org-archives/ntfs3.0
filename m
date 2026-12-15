Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319755;
	b=vZYrA++ovFoLT4WQ+OnDdGHLXskom7+2elesnXIxFsAq+1D+boyGfdLHroZqjh4HvKdN
	 k4rgAPQO2EBhyoQbV2DA82iWIuFuARnAV2o3/WqdZBi/yF6y5xc879Ao0uhQMPfCrNLOb
	 BwfHCo+7oMQIy5ftvobl6DmRvdhUVpcGpPi6PGvfeow685xKHlnAj+9rwUvwhaGnNx38g
	 mXu8DB4eqXsgBirpFk+gpKBh9/NAmfcoNjyjetMs/2rtw33JWaDsFi/QP3uKF4i+k1bX3
	 nmbd52cXcciY4sPXkC3mPU0LBhPE9SBaZ6reAwby8sIK9O9XzD/uUatfLG7ts9EGjsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/lLcbfqxlGLscnrFMdcOfYWbT4123W7lWJ9kMVcZySY=;
	b=xHqMJYLL1+atbTKbVFpyOZ+Qg496SVOrSTDw9+M2QDa8sfwH6wZR5sgbOxtxqwz2y0hN
	 lHeA4VIYXnVOdRN1mgST176yfYAUyUCTLEhXEwZBlijjr7O8i6CXqH1xLn8nwr7Me4wiD
	 5gP7MNhfvUJqpymoDmwLGWZvi3nJjkckumYl72EK57GpybOtVQtYgGY6RhCWjbhq/cBir
	 QYBqkACXG7WnAuuWj6T1DV1GayIIjo0LHCpFkNVXIlJUuhCS0a+S8f6SkV1RNyUAWfasV
	 0RVzywYsvtdZb3WDY+W6ZkZQp03auMQfGepPS4/fVWNJmlTu1FVT9vtPBiik6jM7xTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=S7qLeHgL;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAC3606A31D
	for <ntfs3@lists.linux.dev>; Tue, 15 Dec 2026 07:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCAC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=S7qLeHgL
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so262880f8f.3
        for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 23:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797319753; x=1797924553; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lLcbfqxlGLscnrFMdcOfYWbT4123W7lWJ9kMVcZySY=;
        b=S7qLeHgLrzyB3wNsHkLmY2KnkSjpcplX3krhY+7cmrgs9ten2YpBYA+3Ngch+SsSko
         ogqYFLEyF/F9cJw9HEEoz3aMUsLNAcVo3w3N7/ofTKuNCf3wS6Cdd4T2h9ulkHkR+/LE
         4QtxojrFlyXDOvWE9D2amOi4Hd0arvSv8bADi4UDC+1Tu5SjGdW/iOeSRLV7EdZMQEqj
         5etjXqEPAOMnNFxxjYkJSiYRPfwKWNWDTEEYrqilX53Gyn925pTcgTG06LKxCvsOuMsn
         /zgEn8XIg3uwes2LaEd/vwMpxhj3SjgE72CAXrIbvoKtxBo6pOkaTGxOiukbIQMtEArQ
         eoyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319753; x=1797924553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lLcbfqxlGLscnrFMdcOfYWbT4123W7lWJ9kMVcZySY=;
        b=P8KHqaHMCC1AMppIqiNkMyS2zN5OFF/U5o2XyaLnSObQUoOmYVpHQ0zvlubUEfHw98
         WjRbHGKj2MzbpacJRPKc3qA+MUoTo1Vr1642z0bdCdERngph8797SK1oo60bG996Nd99
         3exLl3911Umk2On46SG+NlWaKptMPUQrULVdDgf5IxoyvfhrSLyVeaN7fXsbJhFjB+La
         WPdTiDsVl+fWpVcm19TfzvrEReZkeBKKmkNnoedi24IAqvqLV1Q1smtUNJ4v033Q8OWm
         PYuhZpKceKY9t1+g6zVsjJkb7WK9k9g8jLW+FP/oSFwKyxDmhoLcp7Yo/O2b7/apJHCQ
         iCWA==
X-Forwarded-Encrypted: i=1; AL+hErG4R62l8yKIdjbHejJAu3x0w+51PfrnNlbBaEIiFxix5khTyA1tXh66GUcMpzsVAh3WyW9Fhg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEakYGgBamg7+7AITCh6Ad41pIxz20CzaX5/6vuisPVmr5LhDie
	/Hjp/bqXZXwMpKrtoi1h0bwZpMf1F6S9VTNXvAC8QPODIz/oAqF9UKP2jM2pWLKEzw==
X-Gm-Gg: AZFdTZfa14D9nAzL8vb6xkTzgpqRVEZKDE3uqh0NNErTKcn8BCJXuozzlZ9CqlS7Cxr
	gLod2hJHHm6Xk/7zkLwVF/V5Xb5BcBPuyPxcTE3V4lcbNFW9s/LkC6WKF1CkGpOETG+/clUOWH7
	gkHKq8zJjR+uIfse1V2RpCEritJHMGF5BQXhk0s6H+lNYzNpahh6Zy3ZYBP3u8l/N7lyfYnB0RG
	MHZuPki8KO+jmrqMmrmnT6qe+FGF/xJIoaJUWV3tSTrWqydcJKwwhrCghlJoFXVJAJJ9L78FKYU
	VlOPKsiYwFM2U1NoNJ4cQdbzQjoxrnL/rjuMgTVZEg03JkUwydytkqtNnx/bxy1i4wq2lX2EnNa
	LHqvcAwgH4IvuZpyeoRzswZocoIePDpNjmmw/7VEwPLRYuC5MYuWY+fditB1Ny6lu2Mx7ObzE5M
	boK4HFI9/jkrPYr4ysSP9PvIWqjDogV+lIvQT1c/f3hFLqm9cHLer2rfqRFhmR6zjGzww6DGSug
	4vE6SqeKzQcrEmqT9mg6DeIhk5Ls661K8F0KuaBGDT8UzAakMOK00H7IID8xuyzwGKaIFyuRYsq
	IjDiDssACg96GQiXQjzOpKC5kmmiWtURV0Qy+KDj4YfIUNDXdPrSml34IBlpXdWQ6C91Dj6MQDb
	dyE3Ae1/t6jqyyuvMWdjKhmyajKhrDcIOiQ==
X-Received: by 2002:a5d:59ca:0:b0:4a6:c3f:9d0e with SMTP id ffacd0b85a97d-4e9257de8c5mr1626197f8f.44.1797319753256;
        Mon, 14 Dec 2026 23:29:13 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e95edc6b55sm1625174f8f.37.2026.12.14.23.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:29:13 -0800 (PST)
From: Wei Gao <wegao@suse.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Wei Gao <wegao@suse.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fs/ntfs3: add swap_activate support
Date: Tue, 15 Dec 2026 07:29:01 +0000
Message-ID: <20261215072904.15855-1-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
converted ntfs3 to iomap, but did not add a .swap_activate handler to the
address_space_operations.

Add ntfs_swap_activate() and hook it into ntfs_aops so ntfs3 uses
iomap_swapfile_activate() for swapfile activation.

This also fixes the LTP swap tests where an ntfs3 swapfile fails with
EINVAL.

Link: https://lore.kernel.org/ltp/awQuj0rKcuvA5ro9@yuki.lan/
Signed-off-by: Wei Gao <wegao@suse.com>
---
 fs/ntfs3/inode.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d182dd..f844a1301f23 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -2318,6 +2318,19 @@ const struct inode_operations ntfs_link_inode_operations = {
 	.fileattr_set	= ntfs_fileattr_set,
 };
 
+static int ntfs_swap_activate(struct swap_info_struct *sis,
+			      struct file *swap_file, sector_t *span)
+{
+	struct inode *inode = file_inode(swap_file);
+	struct ntfs_inode *ni = ntfs_i(inode);
+
+	if (is_resident(ni) || is_compressed(ni) || is_encrypted(ni) ||
+	    is_dedup(ni) || unlikely(is_bad_ni(ni)))
+		return -EINVAL;
+
+	return iomap_swapfile_activate(sis, swap_file, span, ntfs_iomap_next);
+}
+
 const struct address_space_operations ntfs_aops = {
 	.read_folio	= ntfs_read_folio,
 	.readahead	= ntfs_readahead,
@@ -2327,6 +2340,7 @@ const struct address_space_operations ntfs_aops = {
 	.migrate_folio	= filemap_migrate_folio,
 	.release_folio	= iomap_release_folio,
 	.invalidate_folio = iomap_invalidate_folio,
+	.swap_activate	= ntfs_swap_activate,
 };
 
 const struct address_space_operations ntfs_aops_cmpr = {
-- 
2.55.0

