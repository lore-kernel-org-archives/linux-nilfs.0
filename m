Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661504;
	b=eX2hV+U341N9EUDqNt06c2l+xUrOEgrQi28cVnmsfZ1quSOej3giGUA/2h9RDmA8O/rB
	 ECylJTtXZY810z+cr5dkyQiLybMZNdP2ROyOMpcgvk8G7LXlQazruD+EqSeB9c8/dvtaX
	 i9LgxEcRVHsJn6bujjxOsE0MRJcZLdU+JkBYJpStZVzfXwiOI4XL33NPhlt1gGuCYJRGZ
	 YCQ63ZUq43Z2ENlrgGypuSETG0ALn2kumG7oWEekthggvrl8Mh/Ccg99OlP7e1m/IiGQ3
	 fevFCIQXxVZVq5lalw+B0gqIE/M1yXzjSWGM5GwOT09k1Q4GlPq/5juRv5WjkJAEYFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=rv/mIqBJ3zcq5npPk5i9zDktDP0Csb1M52ZxiJkyloM=;
	b=GjMKEUuQ1c2Z4mWzzyr4LIVFGQvISpAPpkxkuK32dTw3xnp7FD/WkU1WoLoCuTUyXT36
	 fAj4g95u8DbSkA4ZMd2L/z0y6zEpgZohsOTdqnh0O5C+hrjia2wKbgaeFq9vExfaU/vPk
	 cl4rgoYJX69q0swVUp8Rgp6MUIiWUVOHaPo4OBEMpwnMv17EoIOTvFW6mo6Mxyf5l8aqM
	 hury45uvXrFKGhYq43YtG80qS1Y8bhPQR0xJAD6Ob0rSGyZ3rz2WGXRcytsBd6uGZamIg
	 GILRN7Ni/5w0yFVcZ4xqqlLJxXn8Cv/G6VAhnojVuNhSYEKag+umAnF283YMr2uZRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tRe3Ly3s;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A51606A31F
	for <linux-nilfs@vger.kernel.org>; Wed, 30 Dec 2026 20:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tRe3Ly3s
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68264140deeso2597768d50.3
        for <linux-nilfs@vger.kernel.org>; Wed, 30 Dec 2026 12:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798661503; x=1799266303; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rv/mIqBJ3zcq5npPk5i9zDktDP0Csb1M52ZxiJkyloM=;
        b=tRe3Ly3s4J66lb4J9CaN/+8VGNd+oDCADsYes96Q3zrNIwJNvQ5v8Gcsk9EcLLIls0
         gdb2ymOogCL7xcrwBUrUfBMpbYQ3trDEPWwjT+JyLFpwhr8ppCii4gehl/uR6VO2d9hV
         MnZqikeHsxk+6APmjpDFt5ev7NkZfOaEtnS7/xUeVQ+h/L4/+MmdYcxkxpK//RIRP1In
         fuxT5rEq2PQYztqN3lg0c4VHZE6IEnnHP3SBj+vmw04ukaiiwaPxYbcBcXolWYXTq+3l
         391LbO6VQH2U6rLb4dKyD5yNr5IQmM3wdjrc0G5GDKsrJpP03ioS2X225y+0w/r5iHmP
         Hafw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661503; x=1799266303;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rv/mIqBJ3zcq5npPk5i9zDktDP0Csb1M52ZxiJkyloM=;
        b=V6VL6n39QhDkpNsapXxvfL38b58/qFQBlaQSvX6rXeBGprDxTxo754g2Dv5MuaTv8Y
         sqlmfWDpn3kzjxhU/ojn//SuWHKViTz82OqECbbsH439qYktUkwReZpwNfnddVcFiDSS
         jHJ5LdLfkCsC0fVxmocQ6/H+usz1y9akx+ByhuCLLlQlZMtDH1PDO+sIb3zVmQ06Nwpb
         MkkM+kcfB6cMCW31JnBh6dV1Lrer0llCeNdlMSX39uK0PDNg3Ji4j995OskMN14NQjQs
         3eOOEXzjzARlMmE7NWu5x7jNl+vQPPG13okwtGg3iosEOmaPPxxcNh2oJQb54SxaywDt
         1utw==
