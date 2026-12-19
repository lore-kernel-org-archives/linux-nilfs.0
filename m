Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797695429;
	b=T0jSgB4bIyU+w5m8nwdGzyjl/Rewnv3FyvoVpXRjRjbXFj3qSYM5gUoygvSPuQIPqb+0
	 hRDKx9rdgJTi0rpKmhRzdt7zBvYxQSy3MgEQ5K+2vt3+dWEPf6WOAchh+gcMyokZ5TRJi
	 jyrDVbN79X58viqzOcvG86F9PlRByMeuONuXdzMCMUyQnT9/WKgpvrdSVzwRL67ME181N
	 g8eeO9keD1rzBvUm0+N4q0ksTQ/tRCRi5dZhD/nRaGqg/GkU+VEGOAtQ293x8HxyT8SZg
	 zyuL+/tuWHyCEU5raD1lWfmHsRJISOxLSVnDYap25KIPj/Oim7Y2BRg/quZUTouylfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JfDGCVbAmx89+9N6pCImpTeVEAzW+1Bj/PmU5/L0o/Y=;
	b=svpuKNXzWl5erB7WXgWczcuqOHYyLRhSSDnRJkJ6VN3T0379arPQHw52AY8I4OQjP7Ag
	 oIYCufG8zqAYSm4wj3PHKrtrwN9N/U3xGcbrdU2JKuWU8NsBwe5vLJt02bHqpvEz3Sye3
	 IABVuTsfzOr0+OcXuO9MOEQeuao0xdPOMtDKnUQKaUFrPA4+yGee4CeXF7dwnyyhHAXeu
	 p8RCd2ayylbM7cWZ7GlpBdYaj5ikujKB9KDeIe35ut9AzmDDsfQgZswRLT4441Anl2Jn4
	 n3S09jFC6knXYPfXNr8nt4Rtvc4bnRzfUffthiGgvR4uTInJ6YOy7YKavbPlOMlDrUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yevAZcrJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D64F606A687
	for <linux-nilfs@vger.kernel.org>; Sat, 19 Dec 2026 15:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D64F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yevAZcrJ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd81927addso23147465e9.2
        for <linux-nilfs@vger.kernel.org>; Sat, 19 Dec 2026 07:50:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797695425; cv=none;
        d=google.com; s=arc-20260327;
        b=KjmU2HzeS45nfZaJyy9eWLvw7PMyPvwLQgtoGY16mb75c+tY6SWkLuB9qGaVX8YOpI
         ok/ZBuJeD0kfD53EiVM89qidcyHr+XVeIfOP6nT477I87w7LM3AcGGALDleI/QT6YKJw
         fBOyCZnCr7gX6bxgjee4zQWQPmncS2L8DEv6tRPMJcmP5IvaJ7bOl7SdGuDMIHvDQLuY
         mPlYTixfWvceQFfJmr4Xac3Ie+pzHqwkHpxz/Dx79UmOd4Fmp9FkqYLZsO1Ow3OnaZ/9
         mm0THGnCdXJzsY8BtAlob1tTjSpAjMY5WPJWvY2vCft4NuOj+rAVBn+InDmP7uRRLvdX
         XDmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JfDGCVbAmx89+9N6pCImpTeVEAzW+1Bj/PmU5/L0o/Y=;
        fh=LiyaONMcLcjzqk1/+8YObXA3txvS0Un0LwWd4aZsMqc=;
        b=IHNlY6uhpVrNyL2BFkhMU4gdc+6KBLrwKJC1xZo6HJaVO5DNai6vUrouUzjB1jsLQ8
         3EzxmVHmc0WKepDIcP4ULhwt13asKUkuRnWqKuCciMiRcQdef30CcnSX3dvSiJya39Zk
         g2VV3qGaevUTiqIO594hW31WwFLLmQdddfPeY/vXczHYW9QMPOlSNFxU9fpgETYA2bav
         r149Drm5L2qqImd9ITAfb7lopuuB0yhO2hgg5XfSqW+5nXtLg6vj8m69l3kmRqVeJ6qg
         XW2Y54jiaTJbJR+F5jcN92WlzeyrWhAuCoX5vgjs0eC0lxrqzvxRw7M4XBmbVi2C+SOY
         u+5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695425; x=1798300225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JfDGCVbAmx89+9N6pCImpTeVEAzW+1Bj/PmU5/L0o/Y=;
        b=yevAZcrJBLsV0oE18UGgr9BgppGCG8M9u5/5+/v9qdSXWqM6stolfiiWEPLnqbbi8L
         vDZny03mm54WjrOaQsgqbL+pCkXgLLwm6mWJjRo58//LYoir/hv2IGPJCXe1cy/JCGBA
         Cd9gUaY6opFmGmxm/I8yAy0ksB8D0j6M57qZl6hPDURg5QWWp11U8qMj/po/PjyAw50a
         jGN1i6H+9az+0AbpjTsSvzb7EnPnJp3b4OxfLE7BZYQ9nlIDUN8MqHAUeoW3Wz7Y6HXG
         DpXCwSCKfkHX840XRmov/v5scXKy+PvgolJXvWK30Skz9/QM9CpEIbRBsbPAaMQmGp1i
         QoiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695425; x=1798300225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JfDGCVbAmx89+9N6pCImpTeVEAzW+1Bj/PmU5/L0o/Y=;
        b=NlGhVCDGcKbmFQRlq0nNaP+9VDg+mZcSNbdbfkZsaNJIBBjfD+86lDwhKY+w4g0dx4
         MB39ni0TGHubXnL/SuFr2F5BojpHVj7QV3aSVIVXQOETYaJM+x/CqGfMJIl7pzAkYWmK
         NKeCn2M3/DIVLn1B4WFvD5+3V73fSrJgDnlEMwi5uRUfIl7EasmKPiS44wl4tMSjfC4z
         KEit9B5NZB5lG3qn94UyT5gtTUniz3TXl+zxjU40olY/kBzFY6+LmKTRfrHhuPBQM+qn
         yPK31IXbIoe08otGDC1MH7prKfJZ+NCLwXkPCfA2wK83VXhLwk/eqtkQMgSlUy5y8gIQ
         LLKw==
