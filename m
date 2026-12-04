Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796368912;
	b=PhjKDBH9p7m/5YnVNy11LY4cleehIffvPMMDU1ZhvLipGKnctBw6PWm8GpOnNKUCnvFD
	 8Z12RzQdWMnecqNzaP0Ie1sewOQ4IdoFqIbcue+O8PQD9zq7m5iShuxXOeX0cWWC7F0r8
	 EtC2Ne0wfSASUur4jfoVDkru5DuHk8ZjE0jyhAXu62ooFGAsUDarOYqR1HblXiw7Odx8s
	 zyyyd0TveNpYiyDPN3L/6Kt9ftUk+2qL5DQiFuwN+xEUNkaS2L9r+PIqbzf364oLfIz1e
	 prvnbm8DdhG7ZjaiABkjQjbzXlnoY0Fwx7cQwz2hw4ysCBC1b/53WMz6bsBD9ASCBcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
	b=qU3rCZD1CeI9mdYtyQ5GCYY5s59k2ebPBxh4luuzVGdP66Bs+KsU1lmHlOSsAYmMATVn
	 If+1ZjpGgFMBp4BmVDYcjIWK5PoOFSdxpQ/+LHV/grc2r1yVBRv3SCiGiC7wQYUKF76p4
	 cKH4qcqrZQ8YuwwilIA64DLfmMa2LK58nH5xRhsxh+DmGfEa4mOAtDl0XJNNbfPaTyFy/
	 50niOem64NECs5WQVJ3w4MxxE6W0w9BWXMnM3yprfA1FPLpm+LLJWEoJNWnQY5AawN71X
	 jZQxXFgJnvbcAGLKtYzecMpk3PL9FByR3Dn9RiR+0oWxvkI9GCce1W2Q6+NM7EuI1Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xqpi75uC;
	arc=fail smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356DB606A33B
	for <ntfs3@lists.linux.dev>; Fri,  4 Dec 2026 07:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356DB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xqpi75uC
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2566b798so38994eaf.1
        for <ntfs3@lists.linux.dev>; Thu, 03 Dec 2026 23:21:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796368911; cv=none;
        d=google.com; s=arc-20260327;
        b=XJE3WkfdE0xsMECz/F+xY7bH1sTzgDDDcYXcZkBFSZCWQ8gc1WVCd3tThxI6oCDOWu
         bIGcvpkxxQDA/7H+szHnzUVWyj+qWU3faJPcLh7PGKVsbnOfRbl2XCNCvx8bwCIjknSd
         nhcFkNPUlBUA39tX41mzBBJRzlyxeLNGtBPdnElzoA9pP9W8GY+5KwMNOaNdoKbdcQCm
         32nPpZYsnpcSw9AgPU6G6owO2L+hPq2zfwymMo/DiYwsjffUWUeir8nNnbPBc95OWu3E
         x9LUM86jJhJq2MCtunXboqAUTFavwt6VoVMlZUUSAA5xwuG/LiFapCGnqEQoKCQYchjy
         OQrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
        fh=Khutngz2NURPlGG7t61EoDEsej095eitQ0MDLD5VVN8=;
        b=KhuL3sAskwzA2qsvOtoGGNSDI323U6j4Gi46bEhSx57uEOmY/5MBuUIwEvdosTlZLs
         73/k3cs66YyEGERKzUNwjshaHue1o6qSkk4WseXeURtB6gRCYTD+PeNf/vYdtjXl0gyJ
         DwPM6kmkvBA+ID4FRhp2ZVPnBjLAezzQRjbxAdfoKwEvz0OazIRBAbBOYy8RZIrFgdBP
         Ihl3Rl+8Sjq4N/X1Z3c/ayUokEYJHveZkME5dlbd3hbCUabUSOAZ+MXqzMjFvYA/9A2p
         HDctm6hdRQ8FG1su0gk9HF0wCM/QNBe6HlUagrsLBNNzvm4TjtrVE4mT8jX40RJdtn3C
         egzQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368911; x=1796973711; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
        b=Xqpi75uCpio6lJz8xvrcyhrpHeId+5IK+phLO+4sNAkP1PgvLreETU4fKN4u16u4CU
         I3wiLRburMbTwJjAEhmKUXLGxcSCL1qKryOj4hQX7sZoUnBLkMfVbtw2aHpyWj52UUr+
         jNeY+4C8Nmv/GTdYfn68cbeCg7+pNWXP3WyP0FJWRhAjCLPKs9vHypCzr26U4T0hfTJW
         AMzQ4ULhaui0Dy5xLt/iLnxkz2Od6p/qToqfjrID4AGljMad8JtQeBqMFwznohDaaypI
         /fie0AEBfQ7pPxVx7WRjPgEUrD/DQRFw4Wri2DbSZV9WGmmaBzKbhkGDywY5ty3jUfUQ
         HHgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368911; x=1796973711;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
        b=iAckw1/eDTyLuWD+O9VX7bD+FU3SZ3n8R0NeW41F94I/bhQHP8+6jFiuaesn1s1xsT
         5+rxgaUh7fpo1Kq0SLBk+lEHSZ6Om1BQYHXaRC9mrRb53zpmG5AFwguKLsAPfqLuMs4j
         jzHCG60wJa/hxon+N/Jc80OGIStPv96c0ksEdnvTAw7TxhJ9Fl9RU3UtFyaSlxMdjj8Q
         8898/Rc5oXgtbHaOhW+Z9Tw+cgUMHHd3SVMu095Wh8gD0NBG37fIqUkc4Gll+rs5AvQ2
         +FeKfTnlyDuU9s+mLdQ2UVMUk/SBfTb71N2tRajKurSQ31aZ5lu79u5ZSKVFbn5H7RXH
         5qbw==
