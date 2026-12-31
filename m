Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746531;
	b=lgWbEAlave0qVGehNV4IDF1875XAwLewWMWjZyB3fsvMe5+HzUBL+NRdFf6+Kq/tOW0D
	 nGoMktbQfDIdec66RWXiVMFXdH88xBc3pUbHIkrcp1P3UX7/Hj4lSZ/67R2lRTOY23HxK
	 pVz7fyfPkObLS97o82ZiQF9aa+GQhIAdFLTshlhUFZhxv3shx3f3J9c6og6+xq9V9cIIA
	 GOUhEPazXRtrCmccMUgg+0R7SLLhfXzgywpEY8Hlyg6g60wprbLfPdvRd5bq69AgmtP98
	 n1kJ3Svv90ZXH7UiNZwKa39WrhRc9FOVjnXSINs1kbTpjczT5UlGvCfTFNtI8okJH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=2OpOG3ev8oamvAuPNSRd0DaLDSM9OimIk4UO/o4l/qs=;
	b=ir26WJv1zzJK6Sxdoh1n7izPMgsRXhV3FNQZG5pE+u4wUlnGsuIR6GxtFV6Mxtks3zty
	 yo5xmma+SEUozDporQjSFkvm6cRdWj8jFmVlYXuvUlYZxNYKVkUrcD8oADzlbcriktcA6
	 5dL8JP29W4eF7fTHEGxLSHxe842OjV5Vxzf3sxf3ZNlkdvx1/8paoSyhsShzAieDTgIBm
	 B9jnzQlhnZq1cQqBaZMKH+sChQ2DLIPy19vmegUXIdwg6EyQIcmdbWpM1ZXsJMDOT3RYw
	 FokB49ySmRq3Xpa9KfFGX9O0ZM4pxBCiWKgW2uf4s2qG6qSj5zPepdPy/V4UoNP7VDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mYX8HSOj;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4740A606A31F
	for <linux-nilfs@vger.kernel.org>; Thu, 31 Dec 2026 19:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4740A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mYX8HSOj
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-683842e70adso1490715d50.1
        for <linux-nilfs@vger.kernel.org>; Thu, 31 Dec 2026 11:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798746530; x=1799351330; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2OpOG3ev8oamvAuPNSRd0DaLDSM9OimIk4UO/o4l/qs=;
        b=mYX8HSOjRUaGA9XESd9l3BbBHaMDy0CJfTPT6CxFG6J5hJncUPT+hM0+4+omIvxFUt
         BIIbHguVO5VuX3zBF+DApMMay4P0RE8hKc/5wwbZZ+jSaQ3e5a2Mq2bwTlyNR4k0dajm
         HC/fxVGipW5CEhxeNUIr0Y25dSbM6V3NOXFFfQzKeuemAekdY0V+MGq8OnpK6H6XbphD
         l5lctIbEr0DaPz0WhjoI07bNjyHX0a7MkQOzn3zRooNVfvm4nqB36bb8XYdRi83TXbe6
         1SDBEBH9TIIn/mSMjHlkMTAmyRpbT7wtBkzQv0QMEOBmXgv8W11rvWQgi024nNAS2YA5
         MTeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746530; x=1799351330;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2OpOG3ev8oamvAuPNSRd0DaLDSM9OimIk4UO/o4l/qs=;
        b=K6NttFk8PHFG8uBHkGgw32o0y60NSe+OvcJoKCQ18Li6gu4CIqXrBmRFMl0h/J8pko
         xrS7kQPiJlfHWo9DKZNEgfGBVg3OKUPKPhIJkNy1aPxJl3l9Xnx6TQZmJyaMnz+f+1f8
         eW0BS2RJwBUYuzlZZZcq1NpuhZolO3t8tdtfGB3mSevM28fXos7WMXIKl595JsgSCOH6
         AlxC2hvBQPEhFD0SmxR2cHjaWIY9Z6PJwaQVhwCXiXh7b5CF3GjZs6Y7fX3/j9UT57/M
         4/qalhejg2QQ0tTc+chuOTY6zzsDboO15r2fGr558hteXcoyDK8jfpcTfOfx/tYRponr
         Nd+A==
