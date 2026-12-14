Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797252813;
	b=yeh5JT1FJ88IJ0OZr549mOsksp+vQS2aEEFt+5yt1mVD5c/+bh2+BnR1J/lzGieQ8qC3
	 VeqfnLuhmjxIyMn+RSjmHia8L3H/wbXsfroHMyrA5u2SEM2mRpYHmO6EZlMUDPMA4oZGD
	 wdawR111jOpqBg/RKio3bUEKNMGZ6su2xsR/fXhnBCsQWgYAyrnV44UArAwBoILjZShqm
	 4oXiZkLMJWoJyngTNYb1zf/Qym70JBXtiW5veHF67egbntZSvsjzguSgckYP4P8cHCm+G
	 6szIV9P9Ro1BSvYrOlr9fw/HkjyfVpQlozsdLc7S+/0Dn1QM/wKFtpHV0mPO6kmxiEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
	b=cbn0V6DD0CUp30d9SpnAoVKajw+4iRlFxIsPDBgMRKJCWH6EQtLCR/lRvSB5CDRJJ5uH
	 aaeO3mriwitVgxFMwkvVXa6JwAqyfJ9RwY+ziiBMxZ29Hlj8nZ2tgmWRVw+3SetWGSJJk
	 0DqgLdP6QppDML9MIMISpdZLXPHAO2W7UdIVg5pu+/tXb2b5T288anwcTc7A50KsprceL
	 eoA4zykMNm5PwHof76Smhwer9lRw4j1T2hFi6Icgf/cglTszCOFeIhateI0nfhsNt1RwR
	 UjdtVjA1cL67Az8iqAskqvuP3deH163PxQfc9jcJnU/Opwjls5UQwRdRzyXstTcjM3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=c51AiePA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFF1606A327
	for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 12:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFF1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=c51AiePA
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8629ef48703so1731431a34.3
        for <ntfs3@lists.linux.dev>; Mon, 14 Dec 2026 04:53:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797252811; cv=none;
        d=google.com; s=arc-20260327;
        b=cZxos+H+k2RvUusKWuD1pV5oWlZgFiPEILyWypp0WyB1/CXGjoES5VCpY8kI4XAluG
         +Xft1h0aFu2Bes0AEBKIGqz1YEEiYmhmfWqFKm9+aBOtYTp4Z1YZ+fXCP5uvkqZ+pDWs
         GNllX6Mzvkdo5E2m6oMV9UDyd8k11yD36s9U9MEu9UUoNCwFrxqJzHfdZyX5gB0oqkA0
         up+9uzQZnCLYy/sZ/aV/ZqcZh/Ug//hVeQxARzTWu59GL7p/T4lO52JtJfwlsL4kFlnM
         KoEikXws5uz1566wJx86TqWLoMvu8GaMK7OlEoEr46MZCj7Eh0dzf+/eCK6zhSBqaftS
         VU/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
        fh=lKVvqzy2Id1I+aztUd6OH7rJ1c/4fZHiSnvY1deTi20=;
        b=nDp5B89XgLIod2C62ItV7XI4rwn18a9Cs1RG34Kh/OZel9g/71pqeU4Hr7tg9YG3Qz
         13gwnHOpc+hnsHyEWYb0F8j72zwGTJBNoMHJhel/TDoh4bSHEsHQkte3KRPX4AbeDz18
         P1CUrRAFFuMjjrOLe1xkJtMUM2oYLGVcUc1EQWjvE0b5mZ0dYLJXyL0jSYCV4n0F/JQ+
         dP0lQZ5dQKGoiE4eKI1lYwdgpDhGL/HGZgGTQNxup7nsPrBuQSwLEjz5UJwvD2nWBwp9
         impoi/77HkVgMeDZOespJCYP1ecBaCxwxyOsKXhTdPdXs5I37WJeIKzMrcE85E+nkLkr
         7DjA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1797252811; x=1797857611; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
        b=c51AiePA0wCmfbOWc7MNAGm9uk00Qih+c5/GfnWt7HbI6eOLu0K0gv9t2ieBVCSMA0
         PoYBqH7JluZADohXE8ja8/F91WR61VydsiIS3/lxoshz6vl4qnmD8pMk7TCp1njnI5cg
         1F3mUoPOp2Yz8mu5Oq9Gbis5DkLbuXY4gY8lHBiPcvjkKjtpYAfpeNni4ghPZ84QtVqe
         AeQMvCMHscWw/0cmZVn/MjwGKmlPk1FHu6XCBLrsO3RSbeMSGLgtq197NbmYYwN6299f
         Pq/QVeMWsR9+nVNgUvnBsi1nohJrutIe/ye2tCN50+z8wmynWjdiL4DXJoY1HXAT9lh+
         83MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252811; x=1797857611;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
        b=lLooe01tgIn+XR2DYOrl7mWkn20x72EdgaObiDWUG4pmLL9jNYo+GH8Zq1zPMPZI1j
         YpCtCNiUtLhA5tfYSdbx8dbvIhbUogkCbc8kiT9BVEgAI23m97C3fLhHhoPmuu85bjyU
         0K6j7WgG2sPpag/BQuncAmZOzYJE+xiModrg+8m+EL+qrFNyurrMc+q1P+3bLAuuRueO
         Y0ucs49iK3VPnn6YsxS3w/dChI+jX1stMNEVfcNFKOMw1u0Z0Iq8MlNFrDb4maDXISV3
         vRU31KLOR9Cnt3f3F+i0vpze93SOQXnLGjAgd9RgtVVtrot9tHjS0rS1qEXif3xg97hj
         cjhQ==
