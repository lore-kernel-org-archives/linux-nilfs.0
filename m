Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798811349;
	b=DO91f3L4wMkqBjuR3iQRfssUQf+5bDVkYNlBzUX5F6pe58Fc2Wnk+V6nqo+kV4kRrjp0
	 JOjYVTNMoj93RloWqkUwwy2ANisq+OaWq7bH6WuLOTxw7O4JW8Pw2B5uFEOGcN2bIFDPh
	 xGI8gRzS3TQ3wE11R0gVmThXHeyGGjpawyxYZfYHUIwcSRZf4Oz1cnVzq77EU3WEN1neQ
	 heh4NUqaOcvdDlYmSeYzTuH6ARSKidQXRDTH1WcEIRniVSnW5c9tLNLQGVuFJkZ4n4qKy
	 fC6iZGP73NpjnPxT66B6KAlg7PW+3CR0Zqb1e8qCM8r6MHe8qw00B49Q0Bh09zONjpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tGogYieQlwpg5J38YQmpX7m5G6o3ws2h5NXjaUnvkaQ=;
	b=TnQwvD8R8EK4iPc9u5rZdUEa6x8AUbg9jHihYCnSaN8U9pLPbNj1AV3lURTNAEAuAk6T
	 6K/HPuafqlJTb81YPXp8qzg/NFa9vqs86uW+22LpJy2n/IY/14BsXBugcFB+jahZ8x5bk
	 ggAvXBZclsIrI8bkUWtxSVpadQ+K+onph4LFLSvdEbFfdETnaBJcPzUJHobCccaXeyvj1
	 6ZAkG0qTYpd99VqXajlsslNG7XDzphgcEY/AO908lU/A8XY3DHCH5zyv3G0BP2OQQjed0
	 Wjxt1E/ii2QGjqLycGfEBfpXymhclNP87XQa8DKObZnvFVDCjG0wza1SOFBlow4jQ0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvfruIkw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369FF606A31F
	for <linux-nilfs@vger.kernel.org>; Fri,  1 Jan 2027 13:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvfruIkw
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f16819c856so3471976f8f.1
        for <linux-nilfs@vger.kernel.org>; Fri, 01 Jan 2027 05:49:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798811347; cv=none;
        d=google.com; s=arc-20260327;
        b=ZrVNbqfcnKsO1Qthi7lTSh4DWql9S8jfNRnKVt3Gq5Pa9lWddpG94Qw2ZOlAiRrOc0
         eahWO/y2FbfIx+NHqdqQ0DdO5Fy/wmn//Sxyp0WB72m3gw84AFbmlMkxV7WKwTB8XZ9u
         v8qEln0cs/MHn/XC/AGckgvhRjL3HCrCjyMdtJhPxKRqU8AnGMbZJ+PSt1sY/yq2oo1m
         4E1M78BgfPRd8V/KjpPebsRZBG3UlIae/VTqG4Q3rjiTgf7gCzzO4wX/q2BYM+xZzu02
         hJLkUtU/x3v7ieTT2opUnbvj/mfgp54wTQIEPu/yw/w/DlFYyAiU3RbCEtpVTqHokDTl
         gFIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tGogYieQlwpg5J38YQmpX7m5G6o3ws2h5NXjaUnvkaQ=;
        fh=2Wmpe/DXYA5Mig5fj2Jq0arZVrqEmf/Q2FhE0NpSRGI=;
        b=alzP91eiA9YIoL+dfWCIh5kqJwi+TDaQLFjhEEe1n76LfYKmyZ4cSj6zCMe/9s2QcS
         IiXKzynQw73UPSgyYFy9j0qWQrbRRKn/3Qr77vRB273KDL6LXhL7MHGuiCaQupf/WrZO
         8vkKXXVpYBppmxaQmgvU5EgetyqYQg2UwT4/F6fT3cfGewAYT9aPkMufRuwonnc6wCv/
         rApMXqm6IsdZZPC9GXfpojcF8yJ9P5ukzZ8FUycPPj5dVYjSENVC9gVTWOSInqhHwvnU
         DhGY7+c3h3XD8fBh7FFzVsnIxUgmbFGLnbX3o0zV9epol8+OgPE3JmEapOqrcnIHSX54
         PW/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811347; x=1799416147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tGogYieQlwpg5J38YQmpX7m5G6o3ws2h5NXjaUnvkaQ=;
        b=fvfruIkwXpOm9As/p89kOAUZT8DSt+j5XKwQWSVmwZuCgyqtgLOuAWRdbtn+GPrh1b
         9jWlz7dVoP6eWdok+2T+/30IdGS12kShFreAu+L03T6p8Zb0QgARh5XAhVWsM1lNUMC/
         34eCFg7XHiCbBDzdiv+XjZsaY0cJhtBO9WmkSYrHtU8GzV6IfKlfaWonzM57t2QMCma2
         jHVW7m8UhNV1iAl0pGE9vwXNZwC6e/xP4UPixR9/PnPpBBSKQq4oAnfEX/nqiuc8auCu
         g9DourcH1+ywq70JhKz2TIXpRL+oV7AxmaFL2M5E9BtiM0/5HRfD7cJR9JfSC5CfLMuy
         KeUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811347; x=1799416147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGogYieQlwpg5J38YQmpX7m5G6o3ws2h5NXjaUnvkaQ=;
        b=RkUp+LAyUgYne9be9lPAJz+njodg/q5TbgrG6KpEP+hoEvLfFdt3rEnT1MDZTw6Z14
         GTgju0CyqkRWM5l7Yhib5Dpv4nP6r1erT9TmGJleivplFbsYQ1rb7EsjdJQ+DRbEGLOt
         LmEIcufWJPVb9mkZhtDrTbWJLN9oQsSF0oeCPcdpp3sYY+75Mr4hiLMMqAeUil/+R5CH
         RZKHAmP4is0Tv6UseESKsAqdX7PAoDY/rNtMDG8uWAzPakNkGpoCde8QBwLAGIspFTDs
         kEVqMfI+1aoy4a5Uz5dOZSpZBNFkqt8I6v4qiFCUL/9g6Tp3ElDkOTKs4s4Bq/T6qxGc
         bJ9Q==
