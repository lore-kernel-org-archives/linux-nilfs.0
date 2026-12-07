Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668232;
	b=jJc3gSxf84s52WS7PNd4M9gQPd14cwat6tUcjVXWdmZ8pzGqX70Uqum/0UB9qFgmGSOC
	 8oMl8Cmr6Jpcxa7Moosrqdb1F97VRZFVWUhYp3Gg67xJZQ7ZguqAuurGG+y32F0MBRDGr
	 9BcPHiXxGVuoq/sFD5VlBy0TvKMzgL3nOPogvIl1jG2bw1+/oJtCdf1RexR2IukREJ658
	 EV+JyjTPl54KqWFcBtzzL0Ceo/xyCFBWJiKPOiBiBzUw5XAEaoE3DGljiqeDdv4lo5eM7
	 9e/mjK3B6m0oFwX6GsPU1WA/cttuyp8RMgiotIIRuffXGvctIrBwU0Nf9PFIgHdaphw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
	b=o3ryxq4cBHjrKIEkbPtT6XdAsT/Vp3LMjvKxoastLeNd8IAZVLcjwtmk2hu5EUuuf/Zl
	 c0CCZK+vqgQOPggdU9S/XBOVb/BPLAmwGnPgRCN1P08d+O5zITWC1Sjr9ccuJxN5R19cF
	 aI32abjFten29Crt/zrjjlAQEOljFxSswedbSm3YDywyc8bOHfFuIDhmhjt/4UmcTHiWm
	 olg9S22WRHls7Z+1Vux7eEjyqFEN2NRqeLJMj1Aej9NS+E29dvRd6wR5f/0IIlp8Vk8Ia
	 X3jqm+MvfRJzTfVMF6Vk8Z0t+zgZ3SZ4h9YNCCVU6LwQJVCbP3+k7MzYqMCVIX7TEyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaYfDQGQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7B4606A32F
	for <linux-nilfs@vger.kernel.org>; Mon,  7 Dec 2026 18:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaYfDQGQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2550630f8f.2
        for <linux-nilfs@vger.kernel.org>; Mon, 07 Dec 2026 10:30:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668230; cv=none;
        d=google.com; s=arc-20260327;
        b=DHcuZbFMRAPlpOBIHyLInC3ZICFenbq09VVbGWrtvKImpaSiP6kSLF/DdUxQu5nTKs
         1kHF9/tZO4Hlf7GQj869+7kgIiVA+CGw8CS5zjjxdJCzP/ULDza2SUcnthRWkYz77VQC
         UsZ4KWO1zeBLu95dB6kiTfxBXyhPlBHxLCTS5X52xvpPIHkURgdXweDXE8HanCqgHBO4
         634Hs59794Y29Xu0gFiIDjG5fdRg/8I4J1p8xBc/KSxlWVxDy/ppe03+ZrGqvYHnu0jm
         XOMTrOaSWUK6SyN5xB3fg4MhSjTuEDmhlIFO8HXWn+Kze8hoVKp0jEm/P3WFWnJ/rkpT
         OMNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
        fh=B47DPyOGCPPEv0ttWf+rUmlEZnlbFvWskkbE8fqPUbk=;
        b=f7SyxJRr851JkNDGbJYMe2oobs0OzCAwakb72gGOSN6QLkN+fRH/XEcGVPJqB9334h
         Hr/u1MdUVNTwRx8VioJA9CN4yjM923SHQaL3mJQGVRk08zbSYkvuHu79C8vcilvK4CnF
         UfqEBwvxlqqUi3EDJYXKGB9xbfUmu4fCxqddu2QBaYtbX7bvYXPgvyZ4jyOqC3L3dy/K
         hndvrQQXdQ/h1s0YWDpsaegEFckbJTJTXL2DrruQBiIxIQ50qvT7E+PBqbHJGXkgmO30
         gL4eOUB63gcEFZA8pDCQdKuqcJ2bf+le2idHMSJRrQ/smz4b4P2j2GLovjCwwlmUtGXh
         ig7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668230; x=1797273030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
        b=LaYfDQGQ3ZX+BQ3JWwW6ZN3DNkaam7ve6IiWvPtEWq8JeCnk0bBTGMOnzgKNnnTMUJ
         iBTLeVxSE1n7RTBshPtcdlKxMuSbQZhqMBW0CsCBa3xaJ9Q6OAjd5QS/9G309sewCsVI
         Cylt235Y9AW32gqBZ/pUR2V0jDZ1U1qWRR3xUjI9RWMRkVLbvZv7xjAOTYMPzArJ0V1H
         SOxzBtBySI5H2pj/jhF9wM3R0hoBAmmMUnt0DlQHazKunIdX7Wp9130BiR9R/226A3l6
         lndNmxR6gC1mzwcDDK6YstblFzxx3nDp4s5OYk9oBl7iyynHEpb1Qmd7nQlMcW3LwVQ2
         wdtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668230; x=1797273030;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
        b=c6/SqLc/pUQ1rQZZm4hiFyHcrGNdW6U7KTSHUdr2cKzBi/1nxSGwm2+JWL0YBg7ZFl
         73m4rPJ3J8wqX8axFqF464dEIIj5rqadZqnl8f3I3w+bOMPCbPYf5uE+Yspy0PnHVIUW
         ARfxm/NGa4/25PMv+/pgJyvtFaPPnIoLWdtTr5XgHNTvLmuTCEEgLSysHQ1Kad+HmH6u
         LI1q280pPXTxCFJHyok3IOofCGelQsJ87zfLTHCnqA/r9tMytC2OwgQsrXKRfV5JwcvP
         n6I46z1YWyKGNfB3AVr+3IlN9ffwndpBNyLTCvQxxvmm0uVesxBZo7ot25Km6pispxB7
         +B3A==
