Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796489723;
	b=PDVF1CEf8uAKnda98pCwS5t29Gr0Imj798HaiXtmX2vKT8ovrDumQWLR56q3vQEudmDX
	 XBe6ADRpJd8FnOa4+hoVluBnMKhR6bbgVdQxl3Ekdhfwkz6FPCxqGrGY0tUXGmOupYSNK
	 8RU3Hw0bhMvXcFt7MlsveEK81rjSteArxs0uqwsrmvP/b4cGV5aDWj844st7z2vqidff8
	 X9m+Z/vykshJUhfaiY46Uk+4MyznKgqRr/Pb5Egj2FPw5ZyO/TW2Z20hW4HOLsfS2j7fh
	 NZrGDAPDohlAWkHu9qQWktvuwED/MPt2M8E0p1pKlINbHDYHR31p95gld4WKKE7zQGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qxPlr0QI4XNOoQjeK9gSf6QtbPmiRmEbYM/FpILRbeg=;
	b=YRLrDkqx0Zf9hp970I8k3BbhPO1d4f0M1fjMzJZgkot07GueAlAU+yWSVF7Kbw5gWytv
	 kKYy+QGgWH3W5PZgnPsDlBXAO0eQ2DsJJp+xiVjqEYUU4pO2Qiokxob+Q9VwaykCg7hIx
	 ooDto1cVDkNadEgBHFvCXAxg7UkBw4uRdfA0HTn+zxZUZMs+OFOrZjLBnlkYY1HhTuBSK
	 1wcHy66ezSZ0pDYRA0NEoy0NyYdNULQJzhOmKXzklFBxsnuZZ4HtijPjv5QLxa6CMlvJX
	 FzuRltBPUqdprCPZFof6S+3anrbQgNMQQFHi14zzOVstxQSNeKZ1butsqx1AcrFGHHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJysSvA4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D82606A31F
	for <linux-nilfs@vger.kernel.org>; Sat,  5 Dec 2026 16:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJysSvA4
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so1329048f8f.1
        for <linux-nilfs@vger.kernel.org>; Sat, 05 Dec 2026 08:55:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796489721; cv=none;
        d=google.com; s=arc-20260327;
        b=ljoF4BOiS0sCMehydL6W+b5JfFjOFxLOjf+j3bWZpkQHsMEyrNAwGuhYWG8cy+QB36
         1vkRBftd5iW7l8XvPo7TjqTkIA3ulMMPqnlz3POTDxnNEQpYv0ZzSAkpsYmm5QJo3QEj
         mPXHrm/GMGOUuNTqe0Z+COwaLijaCiF8Qjzsk71sADukcm+iL/faRvAXwlSjkxJhFew3
         TD0Sd/UV5paSomJe0djf/dL6fbvEc4DfQIRdTiheLicsuMm0mfIbrCfHbV04xKb/EjWl
         xaywhP2F41GEXN31jxKx0NCreMjvIRnNs+V4lZzf2gIrQZTieSIfl1dgI414ZDAVEOQg
         SGNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qxPlr0QI4XNOoQjeK9gSf6QtbPmiRmEbYM/FpILRbeg=;
        fh=5H3hdsIizdUALKoJpeVlHKyfDrr7iuq/evolfE+RMX0=;
        b=EUTRE1V8OcGOITjFwicmGEblqAEZArhTGrRQNVYrLgflA/aZzDOBWZDilOoafE76j7
         R9sTxg6fUX6s+9UXzacWUEkxoSWT4V3Ax0bbUlHiwJGhaa7h+HPDRVJqoXUSPtbVaNVx
         Q86I7uIAPiF/POmoaJz/4w0aT6ZnmdgXg0rNwZEzq0+lYRObtYiS2Lb9jNUKe1mzHc9N
         yEy+lbLVmnSgUFRx7IHthjEUgVkdhiqI8PbcmEEom0q88Ee8/cffF5a5Jup0LHT083jl
         nSHkZ0WUkyp7qi7Z14APgJLjnH85NzC2sYqBPkJUO2jzAzah089nmWjbjmC2pYgDVyYN
         sspg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489721; x=1797094521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qxPlr0QI4XNOoQjeK9gSf6QtbPmiRmEbYM/FpILRbeg=;
        b=zJysSvA4NoITitMhhfBDcvb0P+5JJKtNcznwljljqYnWfnpMlzZq0Wt8/Q5SPG7GzC
         w3X7gCMC1m2ieKGgDgZ7antXy5ZbRP8E6JR7DJy+nyX5aaRJwwyrkrJnBAbjEDACr25G
         o+7hUti2TkvR0HMKtMl65TIcR2MgEovBWE/axTM0SwQIjM842/7AjoKpfobZVIFhBzrQ
         qBKw6TEiPSnTPcxThQQ9hcdYGGnSvNTJ7rtpvFsiMrNGkB9dFZBxpAoZbqS0c8h3hCK0
         Uzz+hUcZiuQ+G8WTcSDRCkOMQ3mBpdRT5pPmn7cZQQDiIcW3JRsaKpZaDNgexaNVJV7b
         KBgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489721; x=1797094521;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxPlr0QI4XNOoQjeK9gSf6QtbPmiRmEbYM/FpILRbeg=;
        b=Rsj4e3q5fa0UYXmAaNVvWSaWTFk5JhZaB4P23tuUq4MXCf0shLFW3WjGEyTJA6H+pn
         OTVl1pKzphRpz+vsRRbmsglla8pfX2oDlhSmuDDsLqCU4oh+yxPnsW5BbCfbIhxTna4Y
         sAEsF/xukqwD3O0Nlbf2NHjKXXKcoPsNY2FLzWqDysQiiYwx7wmHxbCan0I2LphzXvys
         8FdQCXFnVQJKKQZwV0CGSLaP9xKKTBbgNx5+oppUFGOnlEegYsZmvlFyoyT2FAsSJs8K
         sMOX6pi3fftC4GXgemOvVOu1jeXODrdR2YJDQN2JHJSdUqzkeBB6OM3Z9u3nPdmOHyC8
         D2EQ==