X-Forwarded-Encrypted: i=1; AL+hErGpt8ssNltlki4iMsAG8hg/9CbqVvFpif8EvMaKEwBUw+55jPPU45kVCuCjclKSLeIZAbfXP6CHlh0tnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtzg0e4yGmO3gOe+ph/5IMTxaZwzcPUua3P80hCSbb6ZDCRSya
	tWl/tgEUFGgzeMWt2hEtbDwNs1ka40ia1DI+lqIv2eXTRwzJL6XBDiFdjXVUryclMfk=
X-Gm-Gg: AZFdTZfsdskIN3ZwN69EbZ3dysE9uVLzcZ1pDbkqPe5X/pPdW7E0nSbDFg8mm9y8QRi
	thy+6+V5MWRWCCJQIHEzk0CnNDy2CyHgXDcRU1/Q7ONqNbcdMrNs/Xaik0Ld6fYVBviqN7znK2y
	p6HXyM4cu/21N+qQPGYcrMsdaE/nqLRCxtE1C9DvCoBYTclcPpRDJQZeterHPPpCtzWsSU4wNjx
	gBy9v0qdf47ntzXQ/z2uNgdGuSaNjuQJzhD5Vhs+I5JN+WzG74TRyCCOJ0DFISTxNA3l/2nAl0G
	J4n+KGq+ixdOLYgO2PGun7/VjA5LKolUUy7cnpoCTs1MW6cbmBwbBJTwqV5FI2yQpLjT4pFvhs1
	sNaYDIBRp+Si/abxHMR/xYjw4WkD/XIgdemEzpnfBdKLnvGt7vgtFnFU3LIBO9GukXcBXjancy0
	0HAmtEM0SXVLexjmKjtOXQm1kVXF2pJ5+FKz71r/ouHsIzdAcDNFsGzWqD67IQVSoxi4zee6Lep
	W77QWmOLjPczCFq9tb8RRgUZPxP5/0uA9P9lbEXWBRKz2eunT5RlxGP3S/i8UXAqlvDpCanVBXK
	SoORzDbBhw23ZlweO10MyDA34Lm7c3hGVGpGBlKEMzylin1TQx2Anpv7800hNrKbK0/bGdSUA7s
	61dsoLp9DEAAJLKdPOucKdLWxZf+P/Z45s7clokanLSKYg9/vrsFnHBUsDZXpH6s8afXksHmS5C
	LJbzNKHS+PFVzxKmZBUHJ6MXU8N4RPzdS/2sytEIUXfb42FS7kCzi3ZDph4gTR
X-Received: by 2002:a05:690e:a46:b0:682:7f89:45a2 with SMTP id 956f58d0204a3-6827f895517mr1706365d50.65.1798661503154;
        Wed, 30 Dec 2026 12:11:43 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4277:a497:a903:152? ([2600:1700:6476:1430:4277:a497:a903:152])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e00facc4sm15052610d50.22.2026.12.30.12.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:11:42 -0800 (PST)
Message-ID: <8db9b049522f0c27b1640d128187bd8173c124b4.camel@dubeyko.com>
Subject: Re: [PATCH v2] nilfs2: reject relocation descriptors of the DAT in
 garbage collection ioctl
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Shuai Liu <847807867@qq.com>, linux-nilfs@vger.kernel.org
Cc: konishi.ryusuke@gmail.com, penberg@cs.helsinki.fi, 
	akpm@linux-foundation.org, 
	syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com, 
	linux-kernel@vger.kernel.org
Date: Wed, 30 Dec 2026 12:11:41 -0800
In-Reply-To: <tencent_F48B714E0CB8D3484BB294C8C734FDE16A0A@qq.com>
References: <tencent_F48B714E0CB8D3484BB294C8C734FDE16A0A@qq.com>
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

