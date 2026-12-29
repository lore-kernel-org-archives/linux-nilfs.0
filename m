Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798506319;
	b=GexzbB/ON3xTopQ6PTNcYLWQmcAdpYdbdnIH0nSKNDFFHgGbc2qyflVj4SooXUNfv2en
	 fnCL+shEvFpAnRDrGN44sahXTPARTkTiLj8F/fxzFBjCL7We6UbnSvgPe5JzfJWi5j3Ml
	 w/0vD/V1VQjEbQrhw3Ol8g8M84bIGsuZm22LtP67mS3fs65dMu3QEWYksPgGYGvPggVUd
	 HGeE5S1/eWRfkAjqFqsNWXXUtr5c0g7s/+m5+mMiFWR46XD9eNWZ/D7Si/Dn5YekX8EjA
	 4AGk34+MrL7MTBaFn76bV+CfN7UKxzXGdBYVrAsxNrVY4M+HuGVjuHRgmmyZL3LcE6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Sn1jjMkUkjprVaNb4K4d0qzI+6W+AY+dxuveb0yj1Ww=;
	b=ODjcYoxZxQmgCgzriMUj56JHBUei/29UCTZvnk/NVpSdSjmCthiCXm2fSZB6GVg0WsF0
	 jcWCMexNncMLBwy5a5vy2fUHgzznyfuhXCSEt5gB3gwsioZUveyfShkriSu4YD0v8bI8y
	 NIfTOQfiXOUDr0wInwF6a8xw4WVb0mBXvMZH+i610Vntlc0QT3nWsJNqi4QU0ngGJdKwh
	 RefIi8RcHOtKFiRmTKGnjiSa5OLpH686MDp0Q2r5L88/3UWKwsJYNhUvWJdjSQkhK5kQ2
	 KFKKV3mgCCIL5v2zxOHvnQTyJgrfmjLkrcmNc0tiKf+/7N8PUZHvJ2K7qV9QxuUNJTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWtT3LsU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8461606A31F
	for <linux-nilfs@vger.kernel.org>; Tue, 29 Dec 2026 01:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8461606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWtT3LsU
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef23c94113so3627072f8f.1
        for <linux-nilfs@vger.kernel.org>; Mon, 28 Dec 2026 17:05:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798506317; cv=none;
        d=google.com; s=arc-20260327;
        b=rU+93tn9XK+ft2mECPfeGSYBC+AdzcOiuYYgyhXlwgsOr2DxTucnciZpFX2DVjKbjy
         jBLfHN4fAEnvdAGf9s+DKbUFn+Q+esQYfsMqqH2ui3/JTVTuvcH1IcCbS+0auKnxdP6V
         YZ+O4Qwp1dBoSJkGBanElH8Rs1A22oX8lvujRHyu0bsy+W4BFbT8tZkEX1XAViFP4JR2
         +YzY0IRl6s5Up0KxKXL5d3DFE31OzZADlMedafCPfGPDfgpnqRP0NDqJ4vmHstFFvjBA
         f4EEOCJ3l+rwp+JrN2QYhqwftaz7tnu4JqQouebBqe+WUnMNwCb0LTQmUChOlRVpIaxJ
         ZYWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Sn1jjMkUkjprVaNb4K4d0qzI+6W+AY+dxuveb0yj1Ww=;
        fh=KQEu4FlYxormN48gg0j4znloXa1ABCHxw5Lm+broQRY=;
        b=LF83xi5OGH4QUX3wwiTNA044GZnF+/43PWHSHZb9BdiRBc3fXXrjOTqVwW81mjK5iD
         9p5QRHylQup3SbM1VJHvfHkcFd7v2or7BHGTSUircwOHh/dbXzDkw0vFyuuTNEl8dnMw
         HQP9tDGth9T3e92hFAv01wwRTeMkd33aQnlOeYPk+Aj11iAQKy7/pDGDHoY6VIofipUE
         h3lfYhFZvouinkJ3WWRPAbzosplet75eQGxs4+c6EE/FicMhhsaNtgD1/fwL2n6v5KhL
         W6H/XJ1YpIKn2fYBgjsB38y7hpLudas/SGxUYi1Wv+Tu911Fll8llRWUEANuRSYQgy3e
         /txQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506317; x=1799111117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sn1jjMkUkjprVaNb4K4d0qzI+6W+AY+dxuveb0yj1Ww=;
        b=fWtT3LsUarJe7Xva2539DUC4DuyAKSKpi8z9VRAAe95koBnoZVEYstIjASbpDeHjCs
         N1bY/R6i1zQkB1798wT19ElCH2tQD6pZ8Ty1VvzudxdOP65YueiRwhdn9Fm+JSlR0EbF
         c9QOn1+4aQvTc8KOd3fpFc9bIdU02F4Whtx65d+TooB1wfOt4OYY3+GYoec4wcXc+4rP
         wUWOIe6gRnwcv3yv+tuiBb7odChM4tasb5uy6fgDmn+80XFHynx5eMxEoZJXCnv6QVnx
         wMj3LHLwrp/TPa5Q+xrx66huzQphHYgfjeiignlWbi1jfK/WI2lBB4/JQDozVIPu7Aln
         pdwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506317; x=1799111117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sn1jjMkUkjprVaNb4K4d0qzI+6W+AY+dxuveb0yj1Ww=;
        b=dnPADNmDwIeaCEVYKTgjgb83b2G4SL8gjJdHSvggibAMYqHPl+DCaQnnc/fI/4jvqY
         El1U37alhQAfF7azb23QsHT6sOA4bzaJDAJMYzElZXmLGCl8X9YO+/qsjcg1iIcDEHUn
         /1ZbQ/Lcmno4X39mmYy44Bu9uggSGLllML22ve2h+gn+4mhNHAhfIraxr74Y8pUfN21A
         dbL2Zgd8A0icTwWDdkXLReeXLHkoEa1HMXABzEDzTd9qp45l1KipmXfZ+rm6ZbXu/Gvx
         tPDBGcUSBPblxelYQv8DH23puEVyS+7dhaFrD8vBTUOpMfrR3qtAk3zk1DgI0X0Tosqq
         ZXNA==