X-Gm-Message-State: AB4q+uHmx5fKCvRdIcodI+waqcDCNM9R81dNADk00Lr1wen9J86aBov3
	hmhOd0rTkDdpyA4CyFyz5wCYg9s2IgWu/OM2oWnOS55d1UgesGY864L5g2AIPkteBhinrFFjMPo
	/dwe2hMV2K0AsfO/0af4/cBM+IFVzzRPzjJgVawA=
X-Gm-Gg: AZFdTZe3bwiWUsuLEvSUgUJYKWxEwWEHOIgrtHfbvmzpIy9FFJAgKuZMCBTOXCqG6nQ
	aUx5O1iWEEGiJQ/WWR+DDmsio6mjLeSgrVXjzSD6EdD1TkG21k8ZD4Xc1tTYRwFif3SPCjn6K8w
	li6jMdkpDZPyOPkghipOtBtpGaLykU09APt/6M8V1iRV3mCTxA1cQHYNfgV+e37RgQJ9lw5aBLm
	Qv7SNwSNMs6KSEZF/37g/GzqO15Na6i95tNYJbg97I2wbOD9ZCAOrdKodwDNi7CzZctH3HwTKWq
	x1cvCQlKeXTj1B7GUl15LM4N9KS1JPW89IcABpAPsMmW3/ZL/PwLhFPX0tSK8o9nPgioroYLuBi
	C5kd+9tJrT1h7Pg1AJFL9eusMZEY33d79fZnHSg==
X-Received: by 2002:a05:6000:184f:b0:48d:f470:6b3e with SMTP id
 ffacd0b85a97d-4d1e8dbd2efmr21979949f8f.13.1796668230221; Mon, 07 Dec 2026
 10:30:30 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207155107.3474802-1-x-professor@outlook.com>
