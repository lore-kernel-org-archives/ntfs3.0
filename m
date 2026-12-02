Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.180.145.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204884;
	b=NGA0JWmxmGm20AGsKTDwcB9z/UR7lyXgahSWhgShCXsfrWrPOSitUWBNjcwdX//P7ZPf
	 y3QmuAGy83P6MbKGsgHGm+vg4N+wxeXmsgKLXIe9JEo372Ynv1HBcgOKc9VGS5Pz7THsz
	 TeNYiXu/aIMc+0tITmggasCAu+Xe/Am2LfAd7j1Mxm8URncQw2ovA/WYxS6SkywAOlXTz
	 li07QWI4rfmm7QNsCZ4LdF++f/gbGQ02GZlMYYuTn8aF9o/wAWb11stPg22rJ5BDoCgiY
	 Jtb9PG/vBMgYN+2UjFZqbxy47tbXgBhD4xEX97fy8LwvQ0RGpSx+a39QdkB0Qi+6kmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204884;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:User-Agent:Message-ID:X-Sender:Organization:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=+VXEtFGLb5DWLAK0b1VrApmnleQ3G+UnMYRyCGcgUpE=;
	b=jaBAd9FBodrrOC5HwCxKhiDEUnfVvt8CmNR0D0XvTrnlseWcYCZS4mkqixnoPiNNKVlN
	 o/iXX8bKRFojYhyfhl1CxVSRq59mOywNOlQEWpudHk20KdYNeJkykAtPr2LgkrYcf+DGJ
	 fIsNE9q0guDV/Cd+IvTEdEz9J4JXjyWNNfJae0IHv8feryOY5dfFjdCmoED9For+7WZ7J
	 lDOm/cVx9DpfrXcCVWWeFk3RmaxA6fzKIj7NiicBAIB1wh1EEw3D50GR73rL9Ss+bO1pj
	 zpZ0Xj1+zaAZwilkBvbB6UyP5P1Glv1wfZZjpFznt+FPZGPowdENNO3FdEC+44+n3/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegazus-soft.ro;
	spf=pass smtp.mailfrom=pegazus-soft.ro;
	dkim=pass header.d=pegazus-soft.ro header.i=@pegazus-soft.ro header.a=rsa-sha256 header.s=default header.b=RjqGPstx;
	arc=none smtp.remote-ip=81.180.145.125
