Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798890919;
	b=X1CbAnqmnFXQz6ohPNciHsJfKzGQUt10SWA2dZeNPQluIcSTLCijzXaIDdnzwV8/QywQ
	 Gs1IhbYhgA8DaI8ZbkQXA9L3s82BCnI2R8V5qVEfUC2IajonRp+40D5srnLQsbzVrZhYw
	 VBYv3JzLQmn4ZXF0WefAUVE1WvpNcEjILVxtI09T0kR9AYb8h3zWa4cCFpLwQ0zSjN1FT
	 JFpiJeFAU2oVlpS2v/Kj+B3fP2WvanW13sM95NT0w6klVcFCtlMCt107d8TTzmWEmtiIN
	 qIWGOlOd1VbeZ7KAqxMoZsRDtdBm0CExRMVTRmSQvlQozENpEDsXCh1P5YM/w4L3/qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2DlGbpacISb2Rxwbqbe0T7Qc+DlljmpjmBIWFV4y+aA=;
	b=DRheyWU087DXuBHrWH0Oaqmlduqv8FodRnqpJm+hXCYCANKM0/UL6BY18wIOZkXvp7VW
	 qzEcvE1tP1ZFYPylGsq+EI/57I2CxHdOVTN0Afa+NM9kmFl3JHteh7QvKCWBfSCBJX9Yb
	 /qUzc/4Ui4rMfFaxT0AVJTubVSzdAhXdKhKTkyoiDak9Jmc0+3s74MMmSxK38foAd7dUw
	 XX2XDYGTtN3uyR7XQHKMbKRjw7lAptFFXnRdV7g7/nLb18fKIMHfax7htr682DGEXnRoh
	 RbUNdkDOaXe6gq77LWIzYJPQmmiOjG5zZqPGYynzm7li/HJBiQQml6vWESAL6/LGe+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iapzZwAt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAE5606A31F
	for <linux-nilfs@vger.kernel.org>; Sat,  2 Jan 2027 11:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BAE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iapzZwAt
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so82823915e9.0
        for <linux-nilfs@vger.kernel.org>; Sat, 02 Jan 2027 03:55:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798890918; cv=none;
        d=google.com; s=arc-20260327;
        b=esAE4lfSohAileQRt5TawhncEzVYRiZBpD1WZhL1rLYbu3+1uykK2/T4gZXwX1W/6e
         Y203NdM4PcWV1523NxeMLJl+BPVxqByW9k+dMkTv4eNa8dw0ZjFhCR0I4I+pxYArL5c5
         DdzCT1WzGu5HS1ff1eK44Mg9J5RVLwv2IylasAF3ey5WE2D4IkViqG6d11N2n+CVGhRQ
         dYwUYOpa68RAXobZ3v6sJ0/lEi3JhKVCRgSVkg2QUcXqlEjo0yThuy84BlH9n5pH/Ik/
         yxNPg3Rx9A0p6IB9KdIPWN1oi2E1CLV252F3GZ2Cy0E6liJoSMjXTK//KPcvMrtfV6pX
         cbaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2DlGbpacISb2Rxwbqbe0T7Qc+DlljmpjmBIWFV4y+aA=;
        fh=Fg/hl5SWD/2WjAse4BHFlM7HCWqhgVyCzcduzlLAXro=;
        b=EqCXAtORFMW8EGOUK+njE45lp+p8ov9zhri5t+VQB6/6oHoxO7NRjUfyE8+GH99b1g
         eWR/wdLrlrPAkNd/05ZcW/kHfo9zferPzGV/qp1EPfvTH3CLXBtJEw+vZ3Yiiv3cvUuP
         CsTCiRNcEfccVqYU5ZKfYG2DIO68YrRuxCtoyI3ZEMZ+qsRnU98Cg8ejNkEP4MjGauvv
         MhuIciwIaTQOWuIXzq/9ZOqCRpVSmQ7+HrkK03vsZbn6+uucG12ijVaTJq3rphP+EUQE
         dOOEtGi8vcqzX8se56FC7d/X3fOVV0xnHBEYY3oEHrlb4tUhwVkw3LmnavNPfo6EjzmH
         JPEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890918; x=1799495718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2DlGbpacISb2Rxwbqbe0T7Qc+DlljmpjmBIWFV4y+aA=;
        b=iapzZwAtpfIy1bA0oD2Ox36AWk/4TdW1325iyFmVUIklQbtk/wK+rYIzwYWjF6WPlt
         YCfIdVG0xAT13d2eLdWA61rDAR42pKNlNFtozOuSwdsyjjoak+JlX1l4V8gvgN0+OeVg
         ARamPeZ3XBvEapWmBFpODs6PgWnqUij5EJYaEujhekpm9f8BYATHliHlgV5/2Vn8a7Yo
         GClupPfIiyikhZitGy4P+QLo3cWv71XuT4MRpRoKtUQKTCHoYUgIDICsDE6QajPmesnH
         eFbfj3tpic6Zj6ZIsNl5T1sIZZJ2sc6HTLKaZv55bKDhNz0sj6zF8srYHuHJcq04zNse
         1jjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890918; x=1799495718;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2DlGbpacISb2Rxwbqbe0T7Qc+DlljmpjmBIWFV4y+aA=;
        b=zeQs8BorgpPAPSaMwZu0pospDKHgosea4gF78/5a+XP3gk1Tale4OhCsRZK48+0Vm0
         KIsCaHWIQfzqcAOf6V0itIrDIzsh9bWVVVzLli7q52MK3jAeWYBRjd8Mdhlo47Yt1KCY
         l8o2jr1CZmWTrhQWDvdFX+qwDyYYM62Si1FXP8a0M1QrU9X6UmcXH/CREqjcsMTD2yEZ
         PMyJrrx+MT20rt7foiu21wYagd29tnP9apeUCoiseqyN1HM+ZG5/Eqincw8B9TSDEgQe
         ilsQWYTEmDmyn+QD2t/vrpjKkWJL0PPMgKfNE5zYLHlIw85IkH2wQP6efib2v7zhwWxM
         6lag==
