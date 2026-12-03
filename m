Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312714;
	b=Joft1g9GOcFX2nZ+hEjDLUsrFN9Ys/KZWKaSgvzTY+E/Wh4CrZPNc+tkZWNKGdO7Waoa
	 Fh24HmTc32Ux84o3b4mGZCdJP46Gap2IcGAGfXYCYWVI5iWpWYrpyg7iN64XxhGg9Xxmg
	 Fuah8gkfvVS3RJPVCWWtGpQYgs4wsJR4gbWzASU/jE14HzGFnVcYOtK6Zprto4x4TlEaL
	 NsZDJqlcgBW2anwo2F3np8PhTXkOQcm0LcEKiJD2siqLw4id6BFek54eX/vXkzBAPW+0A
	 LY5dJBWfGTLMgIqwvUMrC53I2myGOwOvwt224T+cF9th42z/L5/777Y8SZMzovoZ9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312714;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jxxBUrUn68gmYCpr5+JLwjkMcoAJrUfJ6jaDL++g+vw=;
	b=kv+k1a/uWRuKMOOeKFY5knwhKoCojlcJPChm4MWDLegmpXJ2lTPqSy3kmvQwHaMcs/Ky
	 buj49bw8cNtGmgexXvfpXI5IEgv/qKFX4vobLyeyrE84/bAgSdwpO10FOCIUc+zYsVxix
	 u6kywmip6dnV3oBVNHJhdVvZSXYYX7kCGi0S1Ss/RxdrlVnDtKcZNrMV8+EI+p9tHmEAO
	 lSIx9IJ8GnI85l6twT78bEfo2e47/FuZu4ORKo8CNJHrx7lj3fajOc1e6pC+Wm3B5ztKk
	 g9gdtQb56n9pxxWq/mUgGyxMDV/hjxRrytAzWcjK1PiL1O+baCVuF0vG2Ee8pZm+uQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BJmlZCYR;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B0E606A322
	for <ntfs3@lists.linux.dev>; Thu,  3 Dec 2026 15:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B0E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BJmlZCYR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796312704; bh=jxxBUrUn68gmYCpr5+JLwjkMcoAJrUfJ6jaDL++g+vw=;
	h=From:To:Cc:Subject:Date;
	b=BJmlZCYRDlp3CSwptGvWooYdPsMBCVk1TGZQ3nOSqgU++GXdoc+iGeffsUUJ4LJME
	 kmY6Zjj4jKp8IY1ZxoUhQgUg2gQezdyl2nBisD66dXNF9qQuRBFePPiwX+S9C4D3y/
	 xRsPr3TGO+dIuKRDUwRPhT51LubhPkndesQ4j07Q=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id B41BDAAE; Thu, 03 Dec 2026 23:45:01 +0800
X-QQ-mid: xmsmtpt1796312701t2osgyg1u
Message-ID: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3Ju/FiUAnvKaLgNdc7T0QoCNqVFwmgnpaTTLDUUhpZ0qGpMfVXHrV
	 zZF5d9Zy05a4B7NB6JMbSk1wRMgFRXx2W0zY0LK1teTpYOrlrWLVfl+QDFOat6swTRU1uAh7EBF6
	 MiiYuYjGGRpuFyQCuiWLVaqDEp9VBJALhIkNvpHD2QjiljRDZJz5CMpITqWNT8BO3cXonjcNfvdc
	 4G++PfjsFCPzpn/UKyymh+BmnTi1ttduQQ0c8hUueDNUitO3RL/bWj2+GIlZ1bdiNwIS8Ax2vDD+
	 puCgDuAJCqXkX8bycZTo8xxLuGTm0yiH8SWqDQiHPSSjKQHVaaZN6S1A5mi9ue/28GwGqYA5TQu7
	 xDvTacYRlTYLN5kTUIAzpTFnAq5dp2YWPC+xMtcZaOCy/lAB78qVnfJjaGMFt4yMlrYQx8Sk/Zdv
	 RoE4IdcFLFQWLPjOBuVIWiSGUIk7FIwa55re4AXxP5qV48bZScGQjMgc+kaYDxnQQtJp+mgmTrxi
	 b3nq6AUumCs6SxzkIBa57N+4YGZma742e5yUuyy+gVHL9aybWFi9dNuL7QsmU/w9eq70GHw+T0jC
	 er7MXXLJ2uV1vT9d/DHsTrkZPictXEjyxxDpattdd6w8KJJoo1Jo+PlY6mBhfLzogHSfWgeRXGcE
	 FA8QByhCBsvFY2qBA9LZ+CJo7NlBpEHzICPQx+Soy1RMyyX6G5Utr0OGoCyGxrQC2MUUwHEFyJ1z
	 7Bi6JQbEzGwEH++0WoRrf7b9pTMv8UR2k08teBPtQpzRr7HlTchJ7K4YeRnWsrYYoEZmfPKNwfK4
	 /rBdtgRU2eFiZQHdKi+GKv/ZIcoaXE8PfegWrhXpPSesZeidyFKSW904xxsP83BnVcGqHaX5qkc2
	 smVDacAyk4V9CKfDj0/i6sjFD9fn+1RKV9m7LMRGY0jae5CsO+qE4US27EiVOeHl9tBu274XY0qz
	 D1TDWtsvTD0dbxcfqFkNuIKOIRtNwpAXUTaEu8RgCzg6H8uetvGa9gdy43nMCdk/DxMpIJdWsYf2
	 lMv4r613sj6rLGi+U77Fl6ztL4aKRwfyqejHxu24EFGdQZyn7+YUfKEA3igU5uY4dO1lnSAA==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Shuai Liu <847807867@qq.com>