X-Gm-Message-State: APuU4Z+2S2Y5UDHm8cIWmoKDHuAJOcZoURZcyBbdK+mdHi1/63mQJJJa
	M5MfITWHzMX3ZYIzDkNyIF9ZGvan29rP9VeiN2Uncm6nThd7mWI9bpGYK89OCJNSiUUj8wFkUK+
	MIH3HwjTfT3yvoIOghpK7NrgFoNhM8HU=
X-Gm-Gg: AZFdTZd1UrhhFhLY4Ys69xZfD1ctP4i1XwZpH9Hnhecwk9AHV8hoODa1AITSjYYNO6P
	XL8j4P8tVWVEOqnerTtfCXVSJFbWyAAosVsNZ+t3jyHArQKasj0BL5lbwIsd89vX61zAbA1Azo5
	shSUUqErHnaUV2USbSP5eUP9IGC+sYa0mo0xL0xr+x4X3LWZ35LX39xoPXt+Vovl7J0IfOX41J9
	QW2yLlZnHk6suxc+Lky7jF88uTEGIrNRefDKKOQ+bpbW9Cahr2TgmFMOOk1TEZ7OD6BVeuCzD2q
	0ExkIwN5gCYI24SGQkFkg2Qv3Hjp/zAkqeLtSLrvoWwtK7uhh40yU0lltWORKuQMRzLety/egDI
	4GzL8mxxc/gp6ED2atf/lcHdCisIOIaah8mL8/H2EKyvsihOC0lYyLIY7cllM/ME77gGy3jiWAm
	aFYNTyAvP839SRLNYgz2Uf7JPui2AZIYHpbnSFVMkgE/OP6q8fiwo2
X-Received: by 2002:a05:6820:810:b0:71a:de33:922c with SMTP id
 006d021491bc7-71bf205e405mr904566eaf.45.1796368911128; Thu, 03 Dec 2026
 23:21:51 -0800 (PST)
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261029225856.1173-1-dennylin0707@gmail.com>
In-Reply-To: <20261029225856.1173-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 23:21:40 -0800
X-Gm-Features: Aa3M54oCQPAFos9hBYQbbTQUA0Wo_d3tW96EZq-mZdSAGK9_Ge0m51PWVemy_zk
Message-ID: <CAGEkeHfdA-nBfEXQyy5K463N2Q1xXwfnQBrz6Vrw2_1CAOcTuw@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: preserve colons in volume labels
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, xfcyhuang@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Thu, Oct 29, 2026 at 3:58 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> With the ads mount option enabled, ntfs_nls_to_utf16() replaces an
> interior colon with NUL. ntfs_set_label() restores the full length, but
> does not restore the overwritten character before writing ATTR_LABEL.
>
> For example, xfs_io -c 'label -s Backup:2026' succeeds on an NTFS3 mount,
> but the label becomes "Backup" after unmounting and mounting it again.

Gentle ping. This applies on top of the symlink target fix, which adds
the parse_ads argument:
https://lore.kernel.org/ntfs3/20261029203457.59990-1-dennylin0707@gmail.com/

Could this be picked up?

Thanks,
Hungyu
