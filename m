Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575431;
	b=ADPBCisC+cOdPNA2ed1AA3Fwvfsj0bRCnNFlMP34xRUVbFtzqw3sPjXhQKH+RazPDNeb
	 M9FzjM5yqoOSd7HTKxgL3mg1mKDl2QmIogDPERZPD1TtdxvvFX33yB7I3K9qcGg1ezRa9
	 +O60lOQZtVthkgOi2xeGl2un3IVpAMODx/j90cXLGAVRCVe3pE08JAjYgJl+rtsJou00y
	 QRl/8RjQYZkx8VMzJ0BMhYQ8nZEEISBHHjbj5vIEkgwZaD+05HGRvt9eaii4Bv4oAxeR9
	 quzqj++O9HRp4vpE1LMIxTaBDJQUqwCz2SImzuwfq1+yt/2tGKF5VBuB/x5XeQOhW+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=w9W0YslyQWeDowM4QizjDN5rqfZf+vJ19zlKDy7hWr8=;
	b=sAKUB8Gp6zk7kCBzMUE18FuEW7p+RSQnPDBKIHwZuZDu6BC2onJ+CnKMf3jmS012mopR
	 m/OLAza12c7Igb6svn/3MlQoUY99djmJZHwDRJLXu93LpyHbDsYJWMBnk82C1V7OUWXNI
	 XC9BszluZnepPj0yZ+BDJ1rUxh9tIdY5jfdV+g15D5vX0XhY+KJr2lRWKaFLw0qUY+T0Z
	 lzHUozcx+TnZlgUJw+maNIbZWmD3wN3kqOQO6cORsy9+e/CABI4jMEV4hWuBhvj0VVsIX
	 YyKeHBTO6+xHdNyqUnPpy23UoEQr1lGEhW9xrWIjNVYZ53V6e0HiiaVvY+k2cNh4Yrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qmECi1z5;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CCD606A335
	for <linux-nilfs@vger.kernel.org>; Tue, 29 Dec 2026 20:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CCD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qmECi1z5
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681d866374cso6174141d50.1
        for <linux-nilfs@vger.kernel.org>; Tue, 29 Dec 2026 12:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798575429; x=1799180229; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9W0YslyQWeDowM4QizjDN5rqfZf+vJ19zlKDy7hWr8=;
        b=qmECi1z5IVXNZ/Y9rm7mqjOWQMp0UXouE76xrca1S73bF0k7jjDlWYWGmvdhmSWCV7
         5JUjW+1DM2a4ycOMwDPu5pFS1PV3WdPY8hpUFd1oc6Y/yIX+k5CZ9vKWQ4s9Dd1SgB4M
         hQGuG36kTmLAvp/G5rBqlP9MJK0ZU84CG9FWHgvoOlC004NsX2H2qGrZgit5gFxlgO9O
         E86Zuk9cOpibKI4fZGX0Wx/eRKSuTZKpCBSuQMbzvPV3Ji28CULezdfCnvibDtiRiaYJ
         GjpS9ywodV3WoFF3NCvlR3OiBOZM0BjoXtguJF/5D3cWaWWGshMfgiaVlGG8em7hT6gP
         mXBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575429; x=1799180229;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w9W0YslyQWeDowM4QizjDN5rqfZf+vJ19zlKDy7hWr8=;
        b=A2uDwrUao22px83JhrmED5SU1OdFug8m27fRs35HzLDn8ovGmpSX2qwATQU7CvUsYA
         udKO4rLjes4f5yLyMQfJojB1JoZ2cvsPYPYIAGdDEJp3rTLT7+GuDCHgkjjEl8Fg2lI5
         QyYRNaraiZfXsTJXMqFyhiToJjG5hDB6RYEzXv3M4RqEnA2RyewsMDHGhM74BfbuE9iU
         QNx3qtqyPES376kbEjFTniGJ7X98T1z1Vdn6YADMQM5T8wW/MDJRfNk9GD/MhybMjfzK
         Ofdu7i2N8IQTn/Ux0uUu7lpberrzAUiF7PKjnEp59AuZWaFIkJeUWXO9HvXPyy9QV674
         dk7A==
