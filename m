Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762280;
	b=BAd/SoFf/bPcwHaPwBjznQqp6ib+cpVha8h9uh2W+auG9EQ8ArWT53quro6QXsA/eA+7
	 urrMMV1UtzyjavA2F9dl6CpzKYbw0Cvs5Ufk56e0AIV/v2Ie5jp+zba0u7tod2c3xjPvD
	 dk96VDYvMHmhtdthvg99oGCWRv8N8qS0aCGDTpypaKqCP8UiYuEsFkwHbVOTqKvgnLpZx
	 hzW7IrOaG1SgI3NlT8/Q82Sywc4PdOWLGnf7fwcVzBEcD8SnlgZPq9NUKTGv/yQItEWMS
	 uw3XHY73N78d41/yfe/vsAzaQdbp00gYrVzMP/8xg99JcOAfPg0yyIp0Ye6fcgiilrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w8qJJUdw5yYr7dNurkn2c7DIbmlGAE/8WrZbF6EEWbk=;
	b=Pg6CcvAhG4YdSJkymAKD1j8IdV3cp9j40O1Bm9TYr8G1UaCwsa+3+sasa3GeuivqaZwe
	 jS5WVvd/Wo5G5LbUDLq54H1KTLDey6w2UM1pXD7E+ssTXiUNpz7s0UmdQMrhwfKMhjXp9
	 qaPinYvUDCBaUK9Vg/AWLWV1vw/tPh56O5unPX0MD22yF+YrOAH7cy54eWNXvmDhYZQUH
	 I/VIFKH/G+8ryf3aqAquhgoh1eErZ9fIC66ORX2xd+ZESRqLJUgK5WUbB3oaeXWzoEPHx
	 DlFPBKCVbiZXukipgVRF5OlyxbiAYt+yFn4n4XsHDm5VgmL+CSCsYHoHHJX0+VEgzOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUkNQNfz;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C2F606A699
	for <ntfs3@lists.linux.dev>; Fri,  1 Jan 2027 00:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C2F606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUkNQNfz
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bca557f9adso1605651a91.1
        for <ntfs3@lists.linux.dev>; Thu, 31 Dec 2026 16:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762279; x=1799367079; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w8qJJUdw5yYr7dNurkn2c7DIbmlGAE/8WrZbF6EEWbk=;
        b=gUkNQNfzvEHoKiztimxXqaYNsqm5fCr8YeebvImCopL6X6XMllK0hKpwwkRpvk7c1m
         XX6lxkaOQ09l8axe9ZNpUytqANcd209hIov/P0rtAhOPS2/4TOfE4zNcNjtLI82+kM4T
         qB8oiH88CFELm0XGZcjXMQzCBdT78BZqr8xAGaKAus/qoHj/ibwtWwv/J2eNeVfA+aJC
         bH/IAS+8VnlCMTS9Et4yLFWNFyWg9aOiGimj/Kc2k92GVxSLFr76Jb29OSPI8KeF9Qv6
         MBrHNfourorffTX+PZ7OIEt9xeUpX/fYKWM7ExnYlnQx33e92GYPwZZh+6PcrXQPLcN/
         KlJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762279; x=1799367079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w8qJJUdw5yYr7dNurkn2c7DIbmlGAE/8WrZbF6EEWbk=;
        b=aNupAxEYbe4I3ZxGyoJGrw6qP0X4G8WpA2+Q3HhjR3pNUuAmhtfN+kdj78UV1uEDhX
         9SSJ+H3gxuJj2Az/0mK1cv+W5Q3QiZ/1udjsmmjnt4mIKlx9SwEfrmm7vdgbXyOcHsKx
         EO6pKb5grFz8SX3ngM3BJb6UvxU1CHjkbWIU6GbYqeii2Q/8zBNIDXmJMP3X+EZLfSiL
         L8jPXKarlNgooGd4SIBEzR8vAG/404JqjrXTtc0L6VLUJFxRBYBUQDCcyz3G2pxomLIc
         lRNHVFgVH1k0c4vwjK67J1pJLbm1qeWbvupIQ0GMyM2fk9FWuUt6ZuCRmNeeXKmMcssS
         89Bw==
X-Forwarded-Encrypted: i=1; AL+hErFHTFaoEFijvQxIo9DqEzfhfCt+MkUGHr4aULM5+ffrHv+4XaWZhT4aUdytfiuICZQZBwxkcA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3wjFA1zwrDGRqv+BfM09UyCt+3ZKoy4bQbX83xyZ9RWPYo7N/
	c37K0XHK/lNQc77GMJo3/n0Nic0ObeLaWq0V6jT3n1HGLREbLpvUimYh