X-Forwarded-Encrypted: i=1; AL+hErHfglj2Q4Oi4HoKVwKhgRDmtUCtVQmYCmusk0cMQYnnlHtTw70RiqonTIirZJsqdnU50ayyPQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z86zTqfT5+P3pzqbOQwsMSjwtrelb7YvYOzBYKqwzKnEnkK9tLA
	X0a8cG0IgWMTP/V5ZL9wue19BUdyjIuzztDpwiRXkU/uaIy38dSDHTflXuLBb0MxS50zRXbOCsg
	YcWVo2t7wE8Z+bWLPefkhqEt3lWSfVqYmk0Qmigf+wA==
X-Gm-Gg: AZFdTZfU52N3Gj3RxX4/RLskzyTvQhv6kJfrxGGNvlGxxo5urzVCmBy8VilWtjKrR/p
	9BY5KFyn1YZE5Dp1jdjG4dMclaU80NeSYxu79o6FKGfNp5rqdVSqlQUI5tpOngBd+BSSppqkvcc
	suWN4/X/+7uI2vFzj8xU0wBGTLf0NVG2XHAUD5ksbA+27UO+vwKshl6qWoqkUYGq4Lpbb4DcD/+
	j2a84bRoWf1ywNFHnx4WDRrukQyV2Ro3+XpYvhP2cUyo77JDRG6d+QNPJC6Lu1ZeGjWbzzLFRgK
	w3BH8RMrU0cbU0Siv/P4IebxVYI6IRWjksupI3miP44RFRYhYqr/WUNN32jrSGikv350stryRWi
	T0ICutJnbEA+SngYWIhL3yE8lSrriJE4JYrqT6z4kHvoTFB9VMuVQiOxuWWgq7Fq+ah3dPAr1kx
	FdiF3eGKVcx2y7tvA=
X-Received: by 2002:a05:6830:4422:b0:862:cae6:db61 with SMTP id
 46e09a7af769-86474fd0ba4mr7139891a34.20.1797252811086; Mon, 14 Dec 2026
 04:53:31 -0800 (PST)
Received: from 28045428014 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 06:53:29 -0600
From: Daniel Norberg <dano@modal.com>
X-Mailer: git-send-email 2.52.0
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 06:53:29 -0600
X-Gm-Features: Aa3M54oNTvSn79MQs9oT-SV5jqt9WqJYHkYZelWOPcvw1gmMplNNbuYrF_4SHGU
Message-ID: <CAEh-714PKm5K4SRxn2eV=bNY2++-8-A4kTrKMz2+AHefDHadiA@mail.gmail.com>
Subject: [RFC PATCH] splice: avoid blocking filesystem freeze on an empty pipe
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev, 
	linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A pipe-to-file splice can sleep in pipe_wait_readable() with a
