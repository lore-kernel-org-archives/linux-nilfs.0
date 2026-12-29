Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577125;
	b=ZoMvVQtEuCePm+9KOKNm2OBhVnLQ1Ws6sF0CSBlTVB1xXYRFZrsFN6L+09cWP+gKKQat
	 IWfMQsgX1KFz1ylPRtIcAwtBEdFtD491B8K1nOahF9KqWyQFYsQBQBB8MGQkU2aKXycPx
	 GPoGYtQ8Ng41koui2mTAUkR2DaA9pTnZSTXK0WFTP9X/7LXPxDbL2mnU80AOJlr1w9YHA
	 XVHAX+uVSsOuYenhc7g6hnJtAeq5AAtL2vutBkKKUyFOfB4vxWhO797xqhOXDCRNTsE+A
	 rmxwFY0vCtyq9CVgfHTKFuKbpvmR61aklMNc3bpDp5bE0nJr+JuecmWkoN9xTmqMCgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=aboo+8249cN5p4vipFFBf8z9IDXlRRD49x6fYPE6TzA=;
	b=sLxDjTh9iGVF4pyn+of1LDbfK2Sf1omrgDjqWNPiQS7T4dDeh3hmmQY7gtGUoqnKvOmz
	 S8BG4Ujs+zpmqfgQVc/Id2kCoQmkUp+jLnoEjTQ2ucqMuH8mFqRDoxiCflLoCDKs9dZhM
	 9BpIuD+TOCtdMnkmtI8HXjqyZN+v99v6GyEoHglw/Hva/F1DBuxXcNs1oTWqsc/m7Z0Gi
	 YBZz3hzAiBAubd634pbEgpEWtp/v7xXdoTJzHp0+6epD3SnRPFNLCQO/NUuUG0PdQb+86
	 yyzEW/75bcjdiDdHTUqpHLfS2eVryma6AQWQ6RTLvHCKJtFgZ0AFk+D9zHw7YD4bQXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iLudXjZi;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBFD606A31F
	for <linux-nilfs@vger.kernel.org>; Tue, 29 Dec 2026 20:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CBFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iLudXjZi
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8fc7740fcso59952487b3.2
        for <linux-nilfs@vger.kernel.org>; Tue, 29 Dec 2026 12:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798577124; x=1799181924; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aboo+8249cN5p4vipFFBf8z9IDXlRRD49x6fYPE6TzA=;
        b=iLudXjZiYMI1JAqefqjvBG6WG6KrrTxKDiNzKonahFk+Rib7DRlX/lFvWxJCAqNfdv
         OK3GSY0Fet7SEKm9/2L3nHUuB2HBXCcCAW8nOAFC2jM3+zepvD8sBvs1i4oRPF3miAvK
         5kPlLvIaqa5jIGfNBoWl4HLdyBtsDiuLXzLxff1VPah22s4Ge98ueE9+lIy2BzzqiiH+
         RIF5WK4TAeqghj+0yi9iXNsLpK9agmeumTN0pXteDGLmSwh92VsnlDNZekZD4N5M02gj
         3KZWtr+5rmc0lJZ1YwKFi7+35bbrugxvXrEEKFZMypiRKIJX9dcdhbDtSoyExyFd8Cpc
         sVNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577124; x=1799181924;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aboo+8249cN5p4vipFFBf8z9IDXlRRD49x6fYPE6TzA=;
        b=Yc43T6TgumDuvnDD3dTjzWdBQxpKWFb7RmjV2RBQMC07NnJuTqAlU3EuclWfHQPmwz
         DoGlilkxmprFu15j+SgYdjJG12sAf7tcyUFdp5BMX+hl8WwHrNKT54I0f9fHFVayTcd4
         MCAtQb718pMmUpBRAK568M9lWdE4klK5e1y7Ys0ACTzT6fnQmNJKVUTrDMMSzHb5sWRG
         arJ4WMEaFwVdUUvd6fcEs9xdzY3s8GUn/asOPhkQ2JbjjMSnmDeVAehV4Y83VFpfqxBb
         NayGWKDG1DPvnaDMLZmpgxqaXBqvBv9psgDU23ECxxZQmWuwx4ew5aeS4g4fIdLs9JQq
         eiqg==
X-Gm-Message-State: AB4q+uF9WUetGinI3Wup/Ce5OYwzIHvwJUl3ddHgvIvnWbPuCbped0hi
	/tfbMKcgGnsyAgKHTu8JXp5V0F7cYL5zNzFes/DV5cNOoK/3QV7e4+lx4KEf4MiAjopskplgqgW
	pkdN3fQs=