Received: from nbx145-125.nbxmail.ro (nbx145-125.nbxmail.ro [81.180.145.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C28606A329
	for <ntfs3@lists.linux.dev>; Wed,  2 Dec 2026 09:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C28606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegazus-soft.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegazus-soft.ro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegazus-soft.ro header.i=@pegazus-soft.ro header.a=rsa-sha256 header.s=default header.b=RjqGPstx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=pegazus-soft.ro; s=default; h=Content-Transfer-Encoding:Content-Type:
	Message-ID:Subject:Cc:To:From:Date:MIME-Version:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=+VXEtFGLb5DWLAK0b1VrApmnleQ3G+UnMYRyCGcgUpE=; b=RjqGPstxYnnoG/ImbTdeqn3o8B
	LhCAP9c4bDe0oYhI+rVLbQz4yOUBM4BG+P31wxzGUtUbKh5PjeqNDqSlY956SXkxPQjK1QnSHlGP6
	0whp9zYsyJFnsA3cRvCeWJztRBOSZdpjGaj+qzzcl6K1junJaUQbarCj4PRz5LRFIsdSHALmf+Pc8
	LfGj+6mQ3/vG4GRwUIt75HGxQD4/AZ9WuIyRe28jSLslaPZAkkCasDJC9gNPS6ihY7GLJMYDx9RdY
	GMVr2u23Q3kcS0qM3j+k4T4Xys6Mc0ZtxC9SVgRjIPb0njieWc9MHppXeyTWmiqYqu0Lp8tZZM+cW
	czBhtO/A==;
Received: from [127.0.0.1] (port=50208 helo=cl87.namebox.ro)
	by cl87.namebox.ro with esmtpa (Exim 4.100.2)
	(envelope-from <borbely.szabolcs@pegazus-soft.ro>)
	id 1xYgwM-0000000AFCZ-3bzo;
	Wed, 02 Dec 2026 11:47:54 +0200
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 02 Dec 2026 11:47:54 +0200
From: =?UTF-8?Q?Szabolcs_BORB=C3=89LY?= <borbely.szabolcs@pegazus-soft.ro>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev
Subject: [BUG] ntfs3: directories with FILE_ATTRIBUTE_READONLY lose write
 permission
User-Agent: Roundcube Webmail/1.6.20
Message-ID: <cddbf26eacc5de22ab4681590f8e50d7@pegazus-soft.ro>
X-Sender: borbely.szabolcs@pegazus-soft.ro
Organization: Pegazus Soft
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cl87.namebox.ro
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - pegazus-soft.ro
X-Get-Message-Sender-Via: cl87.namebox.ro: authenticated_id: borbely.szabolcs@pegazus-soft.ro
X-Authenticated-Sender: cl87.namebox.ro: borbely.szabolcs@pegazus-soft.ro
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Hello,

ntfs3 maps the DOS read-only attribute to "no write permission" for
directories as well as for regular files. On a dual-boot system this
makes ordinary folders unwritable on Linux, while Windows itself never
enforces the attribute on directories.

Windows semantics
-----------------
Microsoft documents FILE_ATTRIBUTE_READONLY as "This attribute is not
honored on directories." The Windows shell sets it on folders as a
marker that the folder is customized and Explorer should read its
desktop.ini (PathMakeSystemFolder). For that reason it is found on
the user shell folders (Documents, Downloads, Pictures, Music, Videos,
Desktop) and on folders managed by sync clients such as Google Drive
for desktop. Users never set it on purpose and cannot see it in
Explorer, because the "Read-only" checkbox on a folder does not show
it.

Code
----
Current mainline (693c2e04e3f1), fs/ntfs3/inode.c, ntfs_read_mft():

	if (std5->fa & FILE_ATTRIBUTE_READONLY)
		mode &= ~0222;

This runs for directories and regular files alike. fs/ntfs3/xattr.c
(system.dos_attrib / system.ntfs_attrib setter) and fs/ntfs3/file.c,
ntfs_setattr() ("Linux 'w' -> Windows 'ro'"), tie the write bits and
the attribute together in the same way, again without a directory
check. No mount option changes this, and dmask/fmask/umask can only
take bits away.

For comparison, ntfs-3g's getattr derives a directory's mode only from
dmask (S_IFDIR | (0777 & ~ctx->dmask)) and does not look at the
read-only attribute.

Impact
------
On one real data partition, after a normal Windows session, 269 of
83,570 directories had FILE_ATTRIBUTE_READONLY set, including all the
user shell folders and a whole Google Drive tree. On Linux, creating,
renaming or deleting entries in any of them fails with EACCES for the
owning uid, for example saving into ~/Videos. The workaround is
"chmod u+w" on each affected directory, which clears the attribute.
Windows sets it again later, so the workaround has to run after every
Windows boot.

Reproduction
------------
Kernel: 7.0.0-44-generic (Ubuntu). The code above is unchanged in
current mainline.

   truncate -s 64M img; mkntfs -Q -F img
   mount -t ntfs3 -o uid=1000,gid=1000,dmask=022,fmask=133 \
         $(losetup -f --show img) /mnt
   mkdir /mnt/dir
   # set FILE_ATTRIBUTE_READONLY, as Windows does ("attrib +r dir")
   python3 -c 'import os,struct; os.setxattr("/mnt/dir", \
       "system.dos_attrib", struct.pack("<I", 0x11))'
   umount /mnt; mount ... /mnt       # reload the inode from disk
   stat -c %A /mnt/dir                # dr-xr-xr-x, expected drwxr-xr-x
   su <uid 1000> -c 'touch /mnt/dir/f'   # Permission denied

The same result follows from running "attrib +r dir" on Windows, or
from any folder that Explorer has customized.

Suggested fix
-------------
Ignore FILE_ATTRIBUTE_READONLY on directories, as Windows does:

   - ntfs_read_mft(): apply "mode &= ~0222" only when !S_ISDIR(mode);
   - the dos_attrib/ntfs_attrib setter: do not change i_mode for
     directories;
   - ntfs_setattr(): leave std_fa's READONLY bit alone for directories,
     so a Linux chmod does not set or clear a bit that Windows reads as
     "customized folder".

If changing the default is not acceptable, a mount option for this
would also solve it.

Thanks,
Szabolcs BORBÉLY
IT&C specialist
Tel. (+4)0740176661
borbely.szabolcs@pegazus-soft.ro
