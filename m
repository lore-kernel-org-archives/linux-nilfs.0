Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667156;
	b=erQFq4nfBzM4Yp4/t6YUEnYhUilBT2mYRZiWhwziEqJq56I+ojZ5k+LpaQXWtAJAAGLp
	 4RNeuUxCDI3L06zYFyEXOMwVkWazQxjOXh89UO0xOXap52xli4fAvhyczRCxqwMKMClre
	 SxSowWGHgxH0KWc/FG9p3QRvZwCG/BJSuDNKgHyUtXOWPVyQRtN9oMfuI2JDeuF80oXFx
	 RCkpqthzyfBKUsesm008jykQojgqMSQpVMCN8W1tRcYiyBNor4oc+TqnBoZI9c639BN/n
	 K5NXJa3I05D6GZFCnGo0r4iZi+KGAhtvpqGYJi4Is4o9InD0A6tH7sX/KIUO6wP7seA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=981TqxsptzLhALWz1Q8UuyJv0YK2HMEGqY68ZVmYGOg=;
	b=VvuEVa5OtPEeEyEi/CBxyyzCvSLq8IOpUARtB19eYctXZBKwiAQTRGyXetMxOjJ1PdbW
	 mc70KWyic+859aezaBcArF1yxHQ6bEGc8htpnaLMn2aVqbjVM3Dv2VdoV8LxNjAPvz2f0
	 sQuRWNjwqZe9xZOm54f2nSwkP5U5QlSxeeVDBPWvHxaBpbrMDSZngAMBVpIPUSMGwXGvd
	 vlh7RRC2yCJKhW+QShIMLGAEL3DMkFNFDs+uTX8vE9BJbOZcZ9Ua4R/m9/I5V8+2ww1Kb
	 L+7ouxYFBRWUF/7ybsRrpmk8TIwQUK2xtGDypth9b6VnRQRc9C5FDW/5NzPANhd4nmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p34lNu+A;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172CF606A31D
	for <linux-nilfs@vger.kernel.org>; Mon,  7 Dec 2026 18:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p34lNu+A
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b6fc6923f7so25721397b3.3
        for <linux-nilfs@vger.kernel.org>; Mon, 07 Dec 2026 10:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796667155; x=1797271955; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=981TqxsptzLhALWz1Q8UuyJv0YK2HMEGqY68ZVmYGOg=;
        b=p34lNu+A1Ko8Z6J9+j6w5FvZkrezHgaJLKpqM9OytFNYB0SZYqAMpcG+MDKMa5ONFM
         EqI34JU29UKJ4Bo0vt7ykVh8GkDeDh3j/pxSfCm17qjiZTVLnlt9cIfH3U8wXN7geXM0
         0lgQ6ht5wAfjv6HmppnXria4l0IMp2PWolWNkttrSSlUgYDzU401X3aFYssBui+sWaCg
         aQknaVl2lvsAcCRZ/nHQAbym9NtrVNpH43+zhMZdAgmjAnl4tekiIOyq4QZ6ONVILbEb
         vE1VgTOJ8jEO+u2cC+YwnCCTtIa+2RltOi32OPz9TS135VJQSVCPG8F4YUZL1rSE0QCY
         eTTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667155; x=1797271955;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=981TqxsptzLhALWz1Q8UuyJv0YK2HMEGqY68ZVmYGOg=;
        b=XmtUQRoKVyalRZ/3NyyIzKe7WH854xJTRQyXUI21WeUKQK5ecitf8oPqM2pB3rMDcZ
         F9p8jNpxqBcGCAhlbGeoQkSw+BJ1J42A/0blk3buE3/8IhhDelgAkRhid/0NAM2eotak
         Ix1DBPpMcDCc3PffmBqI0UPF7QY/csilbNmeU+sZU8glPu70ePhQQpF+14v50qDJw42x
         9u6wgIFsXX/jKYld6yiAGkthraOirAcbfA+07ymFyAaIPrhVKfG3p5NF2H32lU5j3FRC
         MEKEms8qBzxtmLQ5YTOQk6/tk11lNsD824eZskh8QmxD48KsE7oC3uiU4DRA8SiaHGrb
         NAcQ==
X-Gm-Message-State: AB4q+uF7y1Hz8ft6UyG1+N84ngwzjvQYM7+YQM64+7z9sgpY/ujK0zUH
	l+1CW0oKsDia5o4yHW0w74/XDqpWVx3Utiglm+7bj41jcyNSSrNxAuTQ2MGBJ3dncHE=