X-Forwarded-Encrypted: i=1; AL+hErHa0dcGB87mqKUMoiLTkZOun3rK+hnpWix+aKly1XtSAyYdjxdNTDPqzIP/2kKjdBDTfDoUdKhHw7GUAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtCg8XNtfgwNGtkjmF4J2isfP3aC7x88wDXEoeuwjS9iKa5dKR
	IL+KYLkuOO1crU6iwfeXxoebnWJ/ZliddxVkQG/j+9yrjUVq2hu/8/lGbWPNRDtjj+Z+UMpXxTN
	CwJ+yFa74u5vpk3aZDCTJbNTqUjsu7rk=
X-Gm-Gg: AZFdTZfOQ2fyJearborR2vfQubaAZ9nBDpdbshXKoVNFn1tKHJegSUuZBYYCskp9AnE
	Te3h1ETH7MXzmIPI4Ed8YMtQ6zgrxi2ydBM1KEvsWB4Q4CMtbsvgayCRFQvs2T8X9a3wBy7JQ4v
	SYYuM03IbkSYUH1FLBPwglbramIfuNQgitFr992oHZEXMg8aI2DWkBTKJviwwtdpLH40cadEZ+D
	utex1czILPPu2OVAs8Vg9ixCRzlwOOW4H3/Fzd/irq+vCN/gL1akNSVfbrd3oxOxua4DBbxd3Gc
	tu8ijN+LxhJizF2uPnRiO62ni/36Z8YrbLxRv88AUMKMA+2NiV+aoSECNk3uYlq0He1P2u7iAV4
	al9vgfbQYIm5XBUZjaMHZWMOc1t/HlBbzcuJIDg==
