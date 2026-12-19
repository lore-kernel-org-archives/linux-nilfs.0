Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797704804;
	b=OoGVIA6fHKVUKAGOWFJShRukMddcNPzz16feMNpbDcnAv/9iQWDxH+em5Cw6rg89ryF9
	 R/KNLMgd7Z+c6oWXQwhsZEhhiah4jk1iKAi/WNFEUQqEIgCX6uBMtJlqGm7OqbIFOCGAZ
	 ObehBhhVmzoBO6eFpPqPpDxyp8IFQrZSnuxGIF1KWhSmgrZOeEWxQrVDgpWTNJNJs+Mtg
	 0QQyKjf0VxtrEeIUV5MVfKfo9qyczwJm8k/AlkMZk47F6q98IPjNaLoAmZCUqlnRA++gR
	 Ghx+V56gCM+RCm4HxiDI1OdSjBO+2R9dowfE+XA2TMKGtOkz5Ni8/7bxmJuR2zivWLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fOvbN2OHc1DtCvXfSbN2k1z4l2Yp3Jw95rvSMYz/tbA=;
	b=Wxz8CvHCtXUdzbOy+e7TGb+f7I7q+CfkDHc4dI7ZXmo3tMBQEZQtvCEOrqXfUXTaoZsj
	 6/9FeeU/bz45/iZ7yfiFCAh9Iguny5dKdUclI1Xg5DRZ6fkPW45yH/h4hhDiCcpl0NRxC
	 h7mQajbQbd/LXZAYG+p4E0pnyMqZIMA5TFhnia4EP4llLO6JUW/UOlbscnMaSDjThWccK
	 qF52u/0sWDpTZqRnAA4b0MMEWXs+Bm8nMvFgLw7roM8ztvQIQg60/JHLZzaPFfF7pblXa
	 jl/7jbE6J+Kuyw7VUZ7C7eBUFiWoAbB23SPliQAobSsdDPi9hrHaOw+QE/q6HMVqQ+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JVwur/I4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09006606A333
	for <linux-nilfs@vger.kernel.org>; Sat, 19 Dec 2026 18:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09006606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVwur/I4
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso2290857f8f.1
        for <linux-nilfs@vger.kernel.org>; Sat, 19 Dec 2026 10:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797704802; cv=none;
        d=google.com; s=arc-20260327;
        b=KGM3kJLLcKoGNttG0QX97hLBLxYtLTDDGbiUef9fiTSqiPS1A/WssFFhODNo3Gl4jF
         r6V2gn+03jTTaK+pQ5huOf5NLwe62PSDU3675t7xC8DVSHchpmKWFNBv++QaXj5093dc
         YZCTdOHW5+tlIcQEK/yco5tQMMONkwiUzhjrqwloacmHQHnrPghuFGTj+z3D5qavb0MW
         U3lrsTIfgISkHQNPkcGCHRjCM/i7TCgywzLNkxtop3SRM/f+ABYWErHJxwGKXMOkseUL
         6B+nHk0LkYU/EZCnXpL5h/+GrW8FzUwLHX1CFKYV3MiQBkx5fjyZznb2JX8cYDnfGkH+
         VqFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fOvbN2OHc1DtCvXfSbN2k1z4l2Yp3Jw95rvSMYz/tbA=;
        fh=FPPdQ3gi+aKI5c3gYOzXd3IqjDu+LWwOCd7TFeknsTQ=;
        b=opcrV7oOVm13w6LjSrpMtqrjk0v8cC+UDrwnm2rgMd3p0pxy7GLB9Qug/PBF94y349
         1UrWnEPuLzWNt2yJjPSxHS/Gd0ilGNhPwo0uh9E5xOQPjPzkZSrFCwJAEjQV7nXwA2b7
         OgGMsnOT3WToTpcRhI41HxW+YbkxrO+3oJS/y01ak0AYxEK1nA4jv4Nb/U3SVXLnm9Kz
         QL173/Ay5bb90d35kJUosevdp8GWkShBLEdGYlG0od49fsvmDgQYfMC7enqYWbTCWpTE
         iNe/n0/dy18hXCG5WDUG/6gJLBV/ik9rWX/XjKtBc3akh+fcURZtAODHzgzpa7UsW1CJ
         D0Vg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704802; x=1798309602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fOvbN2OHc1DtCvXfSbN2k1z4l2Yp3Jw95rvSMYz/tbA=;
        b=JVwur/I48ObcZM1s5l5kqOPnyTWhnZ8x2r3UZlZjHeVoSHotZ/qgiPt0gsQw8o5Fe4
         EHEu1/xN+TWoYtKtPrNofC9Dv/gUYk3Zt55RLonb8letWxF+BLmZJ9Q0SAGb/SumO4OO
         AUYcZAeFTBAuiZhNduCix8CNkHrcv9V5S/4InyP6lljZDxKPMkfUObONula0q/vhURFl
         UlqGSt/QGwNtXuGDZ1AjBWWkvT/2rDhdWSaQPR1g/OJoI3ckOTzKCPoklgXMekaAktMT
         Co1MMUdSQDqnZoJXfocmWmRagEYzg9iFzvRkq2nvYOmDDqtMa0vnWnRiksbxfJdmuZzI
         6lNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704802; x=1798309602;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fOvbN2OHc1DtCvXfSbN2k1z4l2Yp3Jw95rvSMYz/tbA=;
        b=TkAUYJ2bEvOaa6tfbTEpPUmivob3i50gvv40me+uCCAxTSCnrQ+BjNqjuGqOlRyzW2
         5eKEqHCqME4Btn3pcfdfAkdgwNpxPOSvCGbH5ZRaJkO7azc6+WXk5/74jQGl6OUSTPZm
         vXFQe+/CydDwKfkxdiWPi1zk+5C4ER9RXX13XzQBqUCOyWmAmgrGBHlTKJ7+1YROhGIt
         qZ09I0FW+Cjwftw13Emsnyx/NppTWMmRCC2r3dnZcCMj+elqTEr/2KQzWLdJOWa7EfQP
         TN7qsL5zzQ+1a9Ur5ws1CvAk4pDlGZ2pJj2dqdEjyU6l5kUr1wCMO7OMaU5gcqYFAAOg
         6Y8A==