X-Forwarded-Encrypted: i=1; AL+hErHl0IA74bh7xL/Fbss+xgno4OerqmvgXXrZwfU11PCPSlmNH+rkyMgtJh/4TPC59+28daTXIFDoU5mhyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE862k1bw99ppc9DqisI9IprscR76Ij1/q7Uq/vS6z7HD3TfgJJ
	RvmWT9Mr/qNgapksCemop1n6OYkXvTqsnOoEJrM+my+4qzC0RMrF7T9jHEeJV9y33qQ0z6CNHmv
	VreZvJgEXJZtYFJbgYvPI4mQtW7t/Xq0=
X-Gm-Gg: AZFdTZf1kXZhyL2rXuYan4mxi0oZjEhbHhTAtl2WOUbfhvTuPoRLkDchwJH2hOBrShn
	C422i6WuDdNOZ43JYmzdghK2Lm6nUpH/VdvA7yq/nfmI9Gt32rg0UhiVdtYiJ1AWpXjAuZ0Qarj
	beXrXjhkthTxfd1gIM235ndcc7qzObavQW2xcTUnr0O0I6Sh3JFfO2KqMP7/iYDZIqY0pT5+nnu
	WkzA+zdorx9U/9HfGtifsVjotCFDSQgwbshDH2E5ZA5CD/kC2MTqug9RKaBA+jFe+zicZQ4h4RB
	326yG5ItLZEipR8H7R1B3SHh82OSfGG0bt1LuIXeCgfQe+Gr1mN0sWOhrKwP8wigNrLkAXfCrEm
	4IFLkLpG0+x/TCbMsjQlbjmysCeV/5BcdQguv6d0UPYkeEwR1YElyGCmbRAM=
X-Received: by 2002:a05:600c:3e05:b0:4bc:9068:fc5b with SMTP id
 5b1f17b1804b1-4bdb255768emr32996575e9.17.1797695425301; Sat, 19 Dec 2026
 07:50:25 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CB9247A8165D975F+20261219151202.4027873-1-huk23@m.fudan.edu.cn>