X-Forwarded-Encrypted: i=1; AL+hErGYizZEx+G5iN26SFaGSjhsK5TrZi7xWyPDgic8ihUCcmzMuDOIQUxg4hKBdbLTggtmfPKxE23fwLFAUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMyJ2GHZWNwRcbZ8mm7vnR/PqcnBDUjO6DaGfH8yobJAgbb7dY
	GgkN7+o8QAX7ODMQsw+al67+XycF0T4NoiEQFKzmePhCW4fNBp3gHv4NXE8r6vjzyPWBHv/iJ1P
	hvRXZEKLzcUVsXRRkJwVbIw8HhFdW0T9kAMBPyyE=
X-Gm-Gg: AZFdTZdCN9QHSHvfqnVq60ao78aimr/6EIOc/dl7PqO3IRxPwT9SqOFR6iWdTET8lcF
	bs9tnCkqrwYL6pDHatMJU9/IX+CLHSS9X9Xa8T0nQ4kxCA90yKYNNU5XIz4Svgx8bC0U0RC11mS
	SPPb9HHScICKGz1Ky+53gZ61PtpXLvsDSIHBmBmPKj0z88ky8E++cA4SLojBBsc5iz06amCwZ9P
	/QyojPmMNgvNSek9oWugbK8aIamWZMOooN9XwmwpgXpCbyei9bhR+MymcNjIQuRC1Rc3POUpxbz
	QXJgi0PtnIIb9ZW8MVWVRa0pnsKtp6A/w6GMfdB+L2VYA/fK+3vnObOcUwHXU+0TLUrbVG+KJK9
	3fqW9pAKiG/ElBJwXWU0icvPwCCmN3s0bsiW0j0R0idtlCw4NOh2nM5gXBYY=
X-Received: by 2002:a05:6000:4702:b0:4ef:495a:396e with SMTP id
 ffacd0b85a97d-4eff7a21c2amr57002519f8f.5.1798811347353; Fri, 01 Jan 2027
 05:49:07 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_7B5E27ED9E8ABD3D10F5656CB41AC52BB107@qq.com>
In-Reply-To: <tencent_7B5E27ED9E8ABD3D10F5656CB41AC52BB107@qq.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Fri, 1 Jan 2027 22:48:49 +0900
X-Gm-Features: Aa3M54ozWW0ul1LbPeo9pC0EM37XYAF4gAwaV7XlvK0iUAYybtZTy7-DDURa_Xg
Message-ID: <CAKFNMonppi7jWQMkathB65nqWxcC4QujstAUwDAzPiec0=yFuQ@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: fix lost mmap write
To: Wang Jianjian <wangjianjian0@foxmail.com>
Cc: slava@dubeyko.com, linux-nilfs@vger.kernel.org, 
	Pierre Gronau <pierre.gronau@ndaal.eu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 12:27=E2=80=AFPM Wang Jianjian wrote:
>
> Pierre Gronau reported a silent data lost even after msync(2). It
> happened as below:
>
> 1. mpage_read_folio() try its best to use page read so no buffer heads
>    attached and set folio as mappedtodisk if no holes.
>
> 2. In the first page fault, for the particular lost page,
>    nilfs_page_mkwrite() takes mappedtodisk shortcut and mark folio dirty
>    and nilfs_dirty_folio() takes no buffer head path and add file to dirt=
y
>    list.
>
> 3. msync(2) trigger log writer and nilfs_lookup_dirty_data_buffers()
>    creates buffer heads if folio doesn't have but not set buffer heads
>    mapped.
>
> 4. If write this folio again, nilfs_page_mkwrite() still takes
>    mappedtodisk path but at this time, nilfs_dirty_folio() takes the
>    buffer head path but they are not mapped so nr_dirty =3D 0 and file wo=
n't
>    be added to dirty list, then the write lost.
>
> To fix this, let nilfs_page_mkwrite() checks buffers first, if fully
> mapped, then go out, else takes block_page_mkwrite(), this will set
> block map properly then nilfs_dirty_folio() works properly.
> if has no buffer, takes mappedtodisk path.
>
> Reported-by: Pierre Gronau <pierre.gronau@ndaal.eu>
> Link: https://github.com/nilfs-dev/nilfs2/issues/180
> Tested-by: Pierre Gronau <pierre.gronau@ndaal.eu>
> Signed-off-by: Wang Jianjian <wangjianjian0@foxmail.com>
> ---

Hi Wang Jianjian,

Thank you for looking into this and proposing a fix.

I understand the situation.  However, rather than modifying the bypass
logic in nilfs_page_mkwrite(), please ensure that buffer heads attached
later during log writing have BH_Mapped set when the page/folio was
read per page/folio (e.g., via mpage_read_folio() for mmap).

The PG_mappedtodisk bypass logic in nilfs_page_mkwrite() is correct.
By design, nilfs2 allows mmap writes to proceed without buffer heads
and defers allocating buffer heads for those data pages until the log
writer runs.  I would like to keep that logic intact rather than
working around it in nilfs_page_mkwrite().

Instead, please handle this where create_empty_buffers() is called for
data blocks of regular files that can be mmapped.  Immediately after
calling create_empty_buffers(), if folio_test_mappedtodisk(folio) is
true, walk the newly attached buffer heads and call
map_bh(bh, inode->i_sb, 0) on each of them.  Passing 0 as the block
number is fine here because the folio is already marked
PG_mappedtodisk (meaning there are no holes) and the actual block
numbers will be assigned during log writing.

Although there are several call sites of create_empty_buffers() in
nilfs2, nilfs_lookup_dirty_data_buffers() is the only one used for
regular file data blocks to handle this deferred buffer head
allocation for mmap, so only this call site needs to be changed.

Also, please include an appropriate Fixes tag and
Cc: stable@vger.kernel.org.  (When sending the patch with
git send-email, please be careful not to send it to
stable@vger.kernel.org yet.  This tag is meant to have the commit
automatically forwarded to the stable team once it is merged into
mainline, so there is no need to include the stable mailing list as a
recipient of the proposed patch.  If you are not confident about this,
you can omit it and I will ask Viacheslav to add the tag when applying
the patch.)

This bug appears to have been introduced by commit 136e8770cd5d
("nilfs2: fix issue of nilfs_set_page_dirty() for page at EOF
boundary").  Before that commit, nilfs_set_page_dirty(), which dirtied
pages for mmap, always called nilfs_set_file_dirty() when the page was
marked dirty.

Could you update the patch with this approach and send a v2?

Thanks,
Ryusuke Konishi

>  fs/nilfs2/file.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
> index c5d09c48b068..a3df20897d2e 100644
> --- a/fs/nilfs2/file.c
> +++ b/fs/nilfs2/file.c
> @@ -78,11 +78,10 @@ static vm_fault_t nilfs_page_mkwrite(struct vm_fault =
*vmf)
>         }
>
>         /*
> -        * check to see if the folio is mapped already (no holes)
> +        * check to see if the folio is mapped already (no holes) if
> +        * folio has buffers (since nilfs_dirty_folio() skip such buffers=
),
> +        * else just check the mappedtodisk
>          */
> -       if (folio_test_mappedtodisk(folio))
> -               goto mapped;
> -
>         head =3D folio_buffers(folio);
>         if (head) {
>                 int fully_mapped =3D 1;
> @@ -99,7 +98,8 @@ static vm_fault_t nilfs_page_mkwrite(struct vm_fault *v=
mf)
>                         folio_set_mappedtodisk(folio);
>                         goto mapped;
>                 }
> -       }
> +       } else if (folio_test_mappedtodisk(folio))
> +               goto mapped;
>         folio_unlock(folio);
>
>         /*
> --
> 2.47.3
>