X-Forwarded-Encrypted: i=1; AL+hErFH32KhlEl4T3Q4BM+qowQ664AXgjVHWOFgFbZj/yixlxX+CZOiRs8rUwSEceoUzxtHd+X1FJzpfJ8i3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpNyoh/WAoEz6pw+GgF0EB2uXNSrRDNjMisXeMFvWXpc4sqTyf
	4B8KU4MrsHeNOdVsjRjX0EKmQB0rjtXS1uErKzMLBnbmcrB469qFIBulCuz1V+RqyeP9WXwB7Z9
	tHSybgtLTMX1ZsNT5lYdFLxLiOMF66prQa6oCn58=
X-Gm-Gg: AZFdTZeHdYpkXQWgwhzf6Q3irajMbzr9m3/wDxPSCEjTknNuKVgcaH6Qdk8Zlp2LYrG
	gHASS7Aa30wusLuKqqrPT8AUnUHIFGH7fo6mOvj91RmH2SzMzI4DBScLAfTTdO+X0XXszog+uip
	DXslQa/njCFOoa+Cc2WhkPBhIpxeaKzQS29xwP00zDV8CbjYFoCfu3Lk5/DI9oDsVSUfJVFFEG4
	DKfsFR49YPWfDNh0AhccKiCOz79bzkG9bTB47s2UygWRAM1GP8Rwpowi2R8b53RoBkht04nMk92
	YNvmy2R4oS53nxdGDBjKvh500OOvFs2AfLeu26KkLMgapKZ1ULV4qx89fgR3vg58PJLV4kKYitP
	lqMBJoMUGETLe0eXGMC6iAW188ley1HsocjV6PrHKAhTVUzV6qgPG59SgbWQ=
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bdcf8aa528mr590940715e9.17.1798890917535; Sat, 02 Jan 2027
 03:55:17 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_56AD485144CCCD09A6C766AF0FC46F590005@qq.com> <8431633F-3B9D-464A-ACB7-96C567CA4264@ndaal.eu>
