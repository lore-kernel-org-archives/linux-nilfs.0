Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234552;
	b=E7imGF+nx8xKEFwcMgcOmKt759bXVIwk9jtUHqtjAPuXhzXolAUbT6uWbKJrLeBtiiTB
	 IVQ608T6o12w3LXtOOQOdyk134o39FITl0UXRZc+gX10dvuBho67EDOki8g5Lh0VvtqrG
	 Uo8RAOgevBq4AJbOMapMtd06LjxvzW+oUCvSzHmPQj6aqDn6tiUsIy73S5d397PJgOnBS
	 rIWjG+GO58abwo59wl+fEL/mBKRjaJ6yQfQeQjWfrit/hGj6HRjPqTTh35i3IZzBeFbov
	 3NqGJjKf9bNuUQNzpSGnHJjQBuBf3hamxQ0Pp2Kzt/vadfrwXlcAHfv8sqkSI6SuBWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNAnJESkPWfkITlo2v6e4Qf8wOkdie4ngUtKFBrAaV0=;
	b=SdfcEriNI6bCeHuPV65jMwTKdlkhd1rlYvsseRgGusPp1rej+Y4M7mGdqtx3OZxYfN24
	 /w6ziC4tK0wJoYGULlzAP0UkFhmNGkJlbq+4ONnM6QFEpFLGBJkXiJ9QzOMUlI/5LZaNz
	 qDVPE/Zan6xICWv9wG+p9d0JCmCiwOySfyG8b13LK3fh8DQa4HUFBjWpfKg6iFP61frxB
	 iVZK+cXbPjoRW1g/fP+54Bsv58RgpXC+/hG1Z0Td7IGLVBXQzwQH814vATmdHuJnOf9t8
	 64ab8KjlKTK5tkaEc1324yr5jaw86KPc9pKb284sSuGbhxYFz281UbVZP1AMshS5zCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hh+YAZE/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928B6606A322
	for <linux-nilfs@vger.kernel.org>; Wed,  2 Dec 2026 18:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 928B6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hh+YAZE/
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso124949285e9.0
        for <linux-nilfs@vger.kernel.org>; Wed, 02 Dec 2026 10:02:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796234550; cv=none;
        d=google.com; s=arc-20260327;
        b=Rk+nahip1ufgTeaxSul/1sXyXVeaIp0sQvFkAwnjZsLa+AdpzJmM6iSuVgONYnx9B5
         MUz2BAc3U6H9MMjZlVB51dZZgL0dWFMogA9Wq0r9lR88qC2IKZ7yFT5rrxRdbhPMUJcU
         TEF+ZQ46WviVsRkTh16/BIVO79bhZIhbcVlER6M3+XukP2IG07JGisILcahLhZ65Qs8e
         t7994shcEJ1v9g7y37VB7KYxa/EyDgnrMeiWoKvwNjdrSAF16ozO7ymjfklVxqrjZ/s2
         f5euKfzN7xHYO9CPfQMIqYYD2u3XXw63F2DWcXHsZymfrPRXiomn9f13dAOWkf//IIF7
         zJLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNAnJESkPWfkITlo2v6e4Qf8wOkdie4ngUtKFBrAaV0=;
        fh=LR6KYWFwJW1jKY2jF3XZQa97jP3TZKsEgO5pPx1ocBs=;
        b=dewR42h1mTfdgIWeTDnhldSjsyxCKjse01GWt4bDo12iJ/RRaxG6Iwg4v3wWUN8m6S
         65SChSQUWSKOFR707c6uoiuI5kJN01oeMvSfmzqjef3OvOX8tdh2ucESvdX7vjSdQhj1
         17IxRwtpVjJI4Oe9eim2QMpccrudUjpF5qyfGlaCSQxZCamM2AJWdvxy8QCm6zD4RH4Y
         +EDg7BnW2kztBiwIl35vYxQxUJ5Oxak/D5mYU1fas+TbPHBdRexKd0wqNcgW1uc+93i+
         KCD229D9uj4Ea4cDjJGh3uJ7+XFcuwMyD6CzaC/pzEH3yJdoyJQd9w6D9FZlquT0+ZNI
         snfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234550; x=1796839350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNAnJESkPWfkITlo2v6e4Qf8wOkdie4ngUtKFBrAaV0=;
        b=Hh+YAZE/fgk5zG7ZFBagi99n6JkBDnPPiK8qfiCruMI3Rvuij4+vw2TRbJSIYHl9Te
         z1lWv/rr4hY0J/LpHlBB6Rt0+rkGRYv1SGUxQPPfRsbCJ2g6FcHdBiRcOJq1vEeh9vxu
         KWmrbWbLEQnAYg1otQQBPP5klxfYAscE5CKwTAhJqRlj6cs5vYp0SkC9jewqv2AmUC84
         9sqFB3Upx6xNoArrJRdcDNJFbv/TPDoC/RwXBDCm9HY64LklwzkXKPGxf/SeMZSBh8XL
         /KsYot/ggdAwgMSdyxJsuO5UVahkiTNLvJbH+Pvgo1EdBqf2ZNAbsC/NZSD453JUOtR3
         N+ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234550; x=1796839350;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNAnJESkPWfkITlo2v6e4Qf8wOkdie4ngUtKFBrAaV0=;
        b=UB3KJGKXNe+Ch+LE1/YMz/6DimoKdNgzEFlr4wrRmnoMTK+RzidnhKHIwn5sPv1/gX
         XQYavWIfCRT7cKQ6XraRYchX6eSiNOiHiYCjhizx61VHCHomecK+QT2QL9evtIqHGwFd
         mx/tS1ih+ZVtI9b4iYL55e+1RZxkbpxVReW1BiNOqOkhNLGYi95OA8aJ4cIdVJB35iNa
         JXwrtF7vX0XBlfIkUFglAD1kY3W22yE9wi8PjdW+I3Kp5SgPwaTsLPr/xc448P285zuk
         7OfMJWexb7v7vzxQt7nJDJ5sRPrNhN0tM/P6lSZ0BOXzxsruw07UQFrv+HYfI61oz8HN
         /4eg==