X-Received: by 2002:a05:6000:40c7:b0:4d3:8d53:3309 with SMTP id
 ffacd0b85a97d-4d38d5333eamr7865515f8f.31.1796489721279; Sat, 05 Dec 2026
 08:55:21 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205032840.96219-1-evanfengff@gmail.com>
In-Reply-To: <20261205032840.96219-1-evanfengff@gmail.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Sun, 6 Dec 2026 01:55:03 +0900
X-Gm-Features: Aa3M54qJMLGlmhukVMlpCst-J5ZyHSCqfU1tbaQ5w8QVril47wZ6WL6nZ7rZSF8
Message-ID: <CAKFNMonUvNxL1x+ESDAk4j9J5hH7QQC3eni4gvbhP-E+yZvQTw@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: keep the current mount options on remount
To: Yifan Feng <evanfengff@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Eric Sandeen <sandeen@redhat.com>, linux-nilfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:28=E2=80=AFPM Yifan Feng wrote:
>
> nilfs_init_fs_context() fills every new context with the default
> options, and nilfs_reconfigure() installs them as they are.  So a
> remount that does not repeat nobarrier, errors=3D, order=3Dstrict and
> discard resets them:
>
>   # mount -t nilfs2 -o nobarrier,discard /dev/vda /mnt
>   # findmnt -no OPTIONS /mnt
>   rw,relatime,nobarrier,discard
>   # mount -o remount,noatime /dev/vda /mnt
>   # findmnt -no OPTIONS /mnt
>   rw,noatime
>
> mount(8) hides this when it is given the mount point only, because it
> then passes the current options again.  Before the conversion to the
> mount API a remount changed only the options that it named.
>
> For a remount, start from the options in use.
>
> Fixes: 36defdd9d7c6 ("nilfs2: convert to use the new mount API")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
> On the for-next branch of nilfs2.git. Tested in QEMU with mount(2), mount=
(8) and fspick()/fsconfig(); with nobarrier the flush requests were counted=
 before and after each remount.
> Found and written with the help of an AI coding assistant.
>
>  fs/nilfs2/super.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/nilfs2/super.c b/fs/nilfs2/super.c
> index ddad1e4f55ce..a4e17d6ee8d7 100644
> --- a/fs/nilfs2/super.c
> +++ b/fs/nilfs2/super.c
> @@ -1286,12 +1286,18 @@ static const struct fs_context_operations nilfs_c=
ontext_ops =3D {
>  static int nilfs_init_fs_context(struct fs_context *fc)
>  {
>         struct nilfs_fs_context *ctx;
> +       struct the_nilfs *nilfs;
>
>         ctx =3D kzalloc_obj(*ctx);
>         if (!ctx)
>                 return -ENOMEM;
>
> -       ctx->ns_mount_opt =3D NILFS_MOUNT_ERRORS_RO | NILFS_MOUNT_BARRIER=
;
> +       if (fc->purpose =3D=3D FS_CONTEXT_FOR_RECONFIGURE) {
> +               nilfs =3D fc->root->d_sb->s_fs_info;
> +               ctx->ns_mount_opt =3D nilfs->ns_mount_opt;
> +       } else {
> +               ctx->ns_mount_opt =3D NILFS_MOUNT_ERRORS_RO | NILFS_MOUNT=
_BARRIER;
> +       }
>         fc->fs_private =3D ctx;
>         fc->ops =3D &nilfs_context_ops;
>
>
> base-commit: 499a46e4a0f0ff642d5fe2a53bb04a0de64cfe74
> --
> 2.39.3 (Apple Git-146)
>

Hi Yifan,

Thank you for catching this regression and sending the fix!  It was a
bit surprising to realize that this behavior had been broken since the
mount API conversion.

I also ran tests across several kernel versions to see what was
happening, and confirmed both the regression after the mount API
conversion and that this patch restores the original mount option
behavior on remount.

Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>

Viacheslav, could you please apply this patch directly to your tree
with Cc: stable@vger.kernel.org added?

Thanks,
Ryusuke Konishi