X-Gm-Gg: AZFdTZdH6L13kGJH0dNgNiswBswMA77zzM2YhfZ4jyF1ABTSkmneRkILmEXICFE0zQ+
	M8cqs3e5xncgWRwpmwQ84NE6Xinh7AQzCAvsf3wBnT810tTB1DqQH3Ljb1QNHg6kBybM989jgW1
	s9lbz5crjUBbOmbIwKknZWm+6jwzS6nK5RhyWSca1CzN35UwlKeeriJOAH8ZNRCzVI+y6zO+Ogt
	ydxgH55hAWxT1GBg5pzcCKJmqpdE9QzYDXVzgzi2DR4rx73zdsjPTtV2vlto4fo47gE2pxrl0v2
	7+1aI5qPLM1mEig9CQdHnl3w+t1s6XP7GWiZLAAvhuYu6P110n/V21IyxUzJ5OjWRDyyfEpjJhN
	gd4TwsxkqHopV0goISJr+ROGt3Qc88J711mXAJx4sA1P2lV7AXw/LStF1EVJbUusUNkP39PqsT6
	2grD9BBphNbZ7eDOndvJ2RlhzSnBtaY9kvsDdDYvlCbD/aVRcpbs3821CLthQbL7IdCeq6dQIzb
	vh0paZmzd7kN4AZPVvyIc9jjV8nKAoWPmNQPHmFlxOccB/0S8P/9Lakqi+IBn7W+ghMsdZevbGu
	BDyTA4ud98n8bmxqSFv8wojqrE+43q0PIO+j8x1s+7XM57d3iKcOkoGC5vx/T55fa5QD3kMIkMC
	b+CRHGjLxr+7xKvTwzDIQ3b7Quvdhf01mEvKFr6UACKnAIcGswi+YbeOO
X-Received: by 2002:a17:90b:442c:b0:3b9:4813:a6ef with SMTP id 98e67ed59e1d1-3bbbaeb57a5mr23911308a91.6.1798762279119;
        Thu, 31 Dec 2026 16:11:19 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm68160449a91.10.2026.12.31.16.11.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 16:11:17 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH] fs/ntfs3: accept the removed prealloc mount option again
Date: Thu, 31 Dec 2026 16:11:13 -0800
Message-Id: <20270101001113.18577-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

From: Yifan Feng <yifan.feng@bytedance.com>

Commit 9dfe4fa51199 ("fs/ntfs3: remove the prealloc mount option")
took "prealloc" out of the option table, so a mount that names it now
fails with "Unknown parameter 'prealloc'".

The option has been documented since v5.15. From v6.19 to v7.4 it was
on by default and ntfs_show_options() printed it for every mount that
did not switch it off, so an /etc/fstab line written from /proc/mounts
names it, and since v7.0 "prealloc=0" was the way to switch it off.
Such a volume no longer mounts after a kernel update.

Accept "prealloc" and "prealloc=<bool>" as deprecated options that do
nothing, as exfat and fat do for the options they removed.

Fixes: 9dfe4fa51199 ("fs/ntfs3: remove the prealloc mount option")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
On the ntfs3 tree, master (1d02cfd37283); it also applies to Linus's
tree (60033c8dd82d). Tested in QEMU on x86-64 with an empty NTFS volume
on four kernels: the commit before the removal, the tree as it is, with
this patch, and with this patch plus KASAN, lockdep and
VALIDATE_FS_PARSER. 42 steps: mount(2), fsconfig() and remount with
"prealloc", "prealloc=<bool>" and forms that were never valid; "mount
-a" with an fstab line that holds the options the kernel before the
removal printed (uid=0,gid=0,acl,iocharset=utf8,prealloc); a file
written under the option. Right: 42 before the removal, 15 on the tree,
42 with this patch. The other options of the table give the same result
with and without the patch. No KASAN or lockdep report.
Each use of the option now logs "ntfs3: Deprecated parameter
'prealloc'". Not brought back: "noprealloc", which v7.0 stopped
accepting.
Found and written with the help of an AI coding assistant.

 Documentation/filesystems/ntfs3.rst | 4 +---
 fs/ntfs3/super.c                    | 6 ++++++
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/ntfs3.rst b/Documentation/filesystems/ntfs3.rst
index d230311c0877..4151ba85cedd 100644
--- a/Documentation/filesystems/ntfs3.rst
+++ b/Documentation/filesystems/ntfs3.rst
@@ -100,9 +100,7 @@ this table marked with no it means default is without **no**.
        NTFS partition. By default, all meta-files are hidden.
 
    * - prealloc
-     - Preallocate space for files excessively when file size is increasing on
-       writes. Decreases fragmentation in case of parallel write operations to
-       different files.
+     - Deprecated. Accepted for compatibility and ignored.
 
    * - acl
      - Support POSIX ACLs (Access Control Lists). Effective if supported by
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 506409d12742..c684f0f0827a 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -276,6 +276,7 @@ enum Opt {
 	Opt_acl,
 	Opt_acl_bool,
 	Opt_iocharset,
+	Opt_prealloc,
 	Opt_nocase,
 	Opt_delalloc,
 	Opt_delalloc_bool,
@@ -305,6 +306,9 @@ static const struct fs_parameter_spec ntfs_fs_parameters[] = {
 	fsparam_flag("acl",		Opt_acl),
 	fsparam_bool("acl",		Opt_acl_bool),
 	fsparam_string("iocharset",	Opt_iocharset),
+	__fsparam(NULL, "prealloc",	Opt_prealloc, fs_param_deprecated, NULL),
+	__fsparam(fs_param_is_bool, "prealloc", Opt_prealloc,
+		  fs_param_deprecated, NULL),
 	fsparam_flag("nocase",		Opt_nocase),
 	fsparam_flag("delalloc",	Opt_delalloc),
 	fsparam_bool("delalloc",	Opt_delalloc_bool),
@@ -432,6 +436,8 @@ static int ntfs_fs_parse_param(struct fs_context *fc,
 		opts->nls_name = param->string;
 		param->string = NULL;
 		break;
+	case Opt_prealloc:
+		break;
 	case Opt_nocase:
 		opts->nocase = 1;
 		break;

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
-- 
2.39.3 (Apple Git-146)

