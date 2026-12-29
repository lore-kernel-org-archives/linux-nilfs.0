Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798513408;
	b=4ZHC3Kejle1qL3JAMk7OKCm8W9n5CDuJfOQsnLGqvwHEOTEbHtbHV6kEvNHjR2Dr5Ifi
	 jKoEX4glV6fs8y7EQzJ707KSJR1oVrNDXhuQJ7y8j6LQKP3Jx0jJoDvD8oan7x9uf5oLM
	 DejeAa2Fmkx3jkemHGA1httg9NakuLthORmYf4Z4lnrfZXsKi2l+iyJbQrfedMqNwBjoj
	 +7KrOfOGTFt0Yp9+6vZFu2CAopkOXF2RcOEomz+mdaditGxwC0C4ljO1qOZ/vkmjvvboG
	 gnrzbRQZRvsZQcm/Lrvj3J1yQDavfTUcMIhPXf5gT1nV1YXfrOYMHnXsaBmJDFP845A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AWMqLR28udifaUy7YIK9qAUZMSZOoAyOggsUKpCWd6s=;
	b=X/xsSfLpO2ORSj19gecpv8j+xP3zKom3j4urs95MGb2fNCgJYx8/sBIA8lGb8i268meI
	 rImlo+pwsvnHH9Pq7/wSfalp0TwSFRqMunp4EkmlXtA9UaxQQcADyRDJLic7c2D9wHi9z
	 gpv42FnTMyciCFuqvFiaJPRdQqMLSPcOI8lXre8ztPivbIBKOvUVh4HCvBYmNGcWyedhi
	 si8vycAS8JeRoCZIkUmXs021oCiyuOCtIUTkKreqG6Ig0nS4DhQMYBl/LaZ+c7iIh7q4c
	 nbBfYi8t6mq9Dhc3APCsPUFT9mbRbIf2EVJA4qRLc0D+fNs3IFV6ykPWgV+qdx8p1Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NpCvrBU1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FFE606A335
	for <linux-nilfs@vger.kernel.org>; Tue, 29 Dec 2026 03:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46FFE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NpCvrBU1
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so4020951f8f.2
        for <linux-nilfs@vger.kernel.org>; Mon, 28 Dec 2026 19:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798513407; cv=none;
        d=google.com; s=arc-20260327;
        b=HV7nBcwvFW+3KivBsyYkYISUAaeqyiNBK5VnSQd+5k+cdG7ZAs/qaJLBK2jgCBIE/s
         +gumi9k43nANzKv90CKE/PCAw+68ZaTijEa6SbovKbYup1kS9/KpU5RuQ2dDliyyBmZs
         NfEqh00PpT3GdTYRzO11qqaPCOrcsw0Thsg3AmBknoHvJ7vV0gUu/mJ6YFPo1qJ3Ey+t
         sjSmafOxziWE9UmKYtKtNWh5p6ZVGk0y+tNFz0Fgu9qM8TBKXOu52XYeTitQ7y6LK30D
         DEhypqXYt/HnMl3m1pR+lxZ9ENGew1dcA8GkC1+UsV0y9AEuwPmIutXPAAaA1jhbEYZW
         hvrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AWMqLR28udifaUy7YIK9qAUZMSZOoAyOggsUKpCWd6s=;
        fh=ynbIIw/LmJgEC1Chu+ebQ4R6Zwz9/Ki9ZFxiRipC0P4=;
        b=Kg9ouJxrBHPll4OOBtxL89W0hdVbpzMDkoP8ha00UoLm9dplKV8aLmpi+jrnvtCgQO
         szcNnRe7uZtBV6Wlj6reLik6FAhmbzE9tUK1xkhbL0Cwm/MLQLEPn/PIWMywkp8asXln
         NcuvH5GnvTR0kLIF94k9OM1hWZuwg+6c2eaF72HOc3PNyV2Af5jhoJwi+m4HC1IzNodM
         fWWy4YHsw0f3gVq/YdbkNIv2HMuDRTEY6LIHqiKwUaRs4j6w/XeKOyYY4qPxpE6HwaCU
         eIGEACmDJEhq/raGqUyKEYfapCBH1uNWA3P8i9k2irrQbMTxxTxR3NgWwTMYiwT/EUEI
         ZhNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513407; x=1799118207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AWMqLR28udifaUy7YIK9qAUZMSZOoAyOggsUKpCWd6s=;
        b=NpCvrBU1Vhzr0ZuYppLLR2woA/vaDRjgzAAE0JNgzDgiFewDxrfDoNP2V7yJ73ma5w
         e6GEYG+ldAPXgdiWh01xPge9hKr+NY5NMDGHM6zhizbyK+T+ZWvwJDs8WOdvHPss03fB
         qrrIqbXMvjVtKpGJizaUSrtOL/cXVCf6P1jtLIZZiuvl5MNU/d4eq1F8ktHoU9c+lz9J
         29ASltcOLcdw5PbOWdtuQnKhIm91S3QPBl09MvYDZ3t+61VO9TbI9WUyOyvI6B742X7u
         cx39Sq/MB/g2DqUT8nzGpBi/5lreqpgDIabjP6SR4D6n1tK/DZgpYsiVbAgNEd74jtkS
         Ko3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513407; x=1799118207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWMqLR28udifaUy7YIK9qAUZMSZOoAyOggsUKpCWd6s=;
        b=KLN810QXB93HmXsrnOOOgViHwxi4CbD/vuORKHxDzxYEE5mkut2RCKh1fMkFt70sac
         J2iIAmEdUvHhV2w6madt76YTiGwxZFwG91Wrc/0XfgZ+eaxbCAhPzgfeGfsm0YgFTaYs
         au++x1OhJlehyspB06BzgD897uQqJ6Dijyq7UNYFQwCT+yTvvmFfL1OjOd7i1er9A8jQ
         bmwmxJpqaJH90P8Hyp/Vgq3D6FpvB0wlSGjxuYDOk74bzla38ENF7eJMSQzhN23qM0CL
         3u31CReZOsh7UrzMbWKvWZ/gLCCoCDxyMp5qwpt9Hy8Lf80DsMq73uFTVsajn/9fYf6W
         MVtQ==