X-Gm-Gg: AZFdTZecssk3bOOIKU+/gE367nwnj+nfIO0wSgCcXS/Yhey7XLw382IJ6w97uZpb+n6
	2wH/wpCAoQf1EFtRZllEl+0DK9OuBWVnk03QPA8802bgNhT9+My5PP27c5UPYUi3JKFvD2f4EPR
	syzaijXBQ2xAggvT8BDu9J0cOgxCuVg84n5juD9hgIPGQtgAVoPW7bb4LQP+S4Lc5m927cZF9w3
	JUp8rzLTn3x73SNUbVpnKozeThRpWYYUkkrNMCmGui6Ta8mCzFo7CgcRyy0s5fyp8g2Pj7ZJKzn
	MxtgbKiuBC5FqT1e9YspGoTMItQVrTwb9rZPb7zrESjoEdUl2oDXF2xxMmO46rz8EQpVeofOq3T
	gR+dhSOAXjgI5A9mBY8uiM829VgrejpyuGckflnP5BIip5tddVRN5z+wJyKO0d1+sy4nfLSGTAy
	0cEejH485wzLjNm/kICbRhV+yjG8/2gOZ5gVBQr8uk8wbRLWDRMY1M93imNgIqIXbo141+mNcmt
	hmoFU2HG7fUdOuG0f4WDtpDOlfdq6BO4BuAcfNqBSJfDA+mK8Sr8ITV4WlNl8LDxgmlMOs7CtCw
	fTWoBpTEezpc68rSbnR51MZop8MhHlGh/FH7MbpfVLLYIBhF2AxLdX8y2pkC922lcnYkzWFZ3sL
	FEdt5t5Z5ZlzRysAjJs3RcoRJFegehDZDvkaZI0K52wzasI6VfziEuJb0ClznQ1oXx6F9qOegsg
	FtmT07+SQeKCeexmcz2medyM+ZEF40L3nnZIVmOyen2gso6ZhrUPnronQBN1XaZg==
X-Received: by 2002:a05:690c:91:b0:8b7:f3ab:8ad4 with SMTP id 00721157ae682-8b919369a57mr75017807b3.51.1798577123651;
        Tue, 29 Dec 2026 12:45:23 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:dd81:e679:235c:5c81? ([2600:1700:6476:1430:dd81:e679:235c:5c81])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31fc2bdsm140934907b3.44.2026.12.29.12.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:45:22 -0800 (PST)
Message-ID: <5d423c90b09fe03c8ef9804df507ac6770490a04.camel@dubeyko.com>
Subject: Re: [PATCH v2] nilfs2: fix link count warning in nilfs_rename()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>, Cole Zill
 <coleazill@gmail.com>
Cc: linux-nilfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
Date: Tue, 29 Dec 2026 12:45:21 -0800
In-Reply-To: <CAKFNMo=9s7OyYYDNgGcZCMnXBo7pzgmqzShdgLTz6mOyUoGg4w@mail.gmail.com>
References: <20261228215846.69192-1-coleazill@gmail.com>
	 <CAKFNMo=9s7OyYYDNgGcZCMnXBo7pzgmqzShdgLTz6mOyUoGg4w@mail.gmail.com>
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

