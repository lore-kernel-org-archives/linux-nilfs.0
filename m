Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145271;
	b=jgxQicd+/NPyERf/fzLILFb/nrVVco9Vk4iAK2yLX3hPogk/UciImwURlvVxVSBGACCv
	 mRD+IV344jaanM6/ZrTOjg5TUnDkw0xEemmuAVuap+bjB9F5qQzAly2tWeSYwpdslOyKD
	 rJRzytznvCku8CtIdDpdjNxO2QFUntmdzKMcKQjiNaHQtTynKoqOj6ejM0veX5rBYlfmf
	 ZGDr7Eqb/pVvGSskFGHwKt+faFmUVfJN+zxom0quh9Cv7cR7acSxDFSP04kcyBbR+BzL4
	 +OT8vc47RfP4SVjEaNdaJ02+SkKhFzNCaEp2inFahJ4SaGGa356GVaoc0LUXPV9fteg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
	b=n8d+QHTnfB0qlzSR8WS6dKAxa5Jdr6LLEkmjBuqerVp9cS4JVPmh5I+jlfvkz8Nz3MmQ
	 ehOKdH3W01+bUpM8iDN8UN8phc1xhcv5RZIyPma54g9+nVhUNFIjKQMaaZMkXQ+1hlHuH
	 AOOcuxrraB++4jZ9D+SZz/2nmLl248MT46W5XzMUYIR1rNhHET6CoAhKg+5T/Jz/kbAZV
	 QXi8Vf1v9BuJn4zMfbKzANMv24zM9DCn3la4agwNRn87JDVjzNnwZpy4uvKphMNYHgC2P
	 tnltG1EW9PWJw0UJQ6ci2ul2uyDy4oC8q0y0LGj4kPd0+nzEOIJ9Sd5BETiqGgdtBGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iUz8C1NK;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37108606A31A
	for <linux-nilfs@vger.kernel.org>; Thu, 24 Dec 2026 20:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37108606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iUz8C1NK
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8fc7740fcso28530167b3.2
        for <linux-nilfs@vger.kernel.org>; Thu, 24 Dec 2026 12:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798145270; x=1798750070; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
        b=iUz8C1NKZ6mSZMDcAQce4bUneTmPjDEgxBr4lx8OmpPW0Xv/yuxdJQ+LL/4OmXwpZx
         S6v1GGX3jO4QK7Nhn/o+4FHTHeZxczMnH6kRgV7UeVJYRBFcKnNqEtjJLmnL5gJPcURN
         RX7dRKFwIQFK3j7aFoAcCpj0ovEgr57pG4dBISNp4UREFU9fWla9g9QHSJhN3coSa48j
         Tzpq5bQ7/Xw4DN9i2p89HHmeF8usN8409Eiwo69scK0tZ+b9A997yThKhrZ+S89zLj2d
         fw/G//27nnyNdwr62zJAeYdWOp2CnYFzIqAzvPEzLChvIZbjW7WNe93DGGHdxy+BXyxi
         uQtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145270; x=1798750070;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
        b=wQS/+kEiH7GnhwMKb/5KBWU2BWVG+6w/THzfwFrPGeP46bnKTyMn56DHD1iH9aVEpw
         SlZd3armRJG6GyiwAo/GjurI3TnpTzwCfHU9maRTZDhwtVeJowSdJYlt2thbRIbOnaHp
         dhsjNaI8Hbh00FA2WSq9J2FLpEMIx00a9LDRMKTsC6XpT3Syk0xbLtRt+m/fIIv9RsG9
         qnYSi/pDbcw71oWukJoXm0F4QmYAvcokhheCFf6o+oRKmzHjyVgmKRsMvk1rVI0K3suW
         HWDeC95UsIhYoYzhUcGk6TVpPGTUv/ygKHmK7EFWk03kMYT6SYuQQqS9U4DTvcYF2QJg
         bdCg==
X-Gm-Message-State: AB4q+uFf44cX5vtszlSLJbWTjqgGCezoBtiFCl2m8rRbegaY3Zr1VVxn
	oCeOYS4f2s1s9pASkXptmfg/OwGiFZZzJuMvb5PYbNio4tbcY7f63fvYVZgoJtCwUPg=