In-Reply-To: <8431633F-3B9D-464A-ACB7-96C567CA4264@ndaal.eu>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Sat, 2 Jan 2027 20:55:00 +0900
X-Gm-Features: Aa3M54pc1s2u1ZD2tSdBDFs0cB1iVrEvI8f-ASVRxKh3zKUtk_LCZKrLj-gWNxs
Message-ID: <CAKFNMo=oeJvdrmvDjjLqvP168mPw+U_Wvss-0xGsFM3Ek9rUNw@mail.gmail.com>
Subject: Re: [PATCH v2] nilfs2: fix lost mmap write
To: Wang Jianjian <wangjianjian0@foxmail.com>
Cc: "Pierre Gronau ndaal.eu" <pierre.gronau@ndaal.eu>, slava@dubeyko.com, linux-nilfs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Jan 2, 2027 at 8:17=E2=80=AFPM Pierre Gronau ndaal.eu wrote:
>
> Hello Jianjian, hello Ryusuke,
>
> Thank you for the v2 and for the review.
>
> The first results for v2 are good. The reproducer from the GitHub issue
> was run with an AI assistant (Claude) in User Mode Linux on x86_64. The
> base is nilfs2 for-next, 124a4904ee3a. Runs with lost data:
>
>                                    without    with
>
>                                    patch      v2
>
> one msync() in the middle 6 of 6 0 of 6
> concurrent fsync() on other file 6 of 6 0 of 6
> same, syncfs() as the final flush 3 of 3 0 of 3
> 1 KiB blocks, one msync() 3 of 3 0 of 3
> 1 KiB blocks, concurrent fsync() 3 of 3 0 of 3
> no msync() in the middle 0 of 3 0 of 3
> sparse file, one msync() 0 of 3 0 of 3
>
> I have one question about the patch:
>
>    if (folio_test_mappedtodisk(folio)) {
>
>        bh =3D head;
>
>        do {
>
>            map_bh(bh, inode->i_sb, 0);
>
> This block also runs for folios that already had buffers, and then sets
> the block number of buffers that are already mapped to 0. Ryusuke asked
> to do this right after create_empty_buffers(). Should it be inside
> "if (!head)", so that only the new buffers are changed? I have not seen
> a failure from this.
>
> I will test the final version on the Debian 13 VM where we found the
> problem, and send my Tested-by after that.
>
> I also have an xfstests test for this bug. It fails without the patch
> and passes with v2. I will send it to fstests and Cc this list.
>
> Best regards,
> Pierre
>
>
> Am 02.01.2027 um 03:08 schrieb Wang Jianjian <wangjianjian0@foxmail.com>:
>
> =EF=BB=BFPierre Gronau reported a silent data lost even after msync(2). I=
t
> happened as below:
>
> 1. mpage_read_folio() try its best to use page read so no buffer heads
>   attached and set folio as mappedtodisk if no holes.
>
> 2. In the first page fault, for the particular lost page,
>   nilfs_page_mkwrite() takes mappedtodisk shortcut and mark folio dirty
>   and nilfs_dirty_folio() takes no buffer head path and add file to dirty
>   list.
>
> 3. msync(2) trigger log writer and nilfs_lookup_dirty_data_buffers()
>   creates buffer heads if folio doesn't have but not set buffer heads
>   mapped.
>
> 4. If write this folio again, nilfs_page_mkwrite() still takes
>   mappedtodisk path but at this time, nilfs_dirty_folio() takes the
>   buffer head path but they are not mapped so nr_dirty =3D 0 and file won=
't
>   be added to dirty list, then the write lost.
>
> To fix this, after nilfs_lookup_dirty_data_buffers() creates buffer
> heads, if folio is mappedtodisk, then call map_bh to set all buffers as
> mapped.
>
> Cc: stable@vger.kernel.org
> Fixes: 136e8770cd5d ("nilfs2: fix issue of nilfs_set_page_dirty() for pag=
e at EOF boundary")
> Reported-by: Pierre Gronau <pierre.gronau@ndaal.eu>
> Link: https://github.com/nilfs-dev/nilfs2/issues/180
> Signed-off-by: Wang Jianjian <wangjianjian0@foxmail.com>
> ---

Hi Wang Jianjian,

As Pierre Gronau pointed out, the new block that checks
folio_test_mappedtodisk() and calls map_bh() runs even when buffer
heads are already attached to the folio.  This block is only needed
for newly created buffer heads right after create_empty_buffers().

Could you move that block inside the if (!head) branch, enclosing
both create_empty_buffers() and the new block in braces?

Thanks,
Ryusuke Konishi

> fs/nilfs2/segment.c | 12 ++++++++++++
> 1 file changed, 12 insertions(+)
>
> diff --git a/fs/nilfs2/segment.c b/fs/nilfs2/segment.c
> index 34016804af14..b7e238ee3081 100644
> --- a/fs/nilfs2/segment.c
> +++ b/fs/nilfs2/segment.c
> @@ -751,6 +751,18 @@ static size_t nilfs_lookup_dirty_data_buffers(struct=
 inode *inode,
>            head =3D create_empty_buffers(folio,
>                    i_blocksize(inode), 0);
>
> +        /*
> +         * if folio is fully mapped, mark all buffers as mapped and
> +         * pass 0 as block number is fine since log writer will assign
> +         * real block number later.
> +         */
> +        if (folio_test_mappedtodisk(folio)) {
> +            bh =3D head;
> +            do {
> +                map_bh(bh, inode->i_sb, 0);
> +            } while (bh =3D bh->b_this_page, bh !=3D head);
> +        }
> +
>        bh =3D head;
>        do {
>            if (!buffer_dirty(bh) || buffer_async_write(bh))
> --
> 2.47.3
>