On Tue, 2026-12-29 at 10:04 +0900, Ryusuke Konishi wrote:
> On Tue, Dec 29, 2026 at 6:58=E2=80=AFAM Cole Zill wrote:
> >=20
> > When nilfs_rename() overwrites an existing target inode, it calls
> > drop_nlink(new_inode) without checking new_inode->i_nlink. On a
> > volume
> > mounted synchronously (MS_SYNCHRONOUS | MS_DIRSYNC), if an earlier
> > nilfs_rename() fails in nilfs_transaction_commit() (for example
> > when a
> > fatal signal causes nilfs_segctor_sync() to return -EINTR),
> > new_inode->i_nlink has already been dropped to 0 in memory while
> > vfs_rename() skips d_move(), so the target dentry still points to
> > the
> > same inode. A subsequent rename over that target then enters
> > nilfs_rename() with new_inode->i_nlink =3D=3D 0, triggering
> > WARN_ON(inode->i_nlink =3D=3D 0) in drop_nlink() and underflowing
> > i_nlink.
> >=20
> > A corrupted filesystem image where the target inode already has an
> > inconsistent link count (0 for a non-directory, or less than 2 for
> > an
> > empty directory) can hit the same warning and underflow.
> >=20
> > Follow the same pattern as nilfs_rmdir() for directory targets by
> > warning with nilfs_warn() when new_inode->i_nlink !=3D 2 and using
> > clear_nlink(new_inode). For non-directory targets, warn with
> > nilfs_warn() and skip drop_nlink() when new_inode->i_nlink is 0.
> > Note that this is hardening to avoid the warning and link-count
> > underflow; fully resolving the in-memory inode and dentry cache
> > inconsistency after a failed synchronous rename is a larger change.
> >=20
> > Reported-by: syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
> > Closes:
> > https://syzkaller.appspot.com/bug?extid=3Ddab3cb93879bd14d4b65
> > Fixes: d25006523d0b ("nilfs2: pathname operations")
> > Signed-off-by: Cole Zill <coleazill@gmail.com>
> > ---
> > Changes in v2:
> > - Also check new_inode->i_nlink =3D=3D 0 for non-directory targets and
> > warn
> > =C2=A0 instead of calling drop_nlink(), as suggested by Viacheslav
> > Dubeyko.
> > - Rework the commit message to describe the failed synchronous
> > rename
> > =C2=A0 race as the primary trigger and note that this change is
> > hardening.
> >=20
> > Link:
> > https://lore.kernel.org/linux-nilfs/20261226210502.37797-1-coleazill@gm=
ail.com/
> > =C2=A0[v1]
> > =C2=A0fs/nilfs2/namei.c | 15 +++++++++++++--
> > =C2=A01 file changed, 13 insertions(+), 2 deletions(-)
> >=20
>=20
> Hi Cole,
>=20
> Thank you for the detailed analysis and the v2 patch, and thanks to
> Viacheslav for the review comments as well.
>=20
> I am already aware that a failed nilfs_transaction_commit() can leave
> the in-memory inode state inconsistent with the dentry cache (this
> has
> remained an open issue since the previous mitigation patch), and in
> this
> case syzbot appears to have triggered it by hitting a SIGKILL during
> a
> synchronous rename.
>=20
> However, I would like to take some time to consider whether we should
> just suppress the symptom with these extra checks or rather address
> the underlying inconsistency when nilfs_transaction_commit() fails
> (for
> example, by rolling back the link count or improving transaction
> rollback handling).
>=20
> For reference, Linus asked maintainers and developers in the Linux
> 7.4-rc7 announcement to take it easy over the year-end holiday season
> and not rush non-urgent work.=C2=A0 Since this issue is not urgent, I wil=
l
> defer the detailed review and decision until around when 7.5-rc1 is
> released.
>=20
> Thanks again for your patience and contribution.
>=20
> Best regards,
> Ryusuke Konishi
>=20
>=20
> > diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
> > index 4a65f37533..278e89235e 100644
> > --- a/fs/nilfs2/namei.c
> > +++ b/fs/nilfs2/namei.c
> > @@ -419,9 +419,20 @@ static int nilfs_rename(const struct mnt_idmap
> > *idmap,
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto =
out_dir;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 nilfs_mark_inode_dirty(new_dir);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 inode_set_ctime_current(new_inode);
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 if (old_is_dir)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 if (old_is_dir) {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (unlikel=
y(new_inode->i_nlink !=3D 2))
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 nilfs_warn(new_dir->i_sb,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 "inconsistent empty
> > directory link count %u (ino=3D%llu)",
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 new_inode->i_nlink,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 (unsigned long
> > long)new_inode->i_ino);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 clear_nlink=
(new_inode);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 } else if (unlikely(!new_inode->i_nlink)) {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 nilfs_warn(=
new_dir->i_sb,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "renaming over nonex=
istent file
> > (ino=3D%llu)",
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (unsigned long long)=
new_inode-
> > >i_ino);

A small nit: i_ino is u64 now, so the (unsigned long long) casts are
not needed any more. But it is not a reason for a v3.

> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 } else {
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drop_=
nlink(new_inode);
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 drop_nlink(new_inode);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 }
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 nilfs_mark_inode_dirty(new_inode);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 } else {
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 err =3D nilfs_add_link(new_dentry, old_inode);
> > --
> > 2.54.0 (Apple Git-157)
> >=20

I tested the patch in a KASAN/lockdep VM on top of 204d9a62039b with
the same test as for v1: a fresh nilfs2 volume mounted with -o sync,
one thread renames a over b, the second thread renames c over b, and
the process calls exit_group() after a delay:

  regular files, 3 x 29 runs:  no warning, the race was hit 11 times
                               ("renaming over nonexistent file")
  directories, 31 runs:        no warning, the race was hit once
                               ("inconsistent empty directory link
                               count 0")

Without the patch, both cases trigger the warning in drop_nlink().

xfstests -g quick on nilfs2 fails 103 of 650 tests, and 102 without
the patch. The only difference is generic/465, which is flaky on my
setup and failed with other unrelated patches too. KASAN and lockdep
reported nothing.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