X-Forwarded-Encrypted: i=1; AL+hErHUn6k32D1CGp81pNrOAl39ddcETtd7O77yGm/9WbZgfKm9V6sY3uvNPYogoynhjc47EFI4Ivwy7PlgLg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+h8COXHUy7aoXXxIBW1QYMFCTNRQrXQlQPP8sncOoxMFKtkn6v
	l+OfG14bdrskM0CSAri8uV1Lh4HG+q1MEf8KRrN+ZBm/fC+xunNJtiQbsWpWEPsLG8+uJ95xbl3
	m8wzYXcpO+IQm7RvEIUrkfwGdi3gAIeU=
X-Gm-Gg: AZFdTZdc14L0n5qEC/Zeb4hs3XldkXNxcSF87dhGoEGxx3fvndYr3xeB6+oIU/bL8So
	WBvts7SP3NVqi/PHAjTjW50YT6CJLSI2aRK4nCxVEOjpNtUGVqExgIsBEi+x+JkXArOQ+lFH+Go
	dl8boSF7oD98wAKYxk7RMcllnjLEnuHOu/X5pFtI+3KGsCm8pE7qczRjAqxw7uegLXb7G0VwvOo
	bXVcZp+MsxMn+oKdAhHRygujtJSNM/x95zUOI8KU1ialNjUuAi5P0+JV0/MYWeJt+xd9FXNirDe
	zJkArybM5JzT22xphlWu/zBZREDzeCESPJB/jw7y8ZewB7YNXyNVgWIuD1nVH3VjnCWlXF9yRuV
	2cWCr6uSLWIqDrNGnqYT/OZ3tinhGuxomn2hLiA==
X-Received: by 2002:a05:600c:5306:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bb887c994cmr765230445e9.2.1796234549655; Wed, 02 Dec 2026
 10:02:29 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202031533.1665444-1-ericcurtin17@gmail.com> <20261202031533.1665444-7-ericcurtin17@gmail.com>
In-Reply-To: <20261202031533.1665444-7-ericcurtin17@gmail.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Thu, 3 Dec 2026 03:02:12 +0900
X-Gm-Features: Aa3M54ooV4BcrxbM1Kg9KC5eMK31mbexizIGZlCZ7P3i1aaldraQSkKuASkOGDg
Message-ID: <CAKFNMokNiowLHgz-P01vteozchuOiwqUpAUth0x5O4Q1H8H4OA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 06/22] nilfs2: Test PAGE_SIZE at run time in the
 rec_len conversions
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Eric Curtin <eric.curtin@docker.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, linux-nilfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:15=E2=80=AFPM Eric Curtin wrote:
>
> From: Eric Curtin <eric.curtin@docker.com>
>
> With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
> constant, so it cannot be used in #if.
>
> Replace the #if (PAGE_SIZE >=3D 65536) blocks in nilfs_rec_len_from_disk(=
)
> and nilfs_rec_len_to_disk() with ordinary C conditions. The compiler
> still removes the dead code when PAGE_SIZE is constant.
>
> No functional change for compile-time page sizes.
>
> Signed-off-by: Eric Curtin <eric.curtin@docker.com>
> ---
>  fs/nilfs2/dir.c | 14 ++++++--------
>  1 file changed, 6 insertions(+), 8 deletions(-)
>
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 7686ca9228fc..afc05387f946 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -38,21 +38,19 @@ static inline unsigned int nilfs_rec_len_from_disk(__=
le16 dlen)
>  {
>         unsigned int len =3D le16_to_cpu(dlen);
>
> -#if (PAGE_SIZE >=3D 65536)
> -       if (len =3D=3D NILFS_MAX_REC_LEN)
> +       if (PAGE_SIZE >=3D 65536 && len =3D=3D NILFS_MAX_REC_LEN)
>                 return 1 << 16;
> -#endif
>         return len;
>  }
>
>  static inline __le16 nilfs_rec_len_to_disk(unsigned int len)
>  {
> -#if (PAGE_SIZE >=3D 65536)
> -       if (len =3D=3D (1 << 16))
> -               return cpu_to_le16(NILFS_MAX_REC_LEN);
> +       if (PAGE_SIZE >=3D 65536) {
> +               if (len =3D=3D (1 << 16))
> +                       return cpu_to_le16(NILFS_MAX_REC_LEN);
>
> -       BUG_ON(len > (1 << 16));
> -#endif
> +               BUG_ON(len > (1 << 16));
> +       }
>         return cpu_to_le16(len);
>  }
>

Looks good to me.

Since linux-fsdevel is not copied on this individual patch, do you
expect us to pick it up through the nilfs2 tree rather than merging it
together with the rest of the series?
Either way, feel free to add:

Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>

Thanks,
Ryusuke Konishi