X-Forwarded-Encrypted: i=1; AL+hErE5WVc4VWRnzhlUEUweYHJOJNyZUadp4gJj7DbmlZJ1O1ASwPcIsLkuIeZEpu/+st9LSJgGBhxlDdV2Zg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyoJWzFB0UH2rTg2z9x1oH153AFGYc5/eNeU0RH90JvAANvg+F
	O2mc1qinn3MZ6Ud0fnmXrKT2DhhOXnDOC9HIJpyW7Hkru6wtBY9JFx2bmFMLoxGjfv0pT8sgXe+
	bT07R4TLpmnq52LYcLQLVGvHq5vADlLvq7fNrJgY=
X-Gm-Gg: AZFdTZdeb8PlTmrFPEoYiXEsG0YwnY1H+iqi4PcMrUw9feXYLOWDv9V6dcgB5b01xqC
	SRlpgjBgNK764REpIkOWO3VyJeiLSeyaZdKAQYMWNAd/sjffNll4mN+hyoqFjJ+LgolHygJuo35
	sAEHu+Wn9I6C7vF7JIrGWb4OKBWUuVfLhoCGVzYbHSMIRxJBjIglHXXRFkY9eaN9TtZonAmIfGA
	szF9QSdXKnkgYNlZupEtsuuTM+Dpm4W/2JXmXzX+uET3taYIPj5EP28E0JZoczfpbEJTQlz+fWv
	vgjQiwmHA2fwPHIhLZ5vFrFgQAR9Kp4FvM9W9NQGfEqWLylQTi3cx2a6qQ0Ba6PIqmpIDSSrMYP
	DX8FECYAyyJw96pdxG4bIr/0GttOrjBeC78GgkYaueCe1pCH2TVkmdhs8oWA=
X-Received: by 2002:a05:6000:1789:b0:4f1:377f:70a0 with SMTP id
 ffacd0b85a97d-4f1377f71f4mr35426726f8f.30.1798506316895; Mon, 28 Dec 2026
 17:05:16 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228215846.69192-1-coleazill@gmail.com>
