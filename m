Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588997;
	b=YcnWyfcT3gmdD4FIwVj3jXhZV2tOec/aOnsaxEJMUx5q2bSebPne3SOG7EqIBCr+Rqpm
	 +14H0Uy80d0Dy4CRVBqwD1ZDQjoCaK4MIixYc8kC0UIMpQ/dMqeQ7MQjhKfX3NU5BwQT5
	 5JM9XDTso2a4YuSOzKjIq2Zj0MJjaZ/WKC3v3/2WTB7d79NEz0XGMw7mE/tjpDOizgn3g
	 Ow3klig613G2C9dqvg1AT5M/gaWv4znEZ84tvgoZok9illxnV9GePeXM+YKzkC0X4oxgO
	 JnCod2tqfslGqq8ZvnQCAPRPl8Gv6wyBXMSiDmC2VBCMa4nemYtfQmflT7/KqUn/oPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
	b=QbesrIgUblRwguLojhlnPlPqQ4J3jbGKAjf30Kxs33HEv1DAuXRmq/TFsZHe4WpmrdzV
	 RWexwxDTpom+d9e+Yl0cVp1Y4IsMpqTX4UBZx88LnuFWzY32LOUV9Z+vGdWZ6lIT4AiKM
	 cvttD3w7EsCNQ1jnWaX82NtdAlk7pUatXvzGbzM+7JofK0Ir95oVsFNgwu1h12wDmqXGN
	 WNEMdKFV3oCKfsvhCpdhrpulXrTBRoNEjTYGZ5e6AQn8VVAJ50eA1Qi/We5+HwTGyen+W
	 VzrHbgQpxosOy3vgNF5wv4agVvacJzG9zpN7tKdMXWUCp6I4gpLRapBS0sjEQ5MDxTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rW3Is8Yd;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4265606A32D
	for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 10:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4265606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rW3Is8Yd
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f45de3b78eso3719915ad.2
        for <ntfs3@lists.linux.dev>; Fri, 18 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588996; x=1798193796; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=rW3Is8YdVNqoJ46+nnYyUIFmdjDoFxHUgwW0kGtaBMTlX0Y1aZ+6yV2ZCfNb7qmqNC
         WL8PyN37A3DLXOzN2tsa1Tt5UZxZHhwaBn0dw+tnDMkjPaq/UVpLqhBQC4XRBNiY1J0c
         NvpDpyeMOl2qWm22JVi4he2VQvmKeURf0lMiLOVz45N9bikrVU1eb1Tms41PIPhpcCw+
         +TI9wuLS/Bc8u+YYgbO5fvORcE6X6wm1W1KsMp9tnsB6GajQhvkbNr3vI4qItJ9oFN0c
         +KS/r6u7OjRUix6QCzb4vvuQUHnvdV9LooF8/hvYGeR4T9THs61WfwkntUSKKsdxm6Q2
         DW2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588996; x=1798193796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=llD7UMboTkw7DPdEuTJzYEBpVHzuGjIQ5iHSQQwAQ1PchjvEOkgTvOvzn4LcYoKXlD
         HdSzPtFJw6cw4qNMcrprfwx+HWCgajK9COm08dLYLTNU8camijcaHKf7Nv0p/F2+gr4q
         vvs219PmVk5tJzI8d6cZCD7TPjNS5cqJTteZ0NntnOU35OZ0ALIfNfVA2lzaAEXJv7wQ
         rn5AQV623FrdRfJGIp1UwkN/t3Dswxbe5Tv9wsilb004eQMtyiN8snYCKnVwlS8xCmCJ
         Zq4XqjJOG4yu4Uo/T6EoxJ9IhxQj9vLeTZJHuWY0yjznFTo4Il9biPowrHMo3krF5DhQ
         ZMCQ==
X-Forwarded-Encrypted: i=1; AL+hErFOEqN54xRWlU89hANOJvJgD5QIUYbNfxXCtzWr+A6+v5g3ovrsvl1Ax7fPJE4skuxu9yLalA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQdqCEcWWJa3PDMH5SWWtZRrfoi9Xj+X+xsIi2UI6qBwIgTYPm
	7mG55Gnow9o3Yeq0DlCKT3d8VJOZGmLk4cQKaqYu15Bj3aWO2fXWHPRC
X-Gm-Gg: AZFdTZcuBcJ0VHLG/E0RqjfhOTkrK32AR2IuROVKpEXnmTJeWDJ0OdWPJXNKxws8BQx
	BF8I0pNKt/NW7vjhjiapQ0ZElp/555NmJZ25L6SCT1ZiCquG8VxsxU8uGGrfK4ucUCHEs8m1loU
	IrZWdaKGkQrSCcM7iMGpwJpLWiDzpiTqQnMxC0YQMujC3U200tke5bsbQYO5aaM1o+SOGDir4xz
	mTiRmXeHowsMUvZkTGA6LlDR/vf220+e82pq79hWX7NpSCmD3TxTCq998jUIzwvscRuFYFxrref
	LiyUNhAB40nvW2d57ELWqaZKUfhJicHwJAAMAJfTyneHsshr9JI8h/fRURK9FOoaSLkNvrkFHNP
	1Z0E+uHezKXVtUIaaQFbUe6+0tUqx7fucQDV6bfNxIWcXz6AiSZD08roinoiYaTzPU7ZtVeGpi/
	UVq4PVaL8YuZeGA3EJe58uqcEJeUqfmiiQ2AFJWUxXw41nOjVnzHjG0y8bf/dDXmzoeAkYxRMC9
	BCmyJBkVJTxJ3wGMuuIxhHZI6iWmMVw9npg34/oN9XcDfveBK3Vvy5UP52p9tWhZB5gNudoAWto
	NWwMxOcl/djT0AnJgKt1TQkft5/M5kC9J64CUtuxLg9nzvaVr6LoKwKx3UEK1qaMGYT43ZLWDWk
	niYRJ4LX2pSwWwakscLwADinIKP2x5jBo9wEB
X-Received: by 2002:a17:90b:590f:b0:3ae:629:ca12 with SMTP id 98e67ed59e1d1-3b96fe7c6e5mr6702401a91.3.1797588996138;
        Fri, 18 Dec 2026 02:16:36 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:35 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 07/11] hfsplus: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:58 +0800
Message-ID: <20261218101202.241119-8-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

hfsplus does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfsplus/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
index aed0866499b2..13837b4cb7ef 100644
--- a/fs/hfsplus/inode.c
+++ b/fs/hfsplus/inode.c
@@ -358,6 +358,7 @@ int hfsplus_getattr(const struct mnt_idmap *idmap, const struct path *path,
 				 STATX_ATTR_NODUMP;
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