In-Reply-To: <20261207155107.3474802-1-x-professor@outlook.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Tue, 8 Dec 2026 03:30:12 +0900
X-Gm-Features: Aa3M54rO4VhzPj2CZ3KDiI8kAo4_jP_msJKiMPDhZLACc0Wmds_BuV3HmP1EQC8
Message-ID: <CAKFNMonCdOH9fPHEQZK1BbDLMcrJ_knecnOG0EyB2=7zZ9adwg@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: wait for sysfs kobject release before freeing containers
To: Yingjie Wang <x-professor@outlook.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: "linux-nilfs@vger.kernel.org" <linux-nilfs@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:51=E2=80=AFAM Yingjie Wang wrote:
>
> nilfs_sysfs_delete_device_group() drops the five per-device sysfs
> subgroups and the device kobject with kobject_put() and immediately frees
> nilfs->ns_dev_subgroups, after which nilfs_put_super() frees the_nilfs
> via destroy_nilfs().  kobject_put() does not guarantee that the
> kobject's release callback has finished before returning: with
> CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_cleanup() is deferred via a
> delayed_work embedded in the kobject, and the release callbacks
> (nilfs_*_attr_release() -> complete()) write to completion structures
> embedded in the containers being freed.
>
> As a result, unmounting a nilfs2 filesystem with
> CONFIG_DEBUG_KOBJECT_RELEASE=3Dy triggers a slab-use-after-free when the
> embedded timers or release callbacks fire after the containers are freed:
>
>   BUG: KASAN: slab-use-after-free in __run_timers+0xae4/0xb10
>   Write of size 8 at addr ffff888104ae5590 by task swapper/0/0
>   ...
>   Allocated by task 83:
>    nilfs_sysfs_create_device_group+0x7f/0x830
>    load_nilfs+0x74a/0x1310
>    nilfs_get_tree+0x7b8/0xf80
>   Freed by task 86:
>    kfree+0x160/0x5c0
>    nilfs_put_super+0x8b/0x1b0
>    generic_shutdown_super+0x168/0x4b0
>
> The same race exists in the creation error paths: a failed
> nilfs_sysfs_create_*_group() calls kobject_put() and returns, after which
> cleanup_dev_kobject calls kobject_put(&nilfs->ns_dev_kobj) and
> immediately frees nilfs->ns_dev_subgroups.
>
> Wait for the corresponding completion after each kobject_put() before
> freeing the containing structure, matching commit 2cb947450e0e ("nilfs2:
> fix checkpoint root lifetime on sysfs errors"), which added the same
> waits to the snapshot kobject helpers.
>
> Fixes: dd70edbde262 ("nilfs2: integrate sysfs support into driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>
> ---
>  fs/nilfs2/sysfs.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/nilfs2/sysfs.c b/fs/nilfs2/sysfs.c
> index 5bb74a45ad..50876541bd 100644
> --- a/fs/nilfs2/sysfs.c
> +++ b/fs/nilfs2/sysfs.c
> @@ -78,13 +78,17 @@ static int nilfs_sysfs_create_##name##_group(struct t=
he_nilfs *nilfs) \
>         init_completion(kobj_unregister); \
>         err =3D kobject_init_and_add(kobj, &nilfs_##name##_ktype, parent,=
 \
>                                     #name); \
> -       if (err) \
> +       if (err) { \
>                 kobject_put(kobj); \
> +               wait_for_completion(kobj_unregister); \
> +       } \
>         return err; \
>  } \
>  static void nilfs_sysfs_delete_##name##_group(struct the_nilfs *nilfs) \
>  { \
>         kobject_put(&nilfs->ns_##parent_name##_subgroups->sg_##name##_kob=
j); \
> +       wait_for_completion(&nilfs->ns_##parent_name##_subgroups-> \
> +                           sg_##name##_kobj_unregister); \
>  }
>
>  /***********************************************************************=
*
> @@ -1055,6 +1059,7 @@ int nilfs_sysfs_create_device_group(struct super_bl=
ock *sb)
>
>  cleanup_dev_kobject:
>         kobject_put(&nilfs->ns_dev_kobj);
> +       wait_for_completion(&nilfs->ns_dev_kobj_unregister);
>         kfree(nilfs->ns_dev_subgroups);
>
>  failed_create_device_group:
> @@ -1070,6 +1075,7 @@ void nilfs_sysfs_delete_device_group(struct the_nil=
fs *nilfs)
>         nilfs_sysfs_delete_segctor_group(nilfs);
>         kobject_del(&nilfs->ns_dev_kobj);
>         kobject_put(&nilfs->ns_dev_kobj);
> +       wait_for_completion(&nilfs->ns_dev_kobj_unregister);
>         kfree(nilfs->ns_dev_subgroups);
>  }
>
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>

Hi Yingjie,

Thank you for the patch.  The changes look good to me.

One note for future submissions: running scripts/checkpatch.pl on the
patch reported corruption errors (such as "ERROR: patch seems to be
corrupt (line wrapped?)").  To isolate the cause, I checked the raw
message at
https://lore.kernel.org/all/20261207155107.3474802-1-x-professor@outlook.co=
m/raw
and found that the submitted message has broken quoted-printable
encoding (with literal "=3D0A=3D" and "=3D3D" sequences and line wraps,
likely related to sending via outlook.com).  Please be careful to avoid
encoding corruption in future submissions (for example, by sending via
git send-email).

Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>

Hi Viacheslav,

Could you please apply this patch directly to your nilfs2 tree?
Note that while "git am" reconstructed a clean commit in my environment,
the submitted message encoding is broken as noted above, so please be
careful when applying it.

Thanks,
Ryusuke Konishi
