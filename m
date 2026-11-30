Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062646;
	b=wcjDGjeGRtNOb1T3PwG9GlrzSFHFN36HRwiwU4pUzS3pT1YcKgWGzTJtFy7DH+JNcfdu
	 RyDIsX50SRzzHvA1yG/Z22H5zApgi4raq4REz2RFSe8UNHmAWdDgMDdL+QME2nw68j1cf
	 LhoHU8HMQ1TB2N9BTJSIDZ29EshM04fmwKLL2x3TtiRDsuyij8102eHVFvqrheySQfh8d
	 hwYIgw0KqWcg7SN3pOR2nZG0EVhZZRW1vCAtiJifoVpJOiLxdorBE5Qf5uwND/tdyh9Yz
	 U2ntwyOT+EqE/DBHzv59ECk7WlfIq/MDe6wtkwbgNoy1NhlWYtjs2Jq1guYdVnesQQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=IvZhb4bAsNfDiQr9JHUY2kgWEXzJvCKy+BkIuMXUMaY=;
	b=Qw4S12i6+IOuflRGInyJdKV0gCNghchW2W79v+w4Pvwi1uoiJIDxoVAfVYjYg+5qBCXL
	 SXz0UVkb+CExIfYMWWzOI71VzlKgY4BDoTUICDqcryFZgdWslsb8G4AcVyT4KT9KuQQvJ
	 Dgn+CH/FnBfx4NmmFRGxkbKP4voW2oUnMH6McTy23e1KZ+cSx/jdcFz13QxOgf8fAQPa2
	 ycoHktfS9bRRlAr5Zt6fRFYtQDYOVYvXOyEYZR/rS0VrsEzakG6sDc6rXT8VV5KEXw/Xv
	 3rRlpFOsPX5R7ba9rhr3AwrbCf+BZ5dxHkEfWLS8P3knU7sEAVo6Q42W821BLQzsQFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tJ7DUv0N;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0637F606A31C
	for <linux-nilfs@vger.kernel.org>; Mon, 30 Nov 2026 18:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0637F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tJ7DUv0N
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d543b6b6so63855437b3.3
        for <linux-nilfs@vger.kernel.org>; Mon, 30 Nov 2026 10:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796062645; x=1796667445; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IvZhb4bAsNfDiQr9JHUY2kgWEXzJvCKy+BkIuMXUMaY=;
        b=tJ7DUv0NdOgzRaHGZcOHFvapzVltfRsKq/TfANwlIc0Ci32b2YsRSEltTPJMFmzLvT
         vZElTsPgjmze9fDhaf3ztmZy1KEUbItjkxxerkwmx3y84QH6mcDnGFjthN45k9Nojmhf
         a0XBSLGjIN+9z+cXxEsEBG1D0m7qj7I02na4I+zCSdxneau9vgclOCF1PbhtX2F0N9Y3
         tf1+pZtrdU8ThpU6ZuPtncrel342SOv5EriWDlpjjnifuAJWZKT6NHMMc8gX2kUUHdLH
         1yqHDBzSByfk3NH3xfBAgol/aRG6XXBZ2daGtsYBxtP0zOSZfBaW2gcJjhsAAQof2sPt
         tERQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062645; x=1796667445;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IvZhb4bAsNfDiQr9JHUY2kgWEXzJvCKy+BkIuMXUMaY=;
        b=dXLtAEEVOVpLSVJIdF9h8Ch/1GvjF8gmB2LncX+pbn1gc0IU1Jr6stUgFQ/vjQBGNX
         9XOC7Bp+UXP53o8UjV6bM96SeYdeXaN0LRyd+qqEdN9FEbdknM3fdGdHOQXJfcuo1bRN
         kdLYwNtaFHzVL/LOHDUeYaAlnS7Vxv4vJ4Bc9s08M3hcefBlY8GP67hgqPrV6l57+Nx1
         1EWUociQpZpSGQOb3xCSrEV3HYlWdwthTotm2G42vGGbuEKeK5NtGVeHV00+bpU1f5p7
         GLofkoFKHeX4eKKdUzhB3z5faFcqZm3dfpyQkOIaiM6Khrhmt0/zMm/NelQrBMpR4Cb2
         cLSQ==
X-Gm-Message-State: APuU4Z/FumPsaI5NAnfLpBGFuiuMgsioLXwnEDNLKbZYLakPSBoqUFNT
	lfVkvi89bCTBJAL/MMlK+5ttj8oOdbjw5kCHGY/EmI6z4GOrLfG4bIHhy7CrHQ91eSA=
X-Gm-Gg: AZFdTZccCSTi9m7pobbk0DrdGJdbOE5LB8+dbklorweaHX9gnZM0EJ7leKuS5GjLfNF
	c7BiU9icjfrIs3WhveUhekOC8IRvh6894JGAiZe4ntb6kXINcHknPG/tkgxVIiMuEgVlkBMEILg
	uKLvnRBqnX3rTPZQMjG9NElxJsI8Y63BgGnBJqViU4OtGAfDJbutDHMuDWNnj0GNC1BGhNhAyOw
	Lv3+Bk7NRb5jjufaky3Un59JMIAQs1ZvK693Z8s4oyzLgm+1rm4LWJuOgAUfIfCJ3MUaM8D+Oc9
	OOJm5Mph5t0Xc1XkDsezEyXJNdUNWJwiaDDHK97yzaGSr5F4KHy8nU4sP+Lp0bGRBqdZhGBlS8H
	LMSxGZ9IVnz6HMVbMAzaWcmtCo0/i0Pp6hc6Oe+sUMQp8blRB+lJ5BftoFybvjVkgp9TYd9F9mR
	Xc7+JgqpSemg7BYyXOqdRAMQY//TwUwUC0CPO0SYmDfzPtU2oVKtfUmguL2MTx+/OuHuSMtvzQr
	j5IP0t/UunCAP1QTTqjQcNqDYjvsDMlkaUxkKK0t6HPruqYokin01L9Mfc2vhwG7nDCvlbbEZzX
	74cr9qcwlcXKM8EyMW6ETp+sTMIbe0o4AVRTwiEJoD1/ONSDfBp15aEcrZQpVzvluZrtXqIeb5F
	SRnnJ9oRT0BH4DgE12lPjFgXEQd76f1+zsC2/sfYyQUqg1UrVW71fvbnfA9YiuFyosU1GwWw=