X-Gm-Gg: AZFdTZfixiY+1vModqWzuijp6BZzWZ6e2QBcyM9O8L1KfkysbSctgUwk4m8c4VvHKzs
	sGyJHKYsR7sbsx4nXzB2cje8bBWvOfzibYuSlG9Ai+79f/mOFxaaa9Y6HhC/hihC1VxtoxV5xhp
	W/INDbGE8A0//L7wseZKy0ZJ3yDfxMehTh0sbMc9q5+fQ5IrtiWCnTwCdV2QlPtp7MkA4dWuySn
	3rF1HUieJIgC96nXaLzhv40k6YAEeYIV5ifRqKLTmMI0QU3EV4A4SR1oTqIYcQajM2JkKJ6AoTE
	CPe6/vV5t2jgB/fsp+n4SbFWlaOe05SUy7N8Tripxfh8zyPH/seejZsUkDxPFJZ+d/GjU0yatF+
	8QrhmBnyj55aoXSBi+cs9PiMuWJOxgimTdXP6+WS2llUtbiEpqXvxJT4+M5hoTz7w2JO010+Tws
	D2mTYkA2UAsZMOirdsin0+RWHCw/CjbZNmWDfIwBR+fA7Qq0MmfRrA9WNJut/S6yYpvepVPvWkL
	Jgv/T0nPiA8B8QPbWYk9yB3ypupLMhb/gDp/64pgUUDXRDkNFO0ygN07bb1B+IlXUe1ULPeYWf8
	7KjcFNywnBJA5EBNAF0ph/hIrB8V/Tv/8rOvoPPsfy/PM6DgKvxA2av6eivmRRd1///TimgEf6Y
	brofEqpnMEcFTb8hB5tTPfZpPSvmgmxYXF9a/a7e2YUvbSQuMtaDMlsPChqtGaDEwCSTyMqvIjm
	IZIly1taJasK5FFs4weWo=
X-Received: by 2002:a05:690c:4cbc:b0:8b3:35d2:c49e with SMTP id 00721157ae682-8b660e157d9mr50323387b3.68.1796667155006;
        Mon, 07 Dec 2026 10:12:35 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:e6ca:1dec:7395:65b5? ([2600:1700:6476:1430:e6ca:1dec:7395:65b5])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086625dsm49177707b3.14.2026.12.07.10.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:12:34 -0800 (PST)
Message-ID: <b54c1d943726551072a63dd63a9b490f7b9e5752.camel@dubeyko.com>
Subject: Re: [PATCH v2] nilfs2: validate segment summary sizes before
 recovery
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>, Kyuwon Cho
	 <kyuwon.cho@skku.edu>
Cc: linux-nilfs@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 10:12:33 -0800
In-Reply-To: <CAKFNMo=x9wOcaaU=onYGB9JsCt2kboNXLT4BtOhgbdfQ5=7eFw@mail.gmail.com>
References: <179653694340.214440.15590580887677535982@skku.edu>
	 <CAKFNMo=x9wOcaaU=onYGB9JsCt2kboNXLT4BtOhgbdfQ5=7eFw@mail.gmail.com>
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

On Sun, 2026-12-06 at 20:03 +0900, Ryusuke Konishi wrote:
> On Sun, Dec 6, 2026 at 5:04=E2=80=AFPM Kyuwon Cho wrote:
> >=20
> > Recovery trusts ss_bytes as the initial offset into the segment
> > summary.
> > A corrupted value larger than the filesystem block size reaches the
> > BUG_ON() in nilfs_read_summary_info(). The ss_sumbytes field can
> > likewise
> > place the recovered data past the logical segment.
> >=20
> > Validate that the header fits in its first block and that the
> > complete
> > summary starts after the header and fits in the declared log.
> > Document why
> > the lower header-size bound permits the historical format without
> > ss_cno.
> >=20
> > Fixes: 8b94025c00f9 ("nilfs2: refactor recovery logic routines")
> > Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> > ---
> > Changes in v2:
> > - Fix the NIFLS kernel-doc typo and document the historical ss_cno
> > lower
> > =C2=A0 bound before validating the segment summary size, as requested b=
y
> > =C2=A0 Ryusuke Konishi.
> >=20
> > v1:
> > https://lore.kernel.org/all/179621427629.2668950.8242567196312880856@sk=
ku.edu/
> > Review reply:
> > https://lore.kernel.org/all/179643157802.1720721.3384841973123776085@sk=
ku.edu/
> >=20
> > The issue was found by an LLM-guided test generator that we are
> > developing as a research prototype.
> >=20
> > A reproducer is available on request.
>=20
> Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>
>=20
> Hi Viacheslav,
>=20
> Could you please apply this patch directly to the nilfs2 tree?
>=20

Applied.

Thanks,
Slava.