X-Gm-Message-State: AB4q+uHUbdu4DkOHzP8bMmtkAy2ClATIOdM4mzobRQTuhkquSmqn9Ys7
	tySrMn/iR7VMPQgBVktexREm9CwJYyloptrj46EnpZDCNdUwx7Q0899kQgaFg24qm8At+sX+OTq
	Bq44d
X-Gm-Gg: AZFdTZeMmmc+7/CazWSy9z916EK4Thz0UFBrhEA+Jjw5753QZdysSIR4OQQECszR0Ej
	JjXc03Q5Mc7IXi1bYv2uyjhW3XOTWhFMv0+k8slf5AutqXjHZzTJyz5DXzfpvrPB0tZnEE0sJ/B
	+kQkCgrEQkp4RLhXitTQxo/ZPNp6eh/h6/rQh/KZOKqsXebUGy++IEtm+40WfPWDWhIrw49Qv+2
	TuiwTVGx7/vb58ksqGh0Fp5GljYy+wMUKBZ26xNWpCuC5nK58ieMi0j3Mi05lEiqFNNBIAQfMpA
	0L3LNVmUptTBHQM6GARF6H2jaDWkXjLFCHlSLa79GZZv6zw8lzPD27GZkrapus3sUTBb+VJloyM
	bYlN7pPIvMRJuc9BW8w7bc5N8MzwjhLPen4jG8eegwzSni8J2AD9jsS1IYVgdPa68xK3MHR67i6
	P6QtwMkTGpSmdtdvDRQikPVrEYtoE5cS7gU9/t3vx/QV0t9tKgOR8rLnJvV/InHWGJei3czOlQV
	9rLX51RatT+NCrxGHI1ALpCZYkPRXws6TKXVTxJlJ6eS1DUS36ewVQgvZFI5h1cQK2UL0Ca3nuu
	Mm5Ux8oNBshcxHd4VAMi7fPybWtyDLfnuOuvdJ3w8vupqPNbECa0FPBc74n5N2sxd1MBBoTMqbs
	Tl9ekYMcFaW5UAU3WbjiKp3o8Dw91I9OxAHKtLb3AIhEkDtfY9dYrR1Jb6He+kP5wXzwp9Xop9d
	KIul3J792m66PcwY+2LD3rpK11XU5RgdfSAh7lOg==
X-Received: by 2002:a05:690e:14c6:b0:681:f7a1:d482 with SMTP id 956f58d0204a3-68208cae68amr9679565d50.44.1798746530298;
        Thu, 31 Dec 2026 11:48:50 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:79ea:bdc:4c83:d1c3? ([2600:1700:6476:1430:79ea:bdc:4c83:d1c3])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681ee1bb648sm16087345d50.12.2026.12.31.11.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:48:49 -0800 (PST)
Message-ID: <6683deaf1b061038328ba82e474eacc0000f3fcc.camel@dubeyko.com>
Subject: Re: [PATCH] nilfs2: bound data-sync summary record counts
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Shawn Shao <shawnq1@163.com>, konishi.ryusuke@gmail.com
Cc: linux-nilfs@vger.kernel.org
Date: Thu, 31 Dec 2026 11:48:48 -0800
In-Reply-To: <20261231021432.1002284-1-shawnq1@163.com>
References: <20261231021432.1002284-1-shawnq1@163.com>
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