X-Received: by 2002:a05:690c:10:b0:8b4:c3e4:9c4f with SMTP id 00721157ae682-8b5204356c5mr130364037b3.30.1796062644822;
        Mon, 30 Nov 2026 10:17:24 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:2180:2437:3f85:6ff6])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52034f7absm132199357b3.41.2026.11.30.10.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:17:24 -0800 (PST)
Message-ID: <550fde39b74bbeef6f77028c4a98ad38ca07bd37.camel@dubeyko.com>
Subject: Re: [PATCH] nilfs2: report mapping errors from fsync()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>, Andrew Morton
	 <akpm@linux-foundation.org>
Cc: linux-nilfs@vger.kernel.org, Miaohe Lin <linmiaohe@huawei.com>, Naoya
 Horiguchi <nao.horiguchi@gmail.com>
Date: Mon, 30 Nov 2026 10:17:22 -0800
In-Reply-To: <CAKFNMo=NT6Zxz+k31pncas++nu4EkbUT=kK_afPWjZFH3yCPzg@mail.gmail.com>
References: <0ee434a194ce4d8090007b8082a3667d.1@linux-foundation.org>
	 <CAKFNMo=NT6Zxz+k31pncas++nu4EkbUT=kK_afPWjZFH3yCPzg@mail.gmail.com>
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

On Sat, 2026-11-28 at 17:42 +0900, Ryusuke Konishi wrote:
> On Sat, Nov 28, 2026 at 3:27=E2=80=AFPM Andrew Morton wrote:
> >=20
> > From: Andrew Morton <akpm@linux-foundation.org>
> > Subject: nilfs2: report mapping errors from fsync()
> > Date: Sun, 22 Nov 2026 17:23:26 -0800
> >=20
> > nilfs_sync_file() constructs a segment and flushes the device, but
> > never
> > looks at the error state of the file's mapping.=C2=A0 Nothing else in
> > nilfs2
> > does either.=C2=A0 So an error which was recorded with
> > mapping_set_error() is
> > never reported to the application.
> >=20
> > memory_failure() records -EIO that way when it has to discard a
> > dirty
> > page-cache page.=C2=A0 On other filesystems the next fsync() then fails
> > with
> > EIO, which is how the application learns that data it wrote has
> > been
> > lost.=C2=A0 On nilfs2 fsync() returns 0.=C2=A0 The memory-failure selft=
est,
> > once it
> > checks for this, fails on nilfs2 in 20 of 20 runs:
> >=20
> > =C2=A0 memory-failure.c:413:dirty_pagecache:Expected fsync(fd) (0) =3D=
=3D -1
> > (-1)
> >=20
> > Call file_check_and_advance_wb_err() in nilfs_sync_file().=C2=A0 Call i=
t
> > even
> > when segment construction or the flush has failed, so that the
> > recorded
> > error is consumed for this file either way, and return it if
> > nothing
> > failed earlier.
> >=20
> > Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> > Cc: Ryusuke Konishi <konishi.ryusuke@gmail.com>
> > Cc: Viacheslav Dubeyko <slava@dubeyko.com>
> > Cc: Miaohe Lin <linmiaohe@huawei.com>
> > Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
> >=20
> > =C2=A0fs/nilfs2/file.c |=C2=A0=C2=A0 11 ++++++++++-
> > =C2=A01 file changed, 10 insertions(+), 1 deletion(-)
> >=20
> > --- a/fs/nilfs2/file.c~nilfs2-report-mapping-errors-from-fsync
> > +++ a/fs/nilfs2/file.c
> > @@ -29,7 +29,7 @@ int nilfs_sync_file(struct file *file, l
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct the_nilfs *nilfs;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct inode *inode =3D file=
->f_mapping->host;
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int err =3D 0;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int err =3D 0, wb_err;
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (nilfs_inode_dirty(inode)=
) {
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 if (datasync)
> > @@ -43,6 +43,15 @@ int nilfs_sync_file(struct file *file, l
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!err)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 err =3D nilfs_flush_device(nilfs);
> >=20
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * Report an error which was=
 recorded in the mapping, for
> > example by
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * memory_failure() on a dir=
ty page.=C2=A0 Check even if the
> > above failed,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * so that the error is cons=
umed for this file.
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wb_err =3D file_check_and_advance=
_wb_err(file);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!err)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 err =3D wb_err;
> > +
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return err;
> > =C2=A0}
>=20
> Thank you, Andrew.=C2=A0 Looks good to me.
>=20
> Viacheslav, could you please pick this up directly into the nilfs2
> tree?
> Here is my Ack:
>=20
> Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>
>=20

Applied.

Thanks,
Slava.