X-Gm-Gg: AZFdTZeckGCPXuZ+eO/Yh9pGb/Eogmap0+ZA6TikrYgaiEwcuxBnXYR4OryPyXx6bDJ
	SKbsxtTxrqcArFIwovhB3mESvDIJdEBQ1V5bwuy82+TL306T1htgXTiXoXvNKuH0F32WCGSPV1g
	6Y8/PI/uwLEhzFNQOcKyybunjD4Q8dnSlo8CrBsMBLDMncrL05ZuSMkU1SHO0c5gvYx2c1DfdmN
	DBTANWsoGQMZT4+tAry4hKTpGUj2m2/SSjhYa5FnHPsFQhGYtUWQtlO7otMZYqPK0p8Y2bYKcSw
	vdE0GAnZya+2qoK1u+oW7WVmLQpJd3tVr6MzSuqTwjVEYHPPCUgvEDcCwrNVAOSu2rFpa9eXqIh
	lr2Bp5YsyKXiJ6bZah/JCZSbu+/3CAdocJ2CFfbTPCOmuOLhhmjFPctoqC+YC1JCOWsXIJz0UJc
	vkQoxZjGUirw9Q2QcYUO9ngizKHFyyBzoab5wrQEoBgwaCqq5Czdj2U5Qa6YQvKj6sCeTqgsbIf
	uVha4wxuZxI89V+K6mcA9pxDFK45op/NZcQrnmwf6MTmJU71S4VTNBm3hu6S+luOYnMd8UYoide
	zvB2TErNJYKHeFOHyOwqOBeqn0zB+hP4DEGgRnvEaUC+20nSB2z0rW0LCL7mi68gOFTxZYfnY+2
	hv7D6+ljl2p0V2Rnx8jw38npyRtl/mBCNfLfbpGfm1+GTm5goNoTfqaLGvtJCvMDh6WuhjapbcW
	WO2DRyCHEYTSIpfI6g4FA8fp6h8HssJaeOdU18YK0e
X-Received: by 2002:a05:690c:3588:b0:8b9:3d80:5505 with SMTP id 00721157ae682-8b93d805d4emr9603647b3.57.1798145270343;
        Thu, 24 Dec 2026 12:47:50 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:95d9:7534:f9c0:a9e0? ([2600:1700:6476:1430:95d9:7534:f9c0:a9e0])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b903e13000sm58310087b3.43.2026.12.24.12.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:47:49 -0800 (PST)
Message-ID: <defdab3b829681cdcaea5db51f69e70f3b648f2e.camel@dubeyko.com>
Subject: Re: [PATCH v2 04/10] nilfs2: reject directory growth beyond max
 file size
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, jack@suse.cz, 
	konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 12:47:48 -0800
In-Reply-To: <20261223225121.304-5-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
	 <20261223225121.304-5-ndokutovich@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 01:51 +0300, Nikolai Dokutovich wrote:
> nilfs_add_link() appends a new chunk at dir_end without checking
> s_maxbytes.=C2=A0 With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-
> bit
> kernels dir_pages() returns ULONG_MAX, so the "for (n =3D 0; n <=3D
> npages;
> n++)" loop can reach the page at EOF (n =3D=3D npages) and append a chunk
> there.=C2=A0 That extends i_size past the limit; on the next call
> dir_pages()
> wraps to 0, so the grown directory is treated as empty.
>=20
> Refuse to append a chunk when it would make the directory exceed
> s_maxbytes and return -ENOSPC.

It would be good to mention that this check also ends the
"for (n =3D 0; n <=3D npages; n++)" loop when npages is ULONG_MAX.
Otherwise, n would wrap to zero and the loop would never end.
-ENOSPC is consistent with ext4, which returns it when a directory
reaches its size limit.

>=20
> Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0fs/nilfs2/dir.c | 4 ++++
> =C2=A01 file changed, 4 insertions(+)
>=20
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 30e2ffc13a33..cfb51aeed3e4 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct
> inode *inode)
> =C2=A0		kaddr +=3D folio_size(folio) - reclen;
> =C2=A0		while ((char *)de <=3D kaddr) {
> =C2=A0			if ((char *)de =3D=3D dir_end) {
> +				if (dir->i_size > dir->i_sb-
> >s_maxbytes - chunk_size) {
> +					err =3D -ENOSPC;
> +					goto out_unlock;
> +				}
> =C2=A0				/* We hit i_size */
> =C2=A0				name_len =3D 0;
> =C2=A0				rec_len =3D chunk_size;

This looks good to me. It is reachable only with a directory of about
16 TiB on a 32-bit kernel, so it is hardening, and it is fine without a
stable tag.

I tested it together with the whole series, see my reply to patch 3.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