In-Reply-To: <20261228215846.69192-1-coleazill@gmail.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Tue, 29 Dec 2026 10:04:57 +0900
X-Gm-Features: Aa3M54rzd86BLS5zFASY9KAFQIYfSJN-AhDBthrJ9dTZ3hvnSbxfcHFOBwUhN10
Message-ID: <CAKFNMo=9s7OyYYDNgGcZCMnXBo7pzgmqzShdgLTz6mOyUoGg4w@mail.gmail.com>
Subject: Re: [PATCH v2] nilfs2: fix link count warning in nilfs_rename()
To: Cole Zill <coleazill@gmail.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, linux-nilfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 6:58=E2=80=AFAM Cole Zill wrote:
>
> When nilfs_rename() overwrites an existing target inode, it calls
> drop_nlink(new_inode) without checking new_inode->i_nlink. On a volume
> mounted synchronously (MS_SYNCHRONOUS | MS_DIRSYNC), if an earlier
> nilfs_rename() fails in nilfs_transaction_commit() (for example when a
> fatal signal causes nilfs_segctor_sync() to return -EINTR),
> new_inode->i_nlink has already been dropped to 0 in memory while
> vfs_rename() skips d_move(), so the target dentry still points to the
> same inode. A subsequent rename over that target then enters
> nilfs_rename() with new_inode->i_nlink =3D=3D 0, triggering
> WARN_ON(inode->i_nlink =3D=3D 0) in drop_nlink() and underflowing i_nlink=
.
>
> A corrupted filesystem image where the target inode already has an
> inconsistent link count (0 for a non-directory, or less than 2 for an
> empty directory) can hit the same warning and underflow.
>
> Follow the same pattern as nilfs_rmdir() for directory targets by
> warning with nilfs_warn() when new_inode->i_nlink !=3D 2 and using
> clear_nlink(new_inode). For non-directory targets, warn with
> nilfs_warn() and skip drop_nlink() when new_inode->i_nlink is 0.
> Note that this is hardening to avoid the warning and link-count
> underflow; fully resolving the in-memory inode and dentry cache
> inconsistency after a failed synchronous rename is a larger change.
>
> Reported-by: syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Ddab3cb93879bd14d4b65
> Fixes: d25006523d0b ("nilfs2: pathname operations")
> Signed-off-by: Cole Zill <coleazill@gmail.com>
> ---
> Changes in v2:
> - Also check new_inode->i_nlink =3D=3D 0 for non-directory targets and wa=
rn
>   instead of calling drop_nlink(), as suggested by Viacheslav Dubeyko.
> - Rework the commit message to describe the failed synchronous rename
>   race as the primary trigger and note that this change is hardening.
>
> Link: https://lore.kernel.org/linux-nilfs/20261226210502.37797-1-coleazil=
l@gmail.com/ [v1]
>  fs/nilfs2/namei.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
>

Hi Cole,

Thank you for the detailed analysis and the v2 patch, and thanks to
Viacheslav for the review comments as well.

I am already aware that a failed nilfs_transaction_commit() can leave
the in-memory inode state inconsistent with the dentry cache (this has
remained an open issue since the previous mitigation patch), and in this
case syzbot appears to have triggered it by hitting a SIGKILL during a
synchronous rename.

However, I would like to take some time to consider whether we should
just suppress the symptom with these extra checks or rather address
the underlying inconsistency when nilfs_transaction_commit() fails (for
example, by rolling back the link count or improving transaction
rollback handling).

For reference, Linus asked maintainers and developers in the Linux
7.4-rc7 announcement to take it easy over the year-end holiday season
and not rush non-urgent work.  Since this issue is not urgent, I will
defer the detailed review and decision until around when 7.5-rc1 is
released.

Thanks again for your patience and contribution.

Best regards,
Ryusuke Konishi


> diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
> index 4a65f37533..278e89235e 100644
> --- a/fs/nilfs2/namei.c
> +++ b/fs/nilfs2/namei.c
> @@ -419,9 +419,20 @@ static int nilfs_rename(const struct mnt_idmap *idma=
p,
>                         goto out_dir;
>                 nilfs_mark_inode_dirty(new_dir);
>                 inode_set_ctime_current(new_inode);
> -               if (old_is_dir)
> +               if (old_is_dir) {
> +                       if (unlikely(new_inode->i_nlink !=3D 2))
> +                               nilfs_warn(new_dir->i_sb,
> +                                          "inconsistent empty directory =
link count %u (ino=3D%llu)",
> +                                          new_inode->i_nlink,
> +                                          (unsigned long long)new_inode-=
>i_ino);
> +                       clear_nlink(new_inode);
> +               } else if (unlikely(!new_inode->i_nlink)) {
> +                       nilfs_warn(new_dir->i_sb,
> +                                  "renaming over nonexistent file (ino=
=3D%llu)",
> +                                  (unsigned long long)new_inode->i_ino);
> +               } else {
>                         drop_nlink(new_inode);
> -               drop_nlink(new_inode);
> +               }
>                 nilfs_mark_inode_dirty(new_inode);
>         } else {
>                 err =3D nilfs_add_link(new_dentry, old_inode);
> --
> 2.54.0 (Apple Git-157)
>
