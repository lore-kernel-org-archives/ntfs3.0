Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517852;
	b=JZBqRgo9eOT7ooLhtf7FaPoo4ChDCX85tPDx8WhjmUpZbi9jMueRM1K6xFfB6r65YHx9
	 96zOUgxMjUIQqujQLnhp3qVKM0Xi29zfPrMx7rISLqCFzMb/g6jHAComcClPzsl90Zx8q
	 VPpm7ELZlLxjjNo48tdHll4ASQWa6XbRReFIbGaeURnS4j+G6wGnLRtbzMnau7GNeslIL
	 9Qfc72p0d6XDqR5IA4zehtjq9PUwdTHBhRZFxWw75aYmtTXs7/gvpAidVLPrqy4L1Ie2i
	 Y2lXNRZ4MCbM0a87yDPksdTPq6uzeWcyKg3fb23R3SdTWC1wN2mCKR3W5+VpyzwmG9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4qU5HNzfxbH5gs4/KR6gubye3ROP1U992uFAZyD2mSc=;
	b=sx5wOn7cCgTn0pUAfxhbzESekujCs11lvTzljnNpWW42A7kK8HBy93gWTMEfueM633LF
	 XDUCVjY+xGeAy2hRjoqI6NlVouU7WuSP2177EZ0Ta5J4wzoK8PhTYP8ZV1ZZWychK/CwN
	 Pm8QJoHtR8wjFq9ebukIcKgnWwPZGMR8dwDuEDgySwSQniUNY9zQxLUZU4cNf9L52TkIq
	 oheKDOpE4fQPD66xqDpev8rM5/AGxsmtJurPBzB6ZpUdZVynmJPzHXRamHc1xdEFfSUYR
	 BK9Pq1A3k/QcEzVGOnheAUupOwHeQRrfi29yOtwc+MxVvLknR6v/ur3YenaKOwVPNUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNFkxFOH;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9D1606A330
	for <ntfs3@lists.linux.dev>; Tue, 29 Dec 2026 04:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9D1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNFkxFOH
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbe3eafe2aso816980a91.1
        for <ntfs3@lists.linux.dev>; Mon, 28 Dec 2026 20:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517851; x=1799122651; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qU5HNzfxbH5gs4/KR6gubye3ROP1U992uFAZyD2mSc=;
        b=sNFkxFOHAAVVOZDK5orqbBi8yU/dhgY82olC0TDHAPIYMguUsIeKyH5MlpLvelnd03
         2vzcVuIhyfkZPxw0/vRgsBdO3S2mwv+vpzR0/CVcbYAXgKUNYliGNt/uaFf7nuaX0PFy
         f1+9tVljzb+3C5m1PxgT+KAnuqb6AOOmiYts+vRCg9q5e+T+dPjvWgC+4HuujUgrm4LG
         Zx6UmsSz1PIHW7iTfZB95e+1CvfyU5Ud9YazfPDuA5ojkaI43YKRfxNrF/ko5sf4895Q
         h5Tjp+Yr44Fo71dTOt+iMXcpyiaGiyZEGv52eKcDGByXgoDmrYeTRdVGZHwSeCCKCPsN
         yu/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517851; x=1799122651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qU5HNzfxbH5gs4/KR6gubye3ROP1U992uFAZyD2mSc=;
        b=eflfRq6g0q2IWq1Uw17i8/49taamflUKuC2wB0fwK79qAtFQhhgTrcc2XaRw9JhrQO
         PSoT/e6MERIxp9EKuyJGYrv52dnNnMt519rRHqYSLYDL2udFSw/l/EVd2FPTfzlvS2j5
         ZhzpZr2Ic4quVxRipxwgx0/UL4la/ZLkjGa48wUWMqt1G/s0gcTxaH/9zhSMbO8IHiAD
         yt6ENcPLmZrGQ7LFrVw9J4AVZxCrV/G3mbYjE7BwSwY+ixaJ9dVy0BBAaKTPyFze5td8
         vK0CzhHbF19qIOjVRsYjMvhB8djVFvKB16+vEFl85avIXWdh0z5XT3Ut7uaEbl7hOzaK
         vUgQ==
X-Gm-Message-State: AB4q+uFEliwk0vZ3zMa3W/nO5wYNswuLTD5RaTx3GCLfxYuj4CvC2Hky
	QvtksIy7E02OTCgqEXxIY5CJJhZ/Z6lL4JVIxZt7Np2bCK/XtgIoJbkZ