X-Gm-Message-State: AB4q+uHtiN9hNYx27KhqjP3BfxK/HbSUzYayKolnEOjPJ0PEL9OcAXd8
	2PbAR8bepjsPSNRgUUfy8Tk+xPtRDWPm5nQXwALfCWsQ/ZTvKJeu+0pRkoBjjWJ/S4+XvEG1M2q
	xZe5k8ZU=
X-Gm-Gg: AZFdTZdrOKKgpAHLQbBcUKwdvC5Rso2Fv64iYJ5fX2YwuCOzAbeqoJdgd5L24MOhj3A
	66TIK2oE5YmGUDYMqglM4BGOI6q9m57yMudrTUJN+C0lg6q4e130cvIA+VXeS0C/e1Ey2pmHK2i
	1Rk6oN+HsnFX2wZXak7mj5ZlpSwABw5fVTBuxzF0ANlLmT1YuULZTfWGj/hd6IjsE91MWkxq2JK
	NRf/tatZVmYd6mgBWPt607coQN4yJWCdEy2qQaaYlYRev/aTYy4J50vUpqhjs05ATS0G0Cj++Tg
	dEumpOG2VdLEFgb2twwPU1+qHO1+NVPiP2ESua5H6ElMNWssoS3Prd3pcCw3IeF/HxE4JuFXFxI
	530rA9oMk88A7EVaLIGhBb8u6VT8Ly1GVXyzTEQ0WCoMZ0I49e9+eDVeNOG5XtaOCMJYMPTB8k9
	i9suxjpqLCRM2vJ1wolGf3crgd7gaU8TA4Q/sKbXYKAaaMxMqsKoNcbEe27J5hUxVaUYgfSv4Zc
	wxWOxnx56OB+W04OvNje/udbfYHGxpU06zQpgKvoUsw+ud1sSxKkQP3UCRnatmhm6urLG7H/KPO
	3z3n2KtcFqZ4vy/mMpYlpqP/J8sc00So7o2CMz3qV/raR8xr8apote09WOcZPh1wJbZ6JK2CqQw
	twwWWd+5JUpKavmV9jw1aSDNd9YGNRIyzNowofZ8/QQWQb8SqyJ5E9iX0BOOiBn/ylUvc3SZSD2
	txqog/vajilyLwYRDqrSfSDmc+JIEAdemQe3mIRFMP
X-Received: by 2002:a05:690e:4854:20b0:67b:e6ab:dd6e with SMTP id 956f58d0204a3-68208cb389dmr5511846d50.43.1798575429378;
        Tue, 29 Dec 2026 12:17:09 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:dd81:e679:235c:5c81? ([2600:1700:6476:1430:dd81:e679:235c:5c81])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94e6547sm13767619d50.23.2026.12.29.12.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:17:08 -0800 (PST)
Message-ID: <bb26f069631097d144e728773069c3426e69c4ab.camel@dubeyko.com>
Subject: Re: [PATCH] nilfs2: do not WARN when a block to be written is
 missing in the b-tree
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>, Shuai Liu <847807867@qq.com>
Cc: linux-nilfs@vger.kernel.org, penberg@cs.helsinki.fi, 
	akpm@linux-foundation.org, 
	syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com, 
	linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 12:17:07 -0800
In-Reply-To: <CAKFNMo=XYphjKF1KFCJQ4W3vY8o-c4zYKkTyeJ5gdtO0y3vrzA@mail.gmail.com>
References: <6b2d0354.814921c8.554b7.0003.GAE@google.com>
	 <tencent_DB3E8B887C7B93356EB458CDC49AFB833406@qq.com>
	 <CAKFNMo=XYphjKF1KFCJQ4W3vY8o-c4zYKkTyeJ5gdtO0y3vrzA@mail.gmail.com>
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