To: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev
Cc: christian.aurichzm@gmail.com,
	yun.zhou@windriver.com,
	syzbot+5c0ed4f2974a8b100ed4@syzkaller.appspotmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] fs/ntfs3: fix double ni_unlock() in ntfs_readdir()
Date: Thu,  3 Dec 2026 23:45:01 +0800
X-OQ-MSGID: <20261203154501.620171-1-847807867@qq.com>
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

From: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>

ntfs_readdir() drops ni_lock before each ntfs_read_hdr() call and jumps
to out if the call returns non-zero. As posted, the patch that became
commit 7a5aa6c45072 ("ntfs3: release ni_lock before dir_emit in
ntfs_readdir to fix deadlocks") used out as the label after ni_unlock().
It was applied on top of commit fb058ccff579 ("fs/ntfs3: take ni_lock()
once in ntfs_readdir()"), which renamed out_unlock to out, so these
jumps now unlock a lock that is no longer held.

This also happens when getdents64() fills the supplied buffer,
triggering a lockdep "bad unlock balance" warning.

Jump to out_free instead to avoid unlocking an already released lock.

v1 [1] and v2 [2] of this patch received no maintainer response while
the bug kept crashing; re-sending unchanged as v3 on behalf of the
original author, with the syzbot report tags added.

From: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
Fixes: 7a5aa6c45072 ("ntfs3: release ni_lock before dir_emit in ntfs_readdir to fix deadlocks")
Reported-by: syzbot+5c0ed4f2974a8b100ed4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5c0ed4f2974a8b100ed4
Link: https://lore.kernel.org/all/20261023223533.686085-1-christian.aurichzm@gmail.com/ # v1
Link: https://lore.kernel.org/all/20261029052102.1585462-1-christian.aurichzm@gmail.com/ # v2
Signed-off-by: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 fs/ntfs3/dir.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/dir.c b/fs/ntfs3/dir.c
index 7ee1a5d4189e4..a7f910a0923b4 100644
--- a/fs/ntfs3/dir.c
+++ b/fs/ntfs3/dir.c
@@ -572,7 +572,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *ctx)
 		 */
 		err = ntfs_read_hdr(sbi, ni, &root->ihdr, 0, pos, name, ctx);
 		if (err)
-			goto out;
+			goto out_free;
 
 		ni_lock(ni);
 		bit = 0;
@@ -616,7 +616,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *ctx)
 				    ((u64)bit << index_bits) + sbi->record_size,
 				    pos, name, ctx);
 		if (err)
-			goto out;
+			goto out_free;
 
 		ni_lock(ni);
 	}
@@ -624,6 +624,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *ctx)
 out:
 	ni_unlock(ni);
 
+out_free:
 	kfree(name);
 	put_indx_node(node);
 
-- 
2.43.0