X-Forwarded-Encrypted: i=1; AL+hErGvNZgw61hmsX3Omy3lW48ekmsxBIQ/Gr9+vth/O9esrkbQ4VvDd+/QiAT3D0wCHRw2/7rkdQZOVb+fyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEaSzxXAwlLIg9r2vKXRqa9siSaL20osJUYqUlAy3fe1HyK+shz
	a2GpPrvZqz1yKTF74EYXdPjIBQLMsoDQuWwWnca0hfEZQGrK0BMCsSgt/L9jDum9alLINiwuQkV
	jhs44H1S80OTIbhXVctGVI4TFrY23r2E=
X-Gm-Gg: AZFdTZeDxip3vecH1JYtshJjkuQQ74db8tXp/91OYpLgtcQbQLOfpPsKX0N+z72WEoq
	5b9op89XKiUiCEFWJ8DjkNHiCw5U5eIts4Q3GDH1h1bEQff1fbVAAaA9uTeKPNl6ylJrVSIKjcJ
	9Xk8DoZtUfVAm492MKsiC5zslzqN5pJSfq6AegDNPOSC8hoaArOshp9neKBsmPlQyriSRY5p1qW
	8yUF8cvBSHvrhbExeJU0NlYIqxe4fNGKiSHDh3c1ogAYtuQaUPvBz70OoyLVP7e0wQyfRvoiI1z
	7mtfthKBYMLk686RZUm+eOj76pTlnFp15Qu74a9ydpgkVUMcTfht7/NuviZ9JOFFsMnapn9Fl/k
	X4i/ZkOk8HYRnoRgjT0WF2Vp316aRHkQ0IY0KeZncdl+IYy3Pku8FKLYFQLIus3lV+wMFn2DnjO
	w9OSOe
X-Received: by 2002:a05:6000:4a0a:b0:4b7:66fb:b098 with SMTP id
 ffacd0b85a97d-4eee1134d73mr4604447f8f.20.1797704802017; Sat, 19 Dec 2026
 10:26:42 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9CED57E9BA8BEFB1+20261219120443.3858401-1-huk23@m.fudan.edu.cn>