X-Gm-Message-State: AB4q+uGCLQ/QaXTPAVlhwRERCNk8x/7oKUWkd5epz58AqGAQhs0mw/fL
	SmgBeblIfUw5rycJbCG7ZGLCcXuqXdmE1pg0VR1Bj24BAStK7eMoG3KIejrjIcdeiieYLgVsxcE
	7BKA4wf7Dps95JY5eem2IcOGcSpPZD/M=
X-Gm-Gg: AZFdTZc5otZHTqrTQcmh0j2j2OhxmB3P3TtSl6FCfB8W99FvkA5xILEiATRJCiLD3Ze
	FY1atJa2/x9S/VdwX0WRBNBOL9CyetAIs8ykR49XkJPfOAROHE7lh7FgAGlKjhpZ3AoDAtg/5n2
	vguBlkiHiAAK17UjwQSeSienBZbgA5EdgDi3LQUkIpL8UaP0MPz8Wbaes4wHqR/pUjlkJ3mFz58
	HsR4MSAEs/kItez02EIziy4wu5T2m8ILCjK6FieVIteygOkpikM72oy8xMhx00mnOJbEc+e2YdT
	eZOOE5puktGJ9WWe85/aNP8cVa4v+rs7eeWxi2ftWE1HLx5jIjLGtWmU01RTzwSUr1nbOO9O0PE
	tUDD5Z6SYcuJGybLjSZ2VMSYMlolcdTzftNks+BzKE6l2UYxyKBDgsAZeoNI=
X-Received: by 2002:adf:e014:0:20b0:4f1:70a6:59d9 with SMTP id
 ffacd0b85a97d-4f170a65b8cmr2472562f8f.16.1798513406369; Mon, 28 Dec 2026
 19:03:26 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b2d0354.814921c8.554b7.0003.GAE@google.com> <tencent_DB3E8B887C7B93356EB458CDC49AFB833406@qq.com>
In-Reply-To: <tencent_DB3E8B887C7B93356EB458CDC49AFB833406@qq.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Tue, 29 Dec 2026 12:03:08 +0900
X-Gm-Features: Aa3M54oDr7yEg-pWkC44QdKi5uzCwQx96kdaui2hnwQYeCSnANZEN_WbL7PNHBI
Message-ID: <CAKFNMo=XYphjKF1KFCJQ4W3vY8o-c4zYKkTyeJ5gdtO0y3vrzA@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: do not WARN when a block to be written is missing
 in the b-tree
To: Shuai Liu <847807867@qq.com>
Cc: linux-nilfs@vger.kernel.org, slava@dubeyko.com, penberg@cs.helsinki.fi, 
	akpm@linux-foundation.org, 
	syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 10:57=E2=80=AFAM Shuai Liu wrote:
>
> nilfs_btree_assign() looks up the parent index entry for each dirty
> buffer that the segment constructor is about to write, using the key
> read from the buffer itself (key 0 of the node header, or the data
> block key).  On a filesystem whose b-tree is inconsistent -- e.g. after
> garbage collection was fed malformed virtual block descriptors through
> the NILFS_IOCTL_CLEAN_SEGMENTS ioctl -- this lookup can fail with
> -ENOENT because the block to be written is no longer referenced by any
> parent index entry.
>
> In that case the code only raised WARN_ON(ret =3D=3D -ENOENT) and went on=
,
> returning the raw -ENOENT to the segment constructor.  This both
> triggers a warning (and a panic under panic_on_warn) on recoverable
> metadata corruption and skips the "broken bmap" error reporting that
> other broken-bmap paths perform, so the filesystem is not switched to
> read-only.
>
> Handle the -ENOENT lookup miss the same way nilfs_btree_propagate()
> already does: report the inconsistency with nilfs_crit() and return
> -EINVAL, which nilfs_bmap_assign() converts into a "broken bmap" error
> and -EIO, aborting the segment construction cleanly.
>
>   WARNING: fs/nilfs2/btree.c:2362 at nilfs_btree_assign+0x2a5/0x370, CPU#=
0: repro/9279
>   ...
>    nilfs_bmap_assign+0x3d/0x90
>    nilfs_segctor_do_construct+0x8c1/0x2510
>    nilfs_clean_segments+0x1fb/0x3f0
>    nilfs_ioctl_clean_segments.constprop.0+0x53e/0x700
>
> Verified on QEMU/x86_64 with the syzbot reproducer: the warning no
> longer fires and the construction fails with "NILFS error ... broken
> bmap (inode number=3D15)" followed by a read-only remount, matching the
> handling of the nilfs_direct_assign() path.
>
> Fixes: 1f5abe7e7dbc ("nilfs2: replace BUG_ON and BUG calls triggerable fr=
om ioctl")
> Reported-by: syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dfe82ed06173461b15f1f
> Signed-off-by: Shuai Liu <847807867@qq.com>
> ---

Hi Shuai,

Thank you for the report and the patch.

At this point, I am not convinced that simply replacing WARN_ON() with
nilfs_crit() and returning -EINVAL is the right fix.  Returning -EINVAL
from nilfs_btree_assign() causes the bmap layer to treat the filesystem
as corrupted, which not only switches it to read-only but can also set a
persistent error flag in the superblock.  Therefore, we should only
return -EINVAL to the bmap layer when the filesystem is genuinely
corrupted, and we need to determine whether that is really the case here.

Also, while the patch mentions matching nilfs_direct_assign(), the
handling in nilfs_direct_assign() itself may not be right and might
actually need to be fixed as well.

We need to isolate the root cause first -- specifically, whether this is
caused by invalid parameters passed through the ioctl, and why a lookup
error that should have been caught during the propagate phase is instead
happening later in nilfs_btree_assign().

If you have time to dig deeper into this, that would be very helpful.
On our side, we are going to defer the detailed review during the
year-end merge window (echoing Linus's call in his 7.4-rc7 mail as
well), and we will pick it back up after that.

Thanks again for your contribution and patience.

Best regards,
Ryusuke Konishi


>  fs/nilfs2/btree.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/nilfs2/btree.c b/fs/nilfs2/btree.c
> index 552ae7199592..1f0620ef4613 100644
> --- a/fs/nilfs2/btree.c
> +++ b/fs/nilfs2/btree.c
> @@ -2359,7 +2359,13 @@ static int nilfs_btree_assign(struct nilfs_bmap *b=
tree,
>
>         ret =3D nilfs_btree_do_lookup(btree, path, key, NULL, level + 1, =
0);
>         if (ret < 0) {
> -               WARN_ON(ret =3D=3D -ENOENT);
> +               if (unlikely(ret =3D=3D -ENOENT)) {
> +                       nilfs_crit(btree->b_inode->i_sb,
> +                                  "writing node/leaf block does not appe=
ar in b-tree (ino=3D%llu) at key=3D%llu, level=3D%d",
> +                                  btree->b_inode->i_ino,
> +                                  (unsigned long long)key, level);
> +                       ret =3D -EINVAL;
> +               }
>                 goto out;
>         }
>
> --
> 2.43.0
>