superblock write reference. FIFREEZE waits for that reference. If
the pipe producer needs to write to the same filesystem, neither
can make progress.

For regular files using iter_file_splice_write() directly, let the
iterator drop the reference before waiting for input. Do this for
both do_splice() and backing_file_splice_write() since OverlayFS and
FUSE passthrough take a separate reference on the backing file.

Probe the pipe with SPLICE_F_NONBLOCK. Only retry an empty-pipe
-EAGAIN on a blocking splice. Return EOF or an error without waiting
for thaw. If data arrives, release the pipe mutex before reacquiring
write access and recheck the pipe in case another reader drained it.

Keep the locking contract of the exported iterator unchanged.

OpenAI Codex analyzed the hang, wrote the patch and changelog, and
wrote and ran the tests.

Fixes: 14da9200140f ("fs: Protect write paths by sb_start_write - sb_end_write")
Signed-off-by: Daniel Norberg <dano@modal.com>
---
Could GFS2 and NTFS3 use iter_file_splice_write() directly? GFS2
would keep only the per-write allocation hint. NTFS3 would defer
its restriction check until ->write_iter(). How should remaining
wrappers recognize callers such as copy_file_range() that already
hold freeze protection?

Checking the pipe in do_splice() races with other readers. Retrying
every -EAGAIN could spin. FUSE returned -EAGAIN from a write with
data still in the pipe.

On v7.4-rc6 with CONFIG_PROVE_LOCKING, FIFREEZE ran while splice
waited on an empty pipe. Stalls fell from 10/10 to 0/10 per path on
ext2, ext4, XFS, Btrfs, F2FS, OverlayFS over ext4/XFS/Btrfs and FUSE
passthrough to ext4. Closing the last writer let the pending splice
return EOF before thaw. New calls on frozen ext4 still waited.

On both kernels, GFS2 (lock_nolock) stalled FIFREEZE 10/10 times.
NTFS3 and fuseblk reject FIFREEZE but stalled device-mapper suspend
10/10 times each, including fuseblk with passthrough enabled.
No lockdep warnings. A reproducer is available privately.

 fs/backing-file.c |  7 ++--
 fs/internal.h     |  2 ++
 fs/splice.c       | 86 ++++++++++++++++++++++++++++++++++++-----------
 3 files changed, 70 insertions(+), 25 deletions(-)