On Thu, 2026-12-31 at 02:14 +0000, Shawn Shao wrote:
> nilfs_validate_log() validates the total segment-summary size, but
> nilfs_scan_dsync_log() follows ss_nfinfo and the finfo block counts
> without
> checking that the corresponding finfo and binfo records fit within
> ss_sumbytes. Recovery can therefore interpret bytes outside the
> declared
> summary as records and build an unbounded recovery list.
>=20
> Track the summary bytes consumed by each finfo and its binfo records,
> and
> reject counts that exceed the remaining declared summary before
> reading
> those records. Initialize the buffer pointer for early error exits.
>=20
> Fixes: 0f3e1c7f23f8 ("nilfs2: recovery functions")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Tested: A CRC-valid malformed data-sync log exhausted memory and
> panicked
> the baseline QEMU guest during mount recovery. The patched kernel
> rejected
> the record with -EINVAL and mounted a valid control image, salvaging
> its
> data block. Both the summary CRC and full-log CRC were checked by the
> image
> builder before each run.
>=20
> Reproduction material:
> https://gist.github.com/shaos26/8bc4b26cd37e8d324d62f52bd4d38804
>=20
> =C2=A0fs/nilfs2/recovery.c | 24 +++++++++++++++++++++---
> =C2=A01 file changed, 21 insertions(+), 3 deletions(-)
>=20
> diff --git a/fs/nilfs2/recovery.c b/fs/nilfs2/recovery.c
> index f5e0d86abb0d4..4293a67ff2d16 100644
> --- a/fs/nilfs2/recovery.c
> +++ b/fs/nilfs2/recovery.c
> @@ -336,7 +336,7 @@ static void nilfs_skip_summary_info(struct
> the_nilfs *nilfs,
> =C2=A0 *
> =C2=A0 * Return: 0 on success, or one of the following negative error
> codes on
> =C2=A0 * failure:
> - * * %-EINVAL	- Invalid block counts in a file information entry.
> + * * %-EINVAL	- Invalid summary extents or file information block
> counts.
> =C2=A0 * * %-EIO	- I/O error.
> =C2=A0 * * %-ENOMEM	- Insufficient memory available.
> =C2=A0 */
> @@ -344,9 +344,9 @@ static int nilfs_scan_dsync_log(struct the_nilfs
> *nilfs, sector_t start_blocknr,
> =C2=A0				struct nilfs_segment_summary *sum,
> =C2=A0				struct list_head *head)
> =C2=A0{
> -	struct buffer_head *bh;
> +	struct buffer_head *bh =3D NULL;
> =C2=A0	unsigned int offset;
> -	u32 nfinfo, sumbytes;
> +	u32 nfinfo, sumbytes, summary_offset;
> =C2=A0	sector_t blocknr;
> =C2=A0	u64 ino;
> =C2=A0	int err =3D -EIO;
> @@ -356,6 +356,12 @@ static int nilfs_scan_dsync_log(struct the_nilfs
> *nilfs, sector_t start_blocknr,
> =C2=A0		return 0;
> =C2=A0
> =C2=A0	sumbytes =3D le32_to_cpu(sum->ss_sumbytes);
> +	summary_offset =3D le16_to_cpu(sum->ss_bytes);
> +	if (summary_offset > sumbytes ||
> +	=C2=A0=C2=A0=C2=A0 nfinfo > (sumbytes - summary_offset) / sizeof(struct
> nilfs_finfo)) {
> +		err =3D -EINVAL;
> +		goto out;
> +	}

This check assumes that all nfinfo finfo entries fit into the summary,
but it doesn't count the binfo entries between them. So it doesn't
guarantee that the next finfo fits after the binfo entries of the
previous one. And nothing checks it later in the loop (see below).

> =C2=A0	blocknr =3D start_blocknr + DIV_ROUND_UP(sumbytes, nilfs-
> >ns_blocksize);
> =C2=A0	bh =3D __bread(nilfs->ns_bdev, start_blocknr, nilfs-
> >ns_blocksize);
> =C2=A0	if (unlikely(!bh))
> @@ -370,6 +376,7 @@ static int nilfs_scan_dsync_log(struct the_nilfs
> *nilfs, sector_t start_blocknr,
> =C2=A0						sizeof(*finfo));
> =C2=A0		if (unlikely(!finfo))
> =C2=A0			goto out;
> +		summary_offset +=3D sizeof(*finfo);
> =C2=A0
> =C2=A0		ino =3D le64_to_cpu(finfo->fi_ino);
> =C2=A0		nblocks =3D le32_to_cpu(finfo->fi_nblocks);
> @@ -379,6 +386,17 @@ static int nilfs_scan_dsync_log(struct the_nilfs
> *nilfs, sector_t start_blocknr,
> =C2=A0			goto out;
> =C2=A0		}
> =C2=A0		nnodeblk =3D nblocks - ndatablk;
> +		if (ndatablk > (sumbytes - summary_offset) /
> +						=09
> sizeof(struct nilfs_binfo_v)) {
> +			err =3D -EINVAL;
> +			goto out;
> +		}

Here summary_offset can already be bigger than sumbytes. Then
(sumbytes - summary_offset) wraps around, because both are u32, and
this check passes for any ndatablk.

For example, take your image and set ss_sumbytes to 112 instead of
104. The initial check passes, because two finfo entries fit:
(112 - 64) / 24 =3D 2. The first finfo (64..88) and its single binfo
(88..104) pass too, and summary_offset becomes 104. The second finfo
is read at 104..128, so it ends beyond ss_sumbytes. Then summary_offset
becomes 128, (112 - 128) wraps to 4294967280, and fi_ndatablk =3D
1500000 is accepted.

I checked it in QEMU. With this image, the patched kernel behaves
exactly like the kernel without the patch. It builds the list of
1.5 million entries, and the mount fails after about 20 seconds with
-ESTALE. Your original image is rejected with -EINVAL, as expected.

I think the finfo entry has to be checked before it is read, like
the binfo entries:

                struct nilfs_finfo *finfo;

+               if (sumbytes - summary_offset < sizeof(*finfo)) {
+                       err =3D -EINVAL;
+                       goto out;
+               }
                finfo =3D nilfs_read_summary_info(nilfs, &bh, &offset,
                                                sizeof(*finfo));

With this check, summary_offset can never be bigger than sumbytes,
so none of the subtractions can wrap. Then the initial nfinfo check
isn't really needed: nfinfo is limited by the loop anyway, and
nilfs_validate_log() already guarantees that ss_bytes <=3D ss_sumbytes.
You could remove it, together with the bh =3D NULL initialization, and
simply start with summary_offset =3D offset.

With this change, both images are rejected with -EINVAL.

> +		summary_offset +=3D ndatablk * sizeof(struct
> nilfs_binfo_v);
> +		if (nnodeblk > (sumbytes - summary_offset) /
> sizeof(__le64)) {
> +			err =3D -EINVAL;
> +			goto out;
> +		}
> +		summary_offset +=3D nnodeblk * sizeof(__le64);
> =C2=A0
> =C2=A0		while (ndatablk-- > 0) {
> =C2=A0			struct nilfs_recovery_block *rb;

The summary_offset doesn't count the padding that the log writer leaves
at the end of each summary block, so it can be smaller than the real
position. But it is never bigger, so it can't reject a valid log. It
only means that up to a few bytes per summary block beyond ss_sumbytes
can still be read, which is harmless. I checked it with real data-sync
logs whose summaries span 5-8 blocks (1100-1900 data blocks): all of
them were recovered and the data was correct in 5 of 5 runs.

I tested in a KASAN/lockdep VM on top of 204d9a62039b, with images
built by your script (CRCs recomputed and checked):

                       control       your image     ss_sumbytes =3D 112
  without the patch    salvaged      -ESTALE, 20 s  -ESTALE, 20 s
  with the patch       salvaged      -EINVAL        -ESTALE, 20 s
  patch + check above  salvaged      -EINVAL        -EINVAL

The VM has 8 GB of memory, so the list of 1.5 million entries doesn't
cause OOM there, but the mount takes 20 seconds instead of 0.1.

xfstests -g quick on nilfs2 with the patch and the check above fails
103 of 650 tests, and 102 without the patch. The only difference is
generic/465, which is flaky on my setup and failed with other
unrelated patches too. KASAN and lockdep reported nothing.

For my taste, these checks require the dedicated helpers that could
check validity of metadata structure. It could hide the checks from the
core logic of the method, from my point of view. Otherwise, the method
will grow and the logic could become not clear.

Could you please send v2 with the additional check?

Thanks,
Slava.
