Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120209;
	b=kFHXBSbFDn5cYqeISjP5o1GO+7PBCVGgpCdq451Pxz1IKriLk8MO50teLZx8ce6EnTR2
	 +K0vVUHdT7wDX7KrcFeDN6z2dYvkXxZLTf4w4bVkXXsEiO5L6arTEFdujf/CwXJFZV4KM
	 TRRY9hwpBvDOVYWTRzE2cESL4FovM/Nf/+WYIWoJBq1/gosayIRDQ6HX+mqJzNiGXDLwX
	 6kWwMEzIjrMBy2km7ytX+7vJTw7REemSPQ7eIVA1LsPubMIPBcZnNm1/nozXlg2F8mpzv
	 ZcAExqJ8rWcJrIw3C0zqKJ6wTk6GJ+nzZRaCpVeBHHnEmp9bdsfPKALpvUTtq9Q7PxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120209;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=fyQQEeS+0vk+dYL6dm+jdTtfNRzW7qetErl/v8bZ9LM=;
	b=ZTgrOuKm88hhfL07/zmXoO0b2uZqD+dyIskJoxj/Pko7DPLxkAmOL7EriqMVmreHarSA
	 CVa4XHbwP7nKibTgHoz1rXUSvsJQsBw5LkX1giqXjme0Vj9nyJ+Y6hx1GgIR3QJfl3yCw
	 H+qu4WU2N6sGBppzKmwEiBO/qvKDjEWs5OuNxj1JwvNyLUpMIRCFH3WOyy4zd4sfS5CMP
	 A+OhERTzN5oJaUx8qNMifN23cIn9WnNwIJNEuk0FwKGB1cROQyKyOG8ANocZ5jXmKyGBR
	 UL+7Dj3WHREDApQgfd7UJhPwhFojk6P6AyGykKWhe3i8Mb1INqGwqh2Z0SU972zF35Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=D+PGTESW;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AE8606A31A
	for <ntfs3@lists.linux.dev>; Thu, 24 Dec 2026 13:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=D+PGTESW
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 38CEC1D06;
	Thu, 24 Dec 2026 13:50:43 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=D+PGTESW;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id DF1462182;
	Thu, 24 Dec 2026 13:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798120206;
	bh=fyQQEeS+0vk+dYL6dm+jdTtfNRzW7qetErl/v8bZ9LM=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=D+PGTESWYbzHR5u1YNsxspBsZWM5apzVuGPb7DdkNakrGabWCbwzrL8svHwQn9Bo/
	 pvyks8co2dxLqnY9fPNlk1sK2/RbCbjdiu6AMR3lm+UYJAvIWf5z7RtbnK+yYyR8Kh
	 dhff8dg0mS4p/afWEMSPQ9cj7CZBkf3EWCibvji8=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:50:05 +0300
Message-ID: <4cf6092c-2b02-44b6-be14-8d6b12c7ff02@paragon-software.com>
Date: Thu, 24 Dec 2026 14:50:03 +0100
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ntfs3: do not trust setuid and device nodes from WSL
 metadata
To: <aljojobypls@gmail.com>
CC: <ntfs3@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>
References: <CAPNiJxAHw90Ndv_NoEi5PeqO4mRnw9S9vx-es3F0NNt2nbV2cw@mail.gmail.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <CAPNiJxAHw90Ndv_NoEi5PeqO4mRnw9S9vx-es3F0NNt2nbV2cw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 10/2/26 08:36, aljojobypls@gmail.com wrote:

> ntfs_get_wsl_perm() copies $LXMOD over the inode mode, including the
> file type, setuid, setgid and the sticky bit, and $LXDEV supplies a
> device number. Those attributes are stored on the volume.
>
> A crafted NTFS image can therefore present a setuid-root binary or a
> device node. cp -a and rsync -a copy that mode onto a normal Linux
> filesystem. The nosuid,nodev flags on the ntfs3 mount do not travel
> with the copy.
>
> Keep the stored owner and the rwx bits. Keep the file type already
> derived from the MFT, and drop setuid, setgid, the sticky bit and
> device nodes. -o permissions restores the previous behavior for a
> volume the operator trusts, such as a WSL disk that really contains
> setuid binaries.
>
> Fixes: be71b5cba2e6 ("fs/ntfs3: Add attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Aljo Joby <aljojobypls@gmail.com>
> ---
>   Documentation/filesystems/ntfs3.rst |  9 ++++++++
>   fs/ntfs3/ntfs_fs.h                  |  1 +
>   fs/ntfs3/super.c                    |  7 ++++++
>   fs/ntfs3/xattr.c                    | 35 +++++++++++++++++++++++------
>   4 files changed, 45 insertions(+), 7 deletions(-)
>
> diff --git a/Documentation/filesystems/ntfs3.rst
> b/Documentation/filesystems/ntfs3.rst
> index 2b86a9b3a..260f73228 100644
> --- a/Documentation/filesystems/ntfs3.rst
> +++ b/Documentation/filesystems/ntfs3.rst
> @@ -109,6 +109,15 @@ this table marked with no it means default is
> without **no**.
>          Kernel. Not to be confused with NTFS ACLs. The option specified as acl
>          enables support for POSIX ACLs.
>
> +   * - permissions
> +     - Trust the WSL metadata stored in \$LXUID, \$LXGID, \$LXMOD and \$LXDEV.
> +       This includes the owner, setuid, setgid, the sticky bit and device
> +       nodes. Without this option the driver still applies the stored owner
> +       and the rwx bits, but it keeps the file type it read from the MFT and
> +       drops setuid, setgid, the sticky bit and device nodes. Mount a volume
> +       with this option only when you trust it, for example a WSL disk that
> +       legitimately contains setuid binaries.
> +
>   Todo list
>   =========
>   - Full journaling support over JBD. Currently journal replaying is supported
> diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
> index 5811d89d6..267d980f7 100644
> --- a/fs/ntfs3/ntfs_fs.h
> +++ b/fs/ntfs3/ntfs_fs.h
> @@ -111,6 +111,7 @@ struct ntfs_mount_options {
>          unsigned nocase : 1; /* case insensitive. */
>          unsigned delalloc : 1; /* delay allocation. */
>          unsigned ads : 1; /* ads support. */
> +       unsigned permissions : 1; /* Trust on-disk WSL uid, mode, devices. */
>   };
>
>   /* Special value to unpack and deallocate. */
> diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
> index f4a42a0c7..863126e87 100644
> --- a/fs/ntfs3/super.c
> +++ b/fs/ntfs3/super.c
> @@ -275,6 +275,7 @@ enum Opt {
>          Opt_delalloc_bool,
>          Opt_ads,
>          Opt_ads_bool,
> +       Opt_permissions,
>          Opt_err,
>   };
>
> @@ -303,6 +304,7 @@ static const struct fs_parameter_spec
> ntfs_fs_parameters[] = {
>          fsparam_bool("delalloc",        Opt_delalloc_bool),
>          fsparam_flag("ads",             Opt_ads),
>          fsparam_bool("ads",             Opt_ads_bool),
> +       fsparam_flag("permissions",     Opt_permissions),
>          {}
>   };
>   // clang-format on
> @@ -432,6 +434,9 @@ static int ntfs_fs_parse_param(struct fs_context *fc,
>          case Opt_ads_bool:
>                  opts->ads = result.boolean;
>                  break;
> +       case Opt_permissions:
> +               opts->permissions = 1;
> +               break;
>          default:
>                  /* Should not be here unless we forget add case. */
>                  return -EINVAL;
> @@ -805,6 +810,8 @@ static int ntfs_show_options(struct seq_file *m,
> struct dentry *root)
>                  seq_puts(m, ",delalloc");
>          if (opts->ads)
>                  seq_puts(m, ",ads");
> +       if (opts->permissions)
> +               seq_puts(m, ",permissions");
>
>          return 0;
>   }
> diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
> index 594ef6860..5db154513 100644
> --- a/fs/ntfs3/xattr.c
> +++ b/fs/ntfs3/xattr.c
> @@ -1036,6 +1036,8 @@ void ntfs_get_wsl_perm(struct inode *inode)
>   {
>          size_t sz;
>          __le32 value[3];
> +       struct ntfs_sb_info *sbi = inode->i_sb->s_fs_info;
> +       umode_t disk_mode, type;
>
>          if (ntfs_get_ea(inode, "$LXUID", sizeof("$LXUID") - 1, &value[0],
>                          sizeof(value[0]), &sz) == sizeof(value[0]) &&
> @@ -1043,15 +1045,34 @@ void ntfs_get_wsl_perm(struct inode *inode)
>                          sizeof(value[1]), &sz) == sizeof(value[1]) &&
>              ntfs_get_ea(inode, "$LXMOD", sizeof("$LXMOD") - 1, &value[2],
>                          sizeof(value[2]), &sz) == sizeof(value[2])) {
> -               i_uid_write(inode, (uid_t)le32_to_cpu(value[0]));
> -               i_gid_write(inode, (gid_t)le32_to_cpu(value[1]));
> -               inode->i_mode = le32_to_cpu(value[2]);
> +               disk_mode = le32_to_cpu(value[2]);
>
> -               if (ntfs_get_ea(inode, "$LXDEV", sizeof("$LXDEV") - 1,
> -                               &value[0], sizeof(value),
> -                               &sz) == sizeof(value[0])) {
> -                       inode->i_rdev = le32_to_cpu(value[0]);
> +               /*
> +                * $LXUID/$LXGID/$LXMOD/$LXDEV are stored on the volume.
> +                * A crafted image can claim to be a setuid-root binary or
> +                * a device node. Those bits are copied onto a trusted
> +                * filesystem by cp -a and rsync -a, even when this mount
> +                * itself is nosuid,nodev. Trust them only with -o permissions.
> +                */
> +               if (sbi->options->permissions) {
> +                       i_uid_write(inode, (uid_t)le32_to_cpu(value[0]));
> +                       i_gid_write(inode, (gid_t)le32_to_cpu(value[1]));
> +                       inode->i_mode = disk_mode;
> +
> +                       if (S_ISCHR(disk_mode) || S_ISBLK(disk_mode)) {
> +                               if (ntfs_get_ea(inode, "$LXDEV",
> +                                               sizeof("$LXDEV") - 1, &value[0],
> +                                               sizeof(value[0]),
> +                                               &sz) == sizeof(value[0]))
> +                                       inode->i_rdev = le32_to_cpu(value[0]);
> +                       }
> +                       return;
>                  }
> +
> +               i_uid_write(inode, (uid_t)le32_to_cpu(value[0]));
> +               i_gid_write(inode, (gid_t)le32_to_cpu(value[1]));
> +               type = inode->i_mode & S_IFMT;
> +               inode->i_mode = type | (disk_mode & 0777);
>          }
>   }
>
> --
> 2.53.0

Hello,

Your patch is applied, thank you.

Regards,
Konstantin

