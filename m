Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032483;
	b=bzvg1kbmZFQvK5iRgDjNnGdUh+AxG/2usgwpGe1oZQVXzIdKiX+uIyNLlc5YI99vqx8M
	 Y7FluBABb0vwxKhwGzE4Sx0AEp1RNKjJEQZl3cDi3P9TIQc4FM5r5rwmZaBllpoVYYmsm
	 NMNV4ukc5EUZuxoOiJZDbFRZTUOZ4n9L/2CJT7rFB9ennXTdiM24Y0nRqYqs4GpXXkqqL
	 2RsYh6XPVOrNEzpAxXkqxNlmHNlOMdC5snXxP0nDFLcOXCI4B0y72X6FeBowLkV6Gn+Ag
	 Io0DYS4DCCoHHAXcKrbjSzYZTzdbOB/sYvOHI/3tsf9QXUMSy2pH6kfNZrw/1K/6NKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
	b=gLBsKtXc915GBbXiP+bFL1E27RU5DqDTOMZOVDOLYSTDsiexNaSt/TWAiLTfOHyOAarB
	 h4DrkJyxdvu3hMH7TCLqTl2+a7SfoUmBlXPNzB4MyLsPYzMR7pIzhh71KJad1kehNK4L7
	 N62RnwTNIEstPdy5fy2/ZxLIlziTDxV+bVOT83UPvqb9e83kaceK+1QnFg9/LfiIGVXg1
	 LaFthFs7UxawM601FgGET08MfyeOCJRu/3/lmg2jgbqsMJi0GvQM6aftg+D3y707tD+/a
	 09yKIk2Sk3Qvzc42LIx2kwKk+gX5iziZLBdWpGMhHd0CMIZVbpFhjFbyClMfvRiO1LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+E9A7ql;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6395D606A332
	for <ntfs3@lists.linux.dev>; Mon, 30 Nov 2026 09:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6395D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+E9A7ql
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so937084e87.0
        for <ntfs3@lists.linux.dev>; Mon, 30 Nov 2026 01:54:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796032481; cv=none;
        d=google.com; s=arc-20260327;
        b=ejKXmk44LBizwSm6/iv+KczIGPHcImr0HbTCXSbulueL59SELM0pWoaX8jcwtyUcxN
         7XSjuYDUJif1cXGXlm0meYVsboVrbTtHMhIon6dZYoN8RuhSUe7kjj6xRPGiD1/lwIMf
         FTWTyEamTcmgyxyIjUSTO/BTAKYttf+s9kHZM2+HA/wXpAXtn0Q1iWoq0OsWcWOiWF/n
         lhK9hvo8ILdqI5sZ1eOtHinA7ngWVIoyQBXatkRCDhCqr1EBSz9WtS4aPInupPq+qggA
         Jk2W1p9ez2KYij3LMWr3cdFPk699uBxMXsNt6qFuOYvWonxXROYEvLZXGaOAeA1hXnOb
         Hs0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
        fh=zUAHcyMdF4sLXl2DDGbT9jv7JaKo6R2Ux2kKnpRLukg=;
        b=k9C6rjUSaPYoPspHWYidTtdsiaGHuFa8rTAIPRdODUvYTXxxRhxIS0ZSuzejKGNNJq
         w9Y79PV3hYyRHgJPFsw3XRFyQ+lqRUHCGTaXK+OCy2a9O0zDS2ChT0ci+ENSRZWpBqPH
         c5vseOrqt5Ibec4WBV3OSsYw1ulSI86e4ciPvmsoGjuZSSXbXoKb9eM5RTaAfXnGeFMh
         LZupz9kTaMKVGao95qq7aTCpryWCsDS0P72ZdIFTYFDjSJwNwc18Z6WcP4dHU2qyZ3Tk
         rjUmm1lOuNz+eecHvLXrk0MQWrwpkre/sBfk1aiK//Dq56M0b/ozTG4afZkTqbxuyYtB
         6Iwg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032481; x=1796637281; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
        b=n+E9A7ql9VBxqYYj5B/fQC5lVEnm74+nCly5T7DEHRBvnl7I9pd5BLXVzN/SDqqGS4
         409NQ9sgWOtEcN20WorFmrdd4UB7lL841e21wKzgk9eL6jqmp0aXTYKyBHzL1gtl6FEp
         CxvtK4L4XKOo0jlYzJPB81HsXjdksySGKeO46vXR1VY8QNfxJDb6Y54P61YnODzmWO5M
         h8IU7PKsYcmfkwM89emziJdmXIAdQW/tyAeHRT8Q+iU1lKCXUKA6BIHOYS+KtuPvNjae
         VnF1EHxSzhf7QdgbrAUBvMs+vKQ4PJns12fxw6migc269gFQ19We/Ek8tJPQ15ZbTF3g
         9gCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032481; x=1796637281;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
        b=NNpCQjjl+jHea3hZEqndCSZmLaklom1Mzs9tgMWLfpJUDDguGCHc1Fz56KF7gTVKI5
         G60FIkes6OTmJp2ZMjjuFKEkUy+pAR/Ph+/GZ5l+0xnx1vJgWKu8s1Kx7FQAy0Gnzj24
         ctSd87lXae2Ep8PEIpGK+tub2IsR4V64B2E3puhZPfW9Tm3WQb9j+aPVBptk2bErGfiT
         9KkTNAetbZafSOSO52OM4l1N3c9qfw9ROs8y7IntZYvVAF1558CdEXTjSmXQTYlIgSyl
         +lVk/DHIa64DXxTAcs3pT9QkdomlUd6L01sZWbWV/Wq5LFBxnuhDkq7Sl6fpB8tnVFrX
         rorg==