On Tue, 2026-12-29 at 12:03 +0900, Ryusuke Konishi wrote:
> On Tue, Dec 29, 2026 at 10:57=E2=80=AFAM Shuai Liu wrote:
> >=20
> > nilfs_btree_assign() looks up the parent index entry for each dirty
> > buffer that the segment constructor is about to write, using the
> > key
> > read from the buffer itself (key 0 of the node header, or the data
> > block key).=C2=A0 On a filesystem whose b-tree is inconsistent -- e.g.
> > after
> > garbage collection was fed malformed virtual block descriptors
> > through
> > the NILFS_IOCTL_CLEAN_SEGMENTS ioctl -- this lookup can fail with
> > -ENOENT because the block to be written is no longer referenced by
> > any
> > parent index entry.
> >=20
> > In that case the code only raised WARN_ON(ret =3D=3D -ENOENT) and went
> > on,
> > returning the raw -ENOENT to the segment constructor.=C2=A0 This both
> > triggers a warning (and a panic under panic_on_warn) on recoverable
> > metadata corruption and skips the "broken bmap" error reporting
> > that
> > other broken-bmap paths perform, so the filesystem is not switched
> > to
> > read-only.
> >=20
> > Handle the -ENOENT lookup miss the same way nilfs_btree_propagate()
> > already does: report the inconsistency with nilfs_crit() and return
> > -EINVAL, which nilfs_bmap_assign() converts into a "broken bmap"
> > error
> > and -EIO, aborting the segment construction cleanly.
> >=20
> > =C2=A0 WARNING: fs/nilfs2/btree.c:2362 at
> > nilfs_btree_assign+0x2a5/0x370, CPU#0: repro/9279
> > =C2=A0 ...
> > =C2=A0=C2=A0 nilfs_bmap_assign+0x3d/0x90
> > =C2=A0=C2=A0 nilfs_segctor_do_construct+0x8c1/0x2510
> > =C2=A0=C2=A0 nilfs_clean_segments+0x1fb/0x3f0
> > =C2=A0=C2=A0 nilfs_ioctl_clean_segments.constprop.0+0x53e/0x700
> >=20
> > Verified on QEMU/x86_64 with the syzbot reproducer: the warning no
> > longer fires and the construction fails with "NILFS error ...
> > broken
> > bmap (inode number=3D15)" followed by a read-only remount, matching
> > the
> > handling of the nilfs_direct_assign() path.
> >=20
> > Fixes: 1f5abe7e7dbc ("nilfs2: replace BUG_ON and BUG calls
> > triggerable from ioctl")
> > Reported-by: syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com
> > Closes:
> > https://syzkaller.appspot.com/bug?extid=3Dfe82ed06173461b15f1f
> > Signed-off-by: Shuai Liu <847807867@qq.com>
> > ---
>=20
> Hi Shuai,
>=20
> Thank you for the report and the patch.
>=20
> At this point, I am not convinced that simply replacing WARN_ON()
> with
> nilfs_crit() and returning -EINVAL is the right fix.=C2=A0 Returning -
> EINVAL
> from nilfs_btree_assign() causes the bmap layer to treat the
> filesystem
> as corrupted, which not only switches it to read-only but can also
> set a
> persistent error flag in the superblock.=C2=A0 Therefore, we should only
> return -EINVAL to the bmap layer when the filesystem is genuinely
> corrupted, and we need to determine whether that is really the case
> here.

I agree. I looked at this syzbot report some days ago, and the file
system is not corrupted here. The on-disk b-tree is fine. The lookup
fails because the block is assigned through the bmap of a wrong
inode.

>=20
> Also, while the patch mentions matching nilfs_direct_assign(), the
> handling in nilfs_direct_assign() itself may not be right and might
> actually need to be fixed as well.

Yes. The same issue can end in nilfs_direct_assign() too, as
"nilfs_direct_assign (ino=3D4): invalid pointer: 0" with the file system
remounted read-only. On the base kernel, the syzbot reproducer ends
this way much more often than with the WARN_ON(). This is the same
false corruption report.

>=20
> We need to isolate the root cause first -- specifically, whether this
> is
> caused by invalid parameters passed through the ioctl, and why a
> lookup
> error that should have been caught during the propagate phase is
> instead
> happening later in nilfs_btree_assign().

It is caused by invalid parameters of the ioctl. The reproducer passes
a nilfs_vdesc with vd_ino =3D=3D NILFS_DAT_INO to
NILFS_IOCTL_CLEAN_SEGMENTS. nilfs_ioctl_move_blocks() accepts it and
creates a GC inode with the DAT inode number.

The log writer collects the blocks of GC inodes with nilfs_sc_file_ops,
so every data block takes a struct nilfs_binfo_v (16 bytes) in the
segment summary. But nilfs_segctor_update_payload_blocknr() takes any
file with fi_ino =3D=3D NILFS_DAT_INO for the DAT and handles its binfo
with nilfs_sc_dat_ops, 8 bytes per data block. After this file, the
finfo entries are read from wrong offsets of the summary, and the
payload buffers that follow are assigned through the bmap of another
inode. In the reproducer, an ifile block (index 3) is assigned through
the bmap of a regular file, which has no key 3, so
nilfs_btree_do_lookup() returns -ENOENT.

This is also why the propagate phase doesn't catch it. Propagation
works on the buffers of every inode with its own bmap, and the
lookups succeed there. The mismatch appears only when
nilfs_segctor_update_payload_blocknr() walks the segment summary.

The DAT blocks are relocated by nilfs_ioctl_mark_blocks_dirty() with
nilfs_bdesc entries, and nilfs_cleanerd never puts the DAT into
nilfs_vdesc entries. So, I think the right fix is to reject such
entries in nilfs_ioctl_move_blocks() with -EINVAL, before a GC inode
is created:

--- a/fs/nilfs2/ioctl.c
+++ b/fs/nilfs2/ioctl.c
@@ -619,6 +619,16 @@ static int nilfs_ioctl_move_blocks(struct
super_block *sb,
        for (i =3D 0, vdesc =3D buf; i < nmembs; ) {
                ino =3D vdesc->vd_ino;
                cno =3D vdesc->vd_cno;
+               /*
+                * DAT blocks are relocated by
nilfs_ioctl_mark_blocks_dirty(),
+                * not through a GC inode.  The log writer takes a file
with
+                * the DAT inode number for the DAT, so a GC inode with
this
+                * number would corrupt the segment summary.
+                */
+               if (unlikely(ino =3D=3D NILFS_DAT_INO)) {
+                       ret =3D -EINVAL;
+                       goto failed;
+               }
                inode =3D nilfs_iget_for_gc(sb, ino, cno);
                if (IS_ERR(inode)) {
                        ret =3D PTR_ERR(inode);

With this change, the syzbot reproducer doesn't trigger the WARN_ON()
or any "broken bmap" error any more. The ioctl simply fails with
-EINVAL, and the file system stays read-write. The garbage collection
by nilfs_cleanerd works as before, and xfstests -g quick on nilfs2
has no new failures.

If the ioctl rejects these entries, the -ENOENT in nilfs_btree_assign()
should mean a really broken b-tree again, so I don't think that we
need to change nilfs_btree_assign() for this report.

Does it make sense? If so, Shuai, could you check this change and send
it as v2 instead of the nilfs_btree_assign() change?

Thanks,
Slava.

>=20
> If you have time to dig deeper into this, that would be very helpful.
> On our side, we are going to defer the detailed review during the
> year-end merge window (echoing Linus's call in his 7.4-rc7 mail as
> well), and we will pick it back up after that.
>=20
> Thanks again for your contribution and patience.
>=20
> Best regards,
> Ryusuke Konishi
>=20
>=20
> > =C2=A0fs/nilfs2/btree.c | 8 +++++++-
> > =C2=A01 file changed, 7 insertions(+), 1 deletion(-)
> >=20
> > diff --git a/fs/nilfs2/btree.c b/fs/nilfs2/btree.c
> > index 552ae7199592..1f0620ef4613 100644
> > --- a/fs/nilfs2/btree.c
> > +++ b/fs/nilfs2/btree.c
> > @@ -2359,7 +2359,13 @@ static int nilfs_btree_assign(struct
> > nilfs_bmap *btree,
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D nilfs_btree_do_looku=
p(btree, path, key, NULL, level +
> > 1, 0);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (ret < 0) {
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 WARN_ON(ret =3D=3D -ENOENT);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 if (unlikely(ret =3D=3D -ENOENT)) {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 nilfs_crit(=
btree->b_inode->i_sb,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "writing node/leaf b=
lock does
> > not appear in b-tree (ino=3D%llu) at key=3D%llu, level=3D%d",
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 btree->b_inode->i_in=
o,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (unsigned long long)=
key, level);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D -EI=
NVAL;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 }
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 goto out;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> >=20
> > --
> > 2.43.0
> >=20