In-Reply-To: <9CED57E9BA8BEFB1+20261219120443.3858401-1-huk23@m.fudan.edu.cn>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Sun, 20 Dec 2026 03:26:22 +0900
X-Gm-Features: Aa3M54pwCGyeVPLjE07HoZfpR50yGeEcqJJ4dYLjD2TTkqrWRgni4ptO2lSO5l4
Message-ID: <CAKFNMo=r0o9yFUi6V_J_vBKvkFiZf4WTSJ2zKsoA40zSu2=WHg@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: fix use-after-free of nilfs_root on non-root inodes
To: Kun Hu <huk23@m.fudan.edu.cn>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, linux-nilfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kun Hu,

On Sat, Dec 19, 2026 at 9:05=E2=80=AFPM Kun Hu wrote:
>
> Currently, only the root inode (NILFS_ROOT_INO) acquires a reference on
> struct nilfs_root in nilfs_iget_set() and drops it in nilfs_clear_inode()=
.
> Non-root inodes store the pointer in NILFS_I(inode)->i_root without
> holding a reference, assuming that their dentry ancestry keeps
> NILFS_ROOT_INO pinned.
>
> This assumption breaks when a non-root snapshot inode is obtained via fil=
e
> handle lookup (open_by_handle_at() -> nilfs_get_dentry() ->
> d_obtain_alias()), which creates a disconnected dentry not anchored to th=
e
> snapshot's root dentry, or when memory pressure evicts NILFS_ROOT_INO
> before other cached inodes of the same snapshot.  Once NILFS_ROOT_INO is
> evicted, nilfs_put_root() frees struct nilfs_root while live non-root
> inodes still carry a dangling i_root pointer.  Subsequent operations that
> dereference i_root, such as nilfs_permission(), trigger a
> slab-use-after-free.
>
> Fix this by having every inode with a non-NULL i_root hold a reference on
> struct nilfs_root, except NILFS_IFILE_INO (and its associated btree node
> cache inode) to avoid a reference cycle with nilfs_put_root() calling
> iput(root->ifile):
>
> - Initialize ii->i_root to NULL in nilfs_alloc_inode() so slab reuse
>   cannot leave a stale pointer.
> - Acquire a nilfs_root reference in nilfs_new_inode() and for all
>   non-ifile inodes with a non-NULL root in nilfs_iget_set().
> - Release the reference via a helper nilfs_put_inode_root() in
>   nilfs_evict_inode() after nilfs_transaction_abort() /
>   nilfs_transaction_commit(), rather than inside nilfs_clear_inode().
>   This ensures nilfs_put_root() -> nilfs_sysfs_delete_snapshot_group() is
>   never invoked while holding ns_segctor_sem (which nilfs2 sysfs show
>   callbacks take for reading), while keeping ii->i_root intact until
>   eviction finishes so concurrent find_inode() waiters still match the
>   I_FREEING inode.

This deadlock cannot actually happen in practice.  In
nilfs_evict_inode(), ns_segctor_sem is only acquired via
nilfs_transaction_begin() when the inode's link count is 0.  Snapshots
are always read-only, and any inode with a link count of 0 fails with
-ESTALE when read, so snapshot inodes will never take that transaction
path.

For the current tree, inode deletion can occur, but its nilfs_root is
always pinned by sb->s_root, so the last reference will not be dropped
there either.

That said, keeping nilfs_put_inode_root() as a separate helper and
deferring the put until after the transaction finishes is still fine
with me as a conservative/defensive measure (and helps avoid false
positives from static analyzers or LLM-based reviews).

However, instead of scattering calls to nilfs_put_inode_root() across
the exit paths of nilfs_evict_inode(), could you add an 'out_put_root'
label at the end of nilfs_evict_inode() and consolidate the call
there, and replace the early returns with "goto out_put_root" ?

As I mentioned earlier, we are already heading into holiday mode and
would like to avoid rushing this into the upcoming merge window, so
please send it at your convenience.

Thanks,
Ryusuke Konishi