On Wed, 2026-12-30 at 15:54 +0800, Shuai Liu wrote:
> NILFS_IOCTL_CLEAN_SEGMENTS takes block relocation descriptors
> (nilfs_vdesc) and creates GC inodes for the inodes they refer to in
> nilfs_ioctl_move_blocks().=C2=A0 The DAT is not supposed to appear in
> these
> descriptors: its blocks are relocated through nilfs_bdesc entries
> handled by nilfs_ioctl_mark_blocks_dirty(), and nilfs_cleanerd never
> puts the DAT in nilfs_vdesc entries.
>=20
> However, a descriptor with vd_ino =3D=3D NILFS_DAT_INO is accepted and
> creates a GC inode carrying the DAT inode number.=C2=A0 When the segment
> constructor then writes the data blocks of that GC inode, they are
> recorded in the segment summary as nilfs_binfo_v entries (16 bytes
> each, nilfs_sc_file_ops), but nilfs_segctor_update_payload_blocknr()
> dispatches on the inode number in the summary and processes the file
> with the DAT inode number using nilfs_sc_dat_ops (8 bytes per block).
> The summary is therefore parsed with wrong entry sizes: the file info
> entries that follow are read at shifted offsets, and the payload
> blocks that follow get assigned through the bmap of another inode.
> When such an assignment looks up a key the other b-tree does not
> contain, it fails with -ENOENT, which nilfs_btree_assign() escalates
> into a WARN_ON(), or which surfaces as a bogus "invalid pointer"
> corruption report in nilfs_direct_assign() followed by a read-only
> remount.
>=20
> The filesystem is not corrupted in this scenario, so the right fix is
> at the source of the mismatch: reject descriptors with the DAT inode
> number in nilfs_ioctl_move_blocks() before a GC inode is created.=C2=A0
> The
> ioctl then fails with -EINVAL and the filesystem stays read-write.
>=20
> Verified on QEMU/x86_64 with the syzbot reproducer: the WARNING in
> nilfs_btree_assign() and the "invalid pointer" / "broken bmap"
> reports
> no longer appear; the ioctl fails with -EINVAL and the filesystem
> remains writable.
>=20
> Fixes: 7942b919f732 ("nilfs2: ioctl operations")
> Reported-by: syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dfe82ed06173461b15f1f
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Link:
> https://lore.kernel.org/r/bb26f069631097d144e728773069c3426e69c4ab.camel@=
dubeyko.com
> Signed-off-by: Shuai Liu <847807867@qq.com>
> ---
> =C2=A0fs/nilfs2/ioctl.c | 4 ++++
> =C2=A01 file changed, 4 insertions(+)
>=20
> diff --git a/fs/nilfs2/ioctl.c b/fs/nilfs2/ioctl.c
> index 2440d072d31c..361c32f92f12 100644
> --- a/fs/nilfs2/ioctl.c
> +++ b/fs/nilfs2/ioctl.c
> @@ -619,6 +619,10 @@ static int nilfs_ioctl_move_blocks(struct
> super_block *sb,
> =C2=A0	for (i =3D 0, vdesc =3D buf; i < nmembs; ) {
> =C2=A0		ino =3D vdesc->vd_ino;
> =C2=A0		cno =3D vdesc->vd_cno;
> +		if (unlikely(ino =3D=3D NILFS_DAT_INO)) {
> +			ret =3D -EINVAL;
> +			goto failed;
> +		}
> =C2=A0		inode =3D nilfs_iget_for_gc(sb, ino, cno);
> =C2=A0		if (IS_ERR(inode)) {
> =C2=A0			ret =3D PTR_ERR(inode);

I tested the patch in a KASAN/lockdep VM on top of 204d9a62039b:

  - syzbot reproducer, 120 seconds: no WARNING, no "broken bmap" and
    no "invalid pointer" reports. The ioctl fails with -EINVAL
    ("error -22 preparing GC: cannot read source blocks", 1343 times),
    and the file system stays read-write.
  - The same scenario as a timing sweep over 63 runs: only the
    -EINVAL messages, no warnings.
  - Garbage collection by nilfs_cleanerd on a filled volume works as
    before: the dirty segments went from 952 to 225, and the data
    is intact after a remount.

xfstests -g quick on nilfs2 fails 103 of 650 tests, and 102 without
the patch. The only difference is generic/465, which is flaky on my
setup and failed with other unrelated patches too. KASAN and lockdep
reported nothing.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