X-Gm-Message-State: APuU4Z/hgmpjCKdowAb05KQ+zrVjlS8l+hCXO3bOsOVPvo3d1JtP5L9c
	bCHwc+/IUltbUEqvZnFeBWd0EVXv4ARglrr08jYAWH7F9+eMIdd6BKYJgKR0F5xsUGN1T5LUc9q
	BM7zr9mNpRGx9ZLOcuyD1UGPSUtRZvBM=
X-Gm-Gg: AZFdTZf0rEUssuqZTZZntJ1iQEuSAHiq0WjE7UNtlZhYSWSX0mI63UpWK6YFLGlDI2A
	K3WYh5+r2GmJsW+PgGsFd/v5cHgBN+PMu/K0zVL/53JTxUN3N9VuFotg1fyfYkvaIizQB2MrVoR
	GjFuK5pFcnNm0nMXuIxldO/UwCbAAqQI/2PGSKAJ77GWLd0LnnbBJdpkPBWdm/AyR1Yp2qqMwYz
	4YUPMBR7OnIUPQaXp8DJhjeNSmW8io+7K11bQ67HoB6cVYNwnERRZVmuvvEnzycxiGgmgMNfG/d
	BezrvzxxUYWzAyzHMGfMvql7nlLJCfs06OoiorRrta15/HQjHBEGM5nZGsHJYmRCk2HGyW9V0Z7
	IPzQGDMlMf0ZyKHaV05qA0Ut1iqSul93EOx1SJ0Io4Ch+fhCIFQ==
X-Received: by 2002:a05:6512:304a:b0:5c1:57b9:90d3 with SMTP id
 2adb3069b0e04-5c1bc6d29ffmr10959812e87.1.1796032481283; Mon, 30 Nov 2026
 01:54:41 -0800 (PST)
Received: from 847330351114 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 09:54:40 +0000
From: Mohan Karthik <hi.mohankarthik@gmail.com>
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 09:54:40 +0000
X-Gm-Features: Aa3M54pS6sjgeWiucX7_ryylwzZ1Dk1xJQqrtmeDOCnUzGMid8tG5SWpPwC6aOE
Message-ID: <CAGmQNxM7hEo3Ys+qO68sfKribLd6=tjPRoSBomuVpZnzU6fd3w@mail.gmail.com>
Subject: [PATCH] fs/ntfs3: do not rewind readdir() when opened mid-stream
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Mohan Karthik <hi@mohankarthik.dev>