diff --git a/fs/backing-file.c b/fs/backing-file.c
index c601b27f0..3a720408b 100644
--- a/fs/backing-file.c
+++ b/fs/backing-file.c
@@ -356,11 +356,8 @@ ssize_t backing_file_splice_write(struct
pipe_inode_info *pipe,
 	if (ret)
 		return ret;

-	scoped_with_creds(ctx->cred) {
-		file_start_write(out);
-		ret = out->f_op->splice_write(pipe, out, &iocb->ki_pos, len, flags);
-		file_end_write(out);
-	}
+	scoped_with_creds(ctx->cred)
+		ret = splice_pipe_to_file(pipe, out, &iocb->ki_pos, len, flags);

 	if (ctx->end_write)
 		ctx->end_write(iocb, ret);
diff --git a/fs/internal.h b/fs/internal.h
index 3f2fbac40..f58b6c191 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -269,6 +269,8 @@ ssize_t splice_file_to_pipe(struct file *in,
 			    struct pipe_inode_info *opipe,
 			    loff_t *offset,
 			    size_t len, unsigned int flags);
+ssize_t splice_pipe_to_file(struct pipe_inode_info *pipe, struct file *out,
+			    loff_t *ppos, size_t len, unsigned int flags);

 /*
  * fs/xattr.c:
diff --git a/fs/splice.c b/fs/splice.c
index 5397ded64..df9d800c8 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -568,23 +568,10 @@ ssize_t splice_from_pipe(struct pipe_inode_info
*pipe, struct file *out,
 	return ret;
 }

-/**
- * iter_file_splice_write - splice data from a pipe to a file
- * @pipe:	pipe info
- * @out:	file to write to
- * @ppos:	position in @out
- * @len:	number of bytes to splice
- * @flags:	splice modifier flags
- *
- * Description:
- *    Will either move or copy pages (determined by @flags options) from
- *    the given pipe inode to the given file.
- *    This one is ->write_iter-based.
- *
- */
-ssize_t
-iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
-			  loff_t *ppos, size_t len, unsigned int flags)
+static ssize_t do_iter_file_splice_write(struct pipe_inode_info *pipe,
+					 struct file *out, loff_t *ppos,
+					 size_t len, unsigned int flags,
+					 bool manage_freeze)
 {
 	struct splice_desc sd = {
 		.total_len = len,
@@ -603,6 +590,11 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 	if (unlikely(!array))
 		return -ENOMEM;

+retry:
+	if (manage_freeze) {
+		sd.flags |= SPLICE_F_NONBLOCK;
+		file_start_write(out);
+	}
 	pipe_lock(pipe);

 	splice_from_pipe_begin(&sd);
@@ -614,6 +606,23 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 		int n;

 		ret = splice_from_pipe_next(pipe, &sd);
+		if (ret == -EAGAIN && manage_freeze &&
+		    !(flags & SPLICE_F_NONBLOCK)) {
+			/*
+			 * The producer may need to write to this filesystem.
+			 * Wait without freeze protection and return EOF or an
+			 * error directly.  If data arrived, take the locks in
+			 * order and recheck in case another reader drained it.
+			 */
+			file_end_write(out);
+			sd.flags = flags;
+			ret = splice_from_pipe_next(pipe, &sd);
+			pipe_unlock(pipe);
+			if (ret > 0)
+				goto retry;
+			kfree(array);
+			return ret;
+		}
 		if (ret <= 0)
 			break;

@@ -696,6 +705,8 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 	splice_from_pipe_end(pipe, &sd);

 	pipe_unlock(pipe);
+	if (manage_freeze)
+		file_end_write(out);

 	if (sd.num_spliced)
 		ret = sd.num_spliced;
@@ -703,6 +714,26 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 	return ret;
 }

+/**
+ * iter_file_splice_write - splice data from a pipe to a file
+ * @pipe:	pipe info
+ * @out:	file to write to
+ * @ppos:	position in @out
+ * @len:	number of bytes to splice
+ * @flags:	splice modifier flags
+ *
+ * Description:
+ *    Will either move or copy pages (determined by @flags options) from
+ *    the given pipe inode to the given file.
+ *    This one is ->write_iter-based.
+ *
+ */
+ssize_t
+iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
+		       loff_t *ppos, size_t len, unsigned int flags)
+{
+	return do_iter_file_splice_write(pipe, out, ppos, len, flags, false);
+}
 EXPORT_SYMBOL(iter_file_splice_write);

 #ifdef CONFIG_NET
@@ -863,6 +894,23 @@ static ssize_t do_splice_from(struct
pipe_inode_info *pipe, struct file *out,
 	return out->f_op->splice_write(pipe, out, ppos, len, flags);
 }

+/* The caller does not hold a write reference on this file. */
+ssize_t splice_pipe_to_file(struct pipe_inode_info *pipe, struct file *out,
+			    loff_t *ppos, size_t len, unsigned int flags)
+{
+	ssize_t ret;
+
+	if (out->f_op->splice_write == iter_file_splice_write &&
+	    S_ISREG(file_inode(out)->i_mode))
+		return do_iter_file_splice_write(pipe, out, ppos, len, flags,
+						 true);
+
+	file_start_write(out);
+	ret = do_splice_from(pipe, out, ppos, len, flags);
+	file_end_write(out);
+	return ret;
+}
+
 /*
  * Indicate to the caller that there was a premature EOF when reading from the
  * source and the caller didn't indicate they would be sending more data after
@@ -1300,9 +1348,7 @@ ssize_t do_splice(struct file *in, loff_t
*off_in, struct file *out,
 		if (in->f_flags & O_NONBLOCK)
 			flags |= SPLICE_F_NONBLOCK;

-		file_start_write(out);
-		ret = do_splice_from(ipipe, out, &offset, len, flags);
-		file_end_write(out);
+		ret = splice_pipe_to_file(ipipe, out, &offset, len, flags);

 		if (off_out)
 			*off_out = offset;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