X-Gm-Gg: AZFdTZdu/qKbCeJG6sQ2FoRMBM3dMzIGXUQv80qgiOLUj3uXVFKTjqJqrsxpUM2bG+0
	dsLXFU9iaxLouyBNTioE69Qxh8vovmITHdJ/Xn7UhSlhXe/JDS0uOkG/QL9qGKS7h9OS7QH1N9i
	kAd1WAbGIc3RwnO94x/boEqQxcrxCGuHSqaMjwXhT1uPIkvZbwPFeryQL7wyPXuB+MUOtDPgPM3
	+u4I9yL/j5ncuiS+R+TWh9M7V/mZ7574eZw/qMdR5dUrWfjtUgwU2bksH4nFWnK9d0N8CPB2YUn
	MEXEZqx/za1HquwUeEtltVLkEt7MDj1DkUMjZss10ZcsbJfhxHp2bUQ/HdSx9Z5MTYf/LBNdfSU
	mTJQXB3r8KKMf4XX3dW9sW6WyAWRCI78JPiTF2JQnFcm3JJfisI1xgLBrlvWnujDO25Tqs7nk7U
	qTtU1RxUI0Fyz9Axse2+4Ivp02lhoyaLZZKdDrVAGwFQNMdfRC14wec5G9z9jMx8hdbCkk8Uydl
	2abKrNn4UT31Pqyd+Iv4fVdL6VeiKgxHImRt2F65cmqPRSh6NuKBBxGTBlthw7Av8uqMBVPiIBl
	UoaxWUCz9mXLTwmj0iVP+VpJinHwWxYvSou7EbWJTkUycQCsM9Sh7GhOyqnETkHQ8Ng+R+A=
X-Received: by 2002:a17:90b:1b0e:b0:3bb:c9da:5225 with SMTP id 98e67ed59e1d1-3bbc9da546cmr28920165a91.5.1798517850898;
        Mon, 28 Dec 2026 20:17:30 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm15277955a12.27.2026.12.28.20.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:17:30 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junzhe Yu <junzheyu1@gmail.com>
Subject: [PATCH] fs/ntfs3: write only up to i_size when decompressing a WOF compressed file in place
Date: Tue, 29 Dec 2026 04:17:21 +0000
Message-ID: <20261229121720.305581220-1-junzheyu1@gmail.com>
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

ni_decompress_file() decompresses a WOF (system compressed) file in place
when it is opened for writing. It allocates clusters for the decompressed
data only up to bytes_to_cluster(i_size) (fs/ntfs3/frecord.c, the
`cend = bytes_to_cluster(sbi, i_size)` computation), but ni_read_frame()
is called with copy=1 and then writes a *full* compression frame:

    /* fs/ntfs3/frecord.c, ni_read_frame(), out1: */
    if (!err && copy) {
            /* We are called from 'ni_decompress_file' */
            /* Copy decompressed LZX or XPRESS data into new place. */
            down_read(&ni->file.run_lock);
            err = ntfs_write_run(sbi, &ni->file.run, frame_mem,
                                 frame_vbo, frame_size);
            up_read(&ni->file.run_lock);
    }

For the last frame of a file whose size is not a multiple of the frame
size (XPRESS4K/8K/16K: 4 KiB..16 KiB, LZX: 32 KiB), frame_vbo + frame_size
exceeds i_size, and with the usual 4 KiB clusters the write also reaches
past bytes_to_cluster(i_size). ntfs_read_write_run() then walks past the
last entry of ni->file.run and returns -ENOENT (fs/ntfs3/fsntfs.c:1584-1588).
ni_decompress_file() marks the inode bad and ntfs_file_open() fails, so
open(O_WRONLY) on such a file returns ENOENT and the file is left
partially decompressed on disk. No memory corruption is involved; the
oracle is functional.

Reproduce by loop-mounting an NTFS volume that holds a WOF-compressed
file (reparse tag 0x80000017, e.g. XPRESS8K) whose i_size is not a
multiple of the frame size, then opening it for writing. Reading the file
works (decompress-on-read); open(O_WRONLY) fails with ENOENT.

Tested on c44104f3642d (v7.4-rc3) with a hand-built volume image: the file
reads back correctly, open(O_WRONLY) fails, and with this change
open(O_WRONLY) succeeds, the WofCompressedData stream and the reparse
attribute are removed as designed, and the content reads back unchanged.
The code is the same on master ec4bfec84a86 (2026-12-28), after the ntfs3
updates for 7.5.

This clamps the copy to the remaining bytes of the file in the last frame.
A reproducer that builds the volume image is available on request.

Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>
---
 fs/ntfs3/frecord.c | 13 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 16ac847..146df16 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -2513,9 +2513,21 @@ out1:
 	if (!err && copy) {
 		/* We are called from 'ni_decompress_file' */
 		/* Copy decompressed LZX or XPRESS data into new place. */
+		/*
+		 * 'ni_decompress_file' allocates clusters for i_size bytes
+		 * only, so the last (partial) frame must not be written
+		 * past i_size: ntfs_read_write_run() would walk past the
+		 * end of the run and fail with -ENOENT.
+		 */
+		u64 to_copy = frame_size;
+		u64 end = frame_vbo + frame_size;
+		u64 isize = i_size_read(&ni->vfs_inode);
+
+		if (end > isize)
+			to_copy = isize - frame_vbo;
 		down_read(&ni->file.run_lock);
 		err = ntfs_write_run(sbi, &ni->file.run, frame_mem, frame_vbo,
-				     frame_size);
+				     (size_t)to_copy);
 		up_read(&ni->file.run_lock);
 	}
 #endif