Commit dffc7f2f177b ("fs/ntfs3: allow readdir() to finish after directory
mutations without rewinddir()") stores (void *)ni->dir.version in
file->private_data when ntfs_readdir() starts at pos == 0, and rewinds
ctx->pos to 3 at pos >= eod if file->private_data no longer matches
ni->dir.version.

This assumes the same struct file began enumeration at pos == 0.
However, nfsd_readdir_open() opens a fresh struct file (with
file->private_data == NULL) per NFS READDIR/READDIRPLUS RPC and seeks
to the client's resume cookie via vfs_llseek(..., SEEK_SET).  On
continuation RPCs (cookie > 0), ntfs_readdir() skips the if (!pos)
initialization and leaves file->private_data as NULL.  When
nfsd_readdir_next() calls iterate_dir() again at pos >= eod to probe
for EOF on any directory with ni->dir.version != 0, NULL mismatches
(void *)ni->dir.version and ntfs_readdir() spuriously rewinds to
pos = 3.  Over NFSv3/NFSv4, this produces 2x-3x duplicate directory
entries or readdir loop aborts, breaking strict clients such as restic.

Encode the saved version with bit 0 set via ntfs_dir_ver_cookie() so
every recorded version, including 0, is non-NULL, and treat
!file->private_data at pos >= eod as an unmodified/mid-stream walk
that returns 0 without rewinding.  Callers that start at pos == 0 or
call rewinddir() (such as opendir()/unlink() loops in bonnie++) still
record a non-NULL cookie and rewind across mutations as before, while
mid-stream nfsd_readdir() and seekdir()/lseek() callers finish cleanly.

Reproducer: export an ntfs3 directory over NFSv3/NFSv4, create enough
entries that enumeration spans multiple READDIR RPCs (making
ni->dir.version non-zero), and read the directory from an NFS client;
or locally open that directory, lseek() to a non-zero dirent d_off,
and read with getdents64() until EOF.

Fixes: dffc7f2f177b ("fs/ntfs3: allow readdir() to finish after
directory mutations without rewinddir()")
Cc: stable@vger.kernel.org
Signed-off-by: Mohan Karthik <hi@mohankarthik.dev>
---
 fs/ntfs3/dir.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs3/dir.c b/fs/ntfs3/dir.c
index 7ee1a5d..e8b65fb 100644
--- a/fs/ntfs3/dir.c
+++ b/fs/ntfs3/dir.c
@@ -448,6 +448,16 @@ static int ntfs_read_hdr(struct ntfs_sb_info
*sbi, struct ntfs_inode *ni,
 	}
 }

+/*
+ * Tag dir.version with bit 0 set so any saved version (including 0) is
+ * non-NULL; NULL means ntfs_readdir() never started at pos == 0 on this
+ * struct file (e.g. seekdir() or nfsd_readdir() resuming mid-stream).
+ */
+static inline void *ntfs_dir_ver_cookie(size_t ver)
+{
+	return (void *)(((unsigned long)ver << 1) | 1UL);
+}
+
 /*
  * ntfs_readdir - file_operations::iterate_shared
  *
@@ -479,12 +489,14 @@ static int ntfs_readdir(struct file *file,
struct dir_context *ctx)
 		 * ni->dir.version increments each directory change.
 		 * Save the initial value of ni->dir.version.
 		 */
-		file->private_data = (void *)ni->dir.version;
+		file->private_data = ntfs_dir_ver_cookie(ni->dir.version);
 	}

 	if (pos >= eod) {
-		if (file->private_data == (void *)ni->dir.version) {
-			/* No changes since first readdir. */
+		void *cookie = ntfs_dir_ver_cookie(ni->dir.version);
+
+		if (!file->private_data || file->private_data == cookie) {
+			/* Unchanged or opened mid-stream. */
 			return 0;
 		}

@@ -521,7 +533,7 @@ static int ntfs_readdir(struct file *file, struct
dir_context *ctx)
 		 * https://web.archive.org/web/20220122122948/https:/support.apple.com/kb/TA21420?locale=en_US
 		 */
 		ctx->pos = pos = 3;
-		file->private_data = (void *)ni->dir.version;
+		file->private_data = cookie;
 	}

 	if (!dir_emit_dots(file, ctx))
-- 
2.54.0