In-Reply-To: <CB9247A8165D975F+20261219151202.4027873-1-huk23@m.fudan.edu.cn>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Sun, 20 Dec 2026 00:50:07 +0900
X-Gm-Features: Aa3M54orv0U0sorvc9VpULiXvmK2ZgtGoUDX0d_bsYp3RWEUq6XsqYYc16h8PjU
Message-ID: <CAKFNMonP14OSp5MBi09wNZy1x1V2uESvYTjKy8waQCz70OpN5g@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: fix use-after-free of ns_writer on remount failure
To: Kun Hu <huk23@m.fudan.edu.cn>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, linux-nilfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 12:12=E2=80=AFAM Kun Hu wrote:
>
> Commit 8cccf05fe857 ("nilfs2: fix use-after-free bug of ns_writer on
> remount") kept nilfs->ns_writer attached across read-only remounts so
> that lockless readers such as nilfs_construct_segment(),
> nilfs_construct_dsync_segment(), and nilfs_clean_segments() can use a
> non-NULL ns_writer without holding ns_segctor_sem.
>
> However, a filesystem initially mounted read-only has ns_writer =3D=3D NU=
LL.
> On a subsequent read-only to read-write remount, nilfs_reconfigure()
> clears SB_RDONLY before calling nilfs_attach_log_writer(), and
> nilfs_attach_log_writer() assigns nilfs->ns_writer =3D sci before
> kthread_create() creates the segctord thread (while sci->sc_task is
> still NULL and sci->sc_timer is uninitialized).  If kthread_create()
> fails, e.g. with -EINTR when a fatal signal is pending, the error path
> calls nilfs_detach_log_writer() and frees sci while concurrent tasks
> (such as NILFS_IOCTL_SYNC in nilfs_segctor_sync()) that already loaded
> nilfs->ns_writer dereference the freed struct nilfs_sc_info:
>
>   BUG: KASAN: slab-use-after-free in _raw_spin_lock
>   Write of size 4 at addr ff1100000b607928 by task poc/1025
>
>   Call Trace:
>    <TASK>
>    _raw_spin_lock
>    nilfs_segctor_sync
>    nilfs_construct_segment
>    nilfs_ioctl
>    </TASK>
>
>   Allocated by task 1023:
>    nilfs_segctor_new
>    nilfs_attach_log_writer
>    nilfs_reconfigure
>
>   Freed by task 1023:
>    kfree
>    nilfs_segctor_destroy
>    nilfs_detach_log_writer
>    nilfs_attach_log_writer
>    nilfs_reconfigure
>
> Fix this by creating segctord and initializing sci->sc_task and
> sci->sc_timer before publishing nilfs->ns_writer via smp_store_release()
> under ns_segctor_sem (paired with smp_load_acquire() in lockless
> readers), freeing sci locally if kthread_create() fails, and deferring
> clearing SB_RDONLY in nilfs_reconfigure() until
> nilfs_attach_log_writer() succeeds.
>
> Fixes: d0d51a97063d ("nilfs2: fix leak of nilfs_root in case of writer th=
read creation failure")
> Fixes: 8cccf05fe857 ("nilfs2: fix use-after-free bug of ns_writer on remo=
unt")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kun Hu <huk23@m.fudan.edu.cn>
> ---
> Tested on next-20261218 with KASAN, lockdep, and kmemleak enabled using
> the concurrent remount/NILFS_IOCTL_SYNC reproducer (301 -EINTR thread
> creation failures hit with zero KASAN or lockdep reports) and RO/RW
> remount lifecycle tests.
>
> Reproducer & config:
>   https://raw.githubusercontent.com/pghk13/poc/main/nilfs2-nilfs_segctor_=
sync/repro.c
>   https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20=
261217.config
>  fs/nilfs2/segment.c | 24 ++++++++++++++++++------
>  fs/nilfs2/super.c   |  8 +++-----
>  2 files changed, 21 insertions(+), 11 deletions(-)
>
> diff --git a/fs/nilfs2/segment.c b/fs/nilfs2/segment.c
> index 05c33c978b82..7992a555f0aa 100644
> --- a/fs/nilfs2/segment.c
> +++ b/fs/nilfs2/segment.c
> @@ -341,7 +341,8 @@ static void nilfs_transaction_lock(struct super_block=
 *sb,
>  {
>         struct nilfs_transaction_info *cur_ti =3D current->journal_info;
>         struct the_nilfs *nilfs =3D sb->s_fs_info;
> -       struct nilfs_sc_info *sci =3D nilfs->ns_writer;
> +       /* Pairs with smp_store_release() in nilfs_attach_log_writer() */
> +       struct nilfs_sc_info *sci =3D smp_load_acquire(&nilfs->ns_writer)=
;
>
>         WARN_ON(cur_ti);
>         ti->ti_flags =3D NILFS_TI_WRITER;
> @@ -2320,7 +2321,8 @@ static void nilfs_segctor_wakeup(struct nilfs_sc_in=
fo *sci, int err, bool force)
>  int nilfs_construct_segment(struct super_block *sb)
>  {
>         struct the_nilfs *nilfs =3D sb->s_fs_info;
> -       struct nilfs_sc_info *sci =3D nilfs->ns_writer;
> +       /* Pairs with smp_store_release() in nilfs_attach_log_writer() */
> +       struct nilfs_sc_info *sci =3D smp_load_acquire(&nilfs->ns_writer)=
;
>         struct nilfs_transaction_info *ti;
>
>         if (sb_rdonly_any(sb) || unlikely(!sci))
> @@ -2351,7 +2353,8 @@ int nilfs_construct_dsync_segment(struct super_bloc=
k *sb, struct inode *inode,
>                                   loff_t start, loff_t end)
>  {
>         struct the_nilfs *nilfs =3D sb->s_fs_info;
> -       struct nilfs_sc_info *sci =3D nilfs->ns_writer;
> +       /* Pairs with smp_store_release() in nilfs_attach_log_writer() */
> +       struct nilfs_sc_info *sci =3D smp_load_acquire(&nilfs->ns_writer)=
;
>         struct nilfs_inode_info *ii;
>         struct nilfs_transaction_info ti;
>         int err =3D 0;
> @@ -2515,7 +2518,8 @@ int nilfs_clean_segments(struct super_block *sb, st=
ruct nilfs_argv *argv,
>                          void **kbufs)
>  {
>         struct the_nilfs *nilfs =3D sb->s_fs_info;
> -       struct nilfs_sc_info *sci =3D nilfs->ns_writer;
> +       /* Pairs with smp_store_release() in nilfs_attach_log_writer() */
> +       struct nilfs_sc_info *sci =3D smp_load_acquire(&nilfs->ns_writer)=
;
>         struct nilfs_transaction_info ti;
>         int err;
>         size_t i, nfreesegs =3D argv[4].v_nmembs;
> @@ -2881,17 +2885,25 @@ int nilfs_attach_log_writer(struct super_block *s=
b, struct nilfs_root *root)
>         if (unlikely(!sci))
>                 return -ENOMEM;
>
> -       nilfs->ns_writer =3D sci;
>         t =3D kthread_create(nilfs_segctor_thread, sci, "segctord");
>         if (IS_ERR(t)) {
>                 err =3D PTR_ERR(t);
>                 nilfs_err(sb, "error %d creating segctord thread", err);
> -               nilfs_detach_log_writer(sb);
> +               nilfs_put_root(sci->sc_root);
> +               kfree(sci);
>                 return err;
>         }
>         sci->sc_task =3D t;
>         timer_setup(&sci->sc_timer, nilfs_construction_timeout, 0);
>
> +       down_write(&nilfs->ns_segctor_sem);
> +       /*
> +        * Publish a fully initialized writer; pairs with
> +        * smp_load_acquire() in lockless readers of ns_writer.
> +        */
> +       smp_store_release(&nilfs->ns_writer, sci);
> +       up_write(&nilfs->ns_segctor_sem);
> +
>         wake_up_process(sci->sc_task);
>         return 0;
>  }
> diff --git a/fs/nilfs2/super.c b/fs/nilfs2/super.c
> index add1bb8a1664..b86259076e59 100644
> --- a/fs/nilfs2/super.c
> +++ b/fs/nilfs2/super.c
> @@ -1180,14 +1180,12 @@ static int nilfs_reconfigure(struct fs_context *f=
c)
>                         goto ignore_opts;
>                 }
>
> -               sb->s_flags &=3D ~SB_RDONLY;
> -
>                 root =3D NILFS_I(d_inode(sb->s_root))->i_root;
>                 err =3D nilfs_attach_log_writer(sb, root);
> -               if (err) {
> -                       sb->s_flags |=3D SB_RDONLY;
> +               if (err)
>                         goto ignore_opts;
> -               }
> +
> +               sb->s_flags &=3D ~SB_RDONLY;
>
>                 down_write(&nilfs->ns_sem);
>                 nilfs_setup_super(sb, true);
> --
> 2.43.0
>

Hi Kun Hu,

Thanks for the report and the patch.

I am currently reviewing your first patch, so I will continue looking
at that one for now.
However, Viacheslav has already sent the pull request for the upcoming
merge window, and with the 7.4 release coming up and the year-end
holidays starting, review bandwidth is very limited right now. As
Linus also noted in the 7.4-rc7 announcement [1], kernel developers
are taking the holiday season off and deferring LLM-assisted
reports/patches until after the break.

Could you please hold off on submitting further LLM-assisted patch
proposals until after the New Year?
We can take a closer look once things resume in January.

[1] https://lore.kernel.org/lkml/CAHk-=3Dwg+YoaaypJr9FubZPmc2mfMyXKQ3jd1hxu=
28ZQsH9M5QA@mail.gmail.com/

Thanks,
Ryusuke Konishi