>
> Note that during nilfs_clear_inode() -> nilfs_detach_btree_node_cache(),
> the parent inode still holds its own nilfs_root reference, so dropping th=
e
> associated btnc inode cannot drop the root refcount to zero inside the
> transaction.
>
> Fixes: 4d8d9293dce5 ("nilfs2: set pointer to root object in inodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kun Hu <huk23@m.fudan.edu.cn>
> ---
>
> Tested on next-20261218 with KASAN, lockdep, and kmemleak enabled using
> the reported open_by_handle_at() reproducer and snapshot mount/umount
> lifecycle tests (verifying snapshot sysfs cleanup and zero nilfs leaks).
>
>  fs/nilfs2/inode.c | 13 +++++++++++--
>  fs/nilfs2/super.c |  1 +
>  2 files changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/fs/nilfs2/inode.c b/fs/nilfs2/inode.c
> index 1e336af4a471..67855a7a1388 100644
> --- a/fs/nilfs2/inode.c
> +++ b/fs/nilfs2/inode.c
> @@ -305,6 +305,7 @@ struct inode *nilfs_new_inode(struct inode *dir, umod=
e_t mode)
>         ii->i_state =3D BIT(NILFS_I_NEW);
>         ii->i_type =3D NILFS_I_TYPE_NORMAL;
>         ii->i_root =3D root;
> +       nilfs_get_root(root);
>
>         err =3D nilfs_ifile_create_inode(root->ifile, &ino, &bh);
>         if (unlikely(err))
> @@ -506,7 +507,7 @@ static int nilfs_iget_set(struct inode *inode, void *=
opaque)
>         NILFS_I(inode)->i_cno =3D args->cno;
>         NILFS_I(inode)->i_root =3D args->root;
>         NILFS_I(inode)->i_type =3D args->type;
> -       if (args->root && args->ino =3D=3D NILFS_ROOT_INO)
> +       if (args->root && args->ino !=3D NILFS_IFILE_INO)
>                 nilfs_get_root(args->root);
>         return 0;
>  }
> @@ -824,8 +825,13 @@ static void nilfs_clear_inode(struct inode *inode)
>
>         if (!(ii->i_type & NILFS_I_TYPE_BTNC))
>                 nilfs_detach_btree_node_cache(inode);
> +}
> +
> +static void nilfs_put_inode_root(struct inode *inode)
> +{
> +       struct nilfs_inode_info *ii =3D NILFS_I(inode);
>
> -       if (ii->i_root && inode->i_ino =3D=3D NILFS_ROOT_INO)
> +       if (ii->i_root && inode->i_ino !=3D NILFS_IFILE_INO)
>                 nilfs_put_root(ii->i_root);
>  }
>
> @@ -841,6 +847,7 @@ void nilfs_evict_inode(struct inode *inode)
>                 truncate_inode_pages_final(&inode->i_data);
>                 clear_inode(inode);
>                 nilfs_clear_inode(inode);
> +               nilfs_put_inode_root(inode);
>                 return;
>         }
>         nilfs_transaction_begin(sb, &ti, 0); /* never fails */
> @@ -861,6 +868,7 @@ void nilfs_evict_inode(struct inode *inode)
>                 clear_inode(inode);
>                 nilfs_clear_inode(inode);
>                 nilfs_transaction_abort(sb);
> +               nilfs_put_inode_root(inode);
>                 return;
>         }
>
> @@ -876,6 +884,7 @@ void nilfs_evict_inode(struct inode *inode)
>         nilfs_clear_inode(inode);
>
>         nilfs_transaction_commit(sb);
> +       nilfs_put_inode_root(inode);
>  }
>
>  int nilfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
> diff --git a/fs/nilfs2/super.c b/fs/nilfs2/super.c
> index add1bb8a1664..99ed53546ebc 100644
> --- a/fs/nilfs2/super.c
> +++ b/fs/nilfs2/super.c
> @@ -165,6 +165,7 @@ struct inode *nilfs_alloc_inode(struct super_block *s=
b)
>         ii->i_cno =3D 0;
>         ii->i_assoc_inode =3D NULL;
>         ii->i_bmap =3D &ii->i_bmap_data;
> +       ii->i_root =3D NULL;
>         return &ii->vfs_inode;
>  }
>
> --
> 2.43.0
>
