Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775406;
	b=W4d7Ezc2BJUyM74Ot3kcA+8jLu74zCJhln+R/5uJ5E5dMzFw+qWVOWEB8CPSyisgj7P+
	 DizqlJeRjdXAROvYvmXZgvG0FkN3l1DC/uVLxZzT3GjE7d/YexR5/qC02eh2rArrPLL+A
	 D6cHFgNjTLOWYK2TJ+lOjby0UVtk2uzsE8s16PFmJBJwhQcGDPGZ+nLkCT3+aPVWKOik9
	 Oz7KgDWJ9NasmSw2B/qJtBKltgYtH6m+Uw3CcBteIGpVyrkkzpxumwIEni9YCqPJnQtPi
	 K5RWwdoYYrn6ea08ZJEBBnhxI/ZQ523NMzP/hedPmmFQiFZbUr2dvVfipOiNS36fd4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775406;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=zn7kI5Q7pUgh18vx6GjMl2uA9gDtqeLQgBCxZj35VZ4=;
	b=tR9cn/1UhLM45w9TG59Xe77+hwwX3jxjG7zNEx/6WYGPe8rmWUYxbFZXiuIOmyXBaK8Y
	 5J60v9ntiw0nQahmWVU6O2Nen4UwtXNd8vesQT2t4Asn6Wr5azP/bX3DgsF03rDfq+utA
	 GsSb+Z4DJdDU+P/qqqkVR5fGdebMF8j9b5JSLhuKuYTApORaEy5LqnwA2It1vKG7NNE9R
	 h1yMuL5Q6HOqxwmfJCrktmZweXJT/kF3AuP6BMpKdXzTozXffCbOvdAYiCcyFguoANxTV
	 aSQu5OfIDo1zAw647JVkR1sbBXzR6ZC71V3PXKIDSIb/H4ZIxEDw2gih2FrHj0LxEQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=AW2EhTem;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76377606A31A;
	Sun, 20 Dec 2026 14:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76377606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=AW2EhTem
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797775378;
	bh=zn7kI5Q7pUgh18vx6GjMl2uA9gDtqeLQgBCxZj35VZ4=;
	h=Mime-Version:Subject:From:Date:Message-Id:To;
	b=AW2EhTemVAS/e5POKxc7syrRtMwktJzfWdE833WPJOHbGSZ/0tANSEqr0V/OyxHpf
	 lS6XYt13iD9ouFo9UUpuqgoKYAaQTqtI8077mweuuWv7aX26ES82nQnaOStngAa+2r
	 vxhU1oBo6Wsi6kg7wFEqnuWjKM752Yziy2+HMceo=
X-QQ-mid: esmtpgz15t1797775377t366df259
X-QQ-Originating-IP: vbtxN52fHdUYZmQYxLSTH49TKHrizpbS0cXFGFtoJeI=
Received: from smtpclient.apple ( [202.120.234.212])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 20 Dec 2026 22:02:55 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9596589094353067665
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [PATCH] nilfs2: fix use-after-free of ns_writer on remount
 failure
From: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
In-Reply-To: <CAKFNMonP14OSp5MBi09wNZy1x1V2uESvYTjKy8waQCz70OpN5g@mail.gmail.com>
Date: Sun, 20 Dec 2026 22:02:44 +0800
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
 linux-nilfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <9C5CC2CE-EFA2-45AB-AF39-C8D4D984347A@m.fudan.edu.cn>
References: <CB9247A8165D975F+20261219151202.4027873-1-huk23@m.fudan.edu.cn>
 <CAKFNMonP14OSp5MBi09wNZy1x1V2uESvYTjKy8waQCz70OpN5g@mail.gmail.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: NyTsQ4JOu2J2YJ86SeDxRXVNsiYWbN0p9mgZ7D8+uuPtFpHqPLFOt4Fj
	QNLxReLNrlPCnxxAh4tg21KnDuDxBi0uDhc9SWhhXsO5xD6Hzc3yO4pOPDG7Y+nqGut0XU2
	2QBR4J+6j0z6IqBUkPTqN3XPF2/Rc0kWAffUxoks1a48TFP7AP+njyR83DuQ5MCxP+yRKO7
	Rvaa5DFXNqrgtxwrju8EEe9o3eo10FzaUiExFaTxaCP8aX4zDLRaXaZaksM9ERMbdNnt6hx
	sli5pH9m/T2H4Yp8haO5Paz7WBtVaccVGx/Nwa8bNotqa/k2uZPyadRbtMDe9GVV0BH0sOh
	fSX99cgMGDlTUVnt9r7AyjTUenqPFFMzwlJhRXxjfc/sGdNI3AQbE8hVb5W+r6utIr5NfmM
	WT1W4q3C66frMXB3tn516uikKyHimSNTjHUwrt+U7IVN5AHoSWioDZkQGlYpKSzWIazsgY2
	G6FsKOvnv5qIkKl4FcaiAYetxE85RoqB2IQjv6VzQe9ivIUFNPMS0/+ldz3zpy/JuRwUFHs
	Ir7pAWwWy3UerxOpuw9/jUfaHylOfqbMb9SnlMwkhz7AV4+eM6ep1lTs0Zrf9zLq0tuigvW
	vuJD67+tXXKy92ow2KNOfMtAMJC2WvwBmpsBINn4cgnROiZPOghnpc+FCsIe8/VWZKAB63W
	edYpZ+2IOx7DgAxUKE+bpGNQlLXryrn/Pr74Ojzi7HnF8aH5+RI1JTnTHSr567v6x4WTYkI
	kqBDecwa81eKORq6dGAiNj/lJcSCwtdrpZjYZvnMhrtYVqu97DSoc98CvDcA++GX7Pt15wq
	2XY6PdW7xoP8T0ccVxfX3P5nIy1W362Qa3IQa3ASnFpSsdk2sHUJzYQf7rLirm+wW/bfGfe
	ESHEQUIDxsmGmDQ8RPYA97nELtV8h6MfTBY9FkNFm1AoWcbBkIoKN6W8IVBfp8FxlI2DVkP
	rn2pYu3zgsoNnEm7J286so2MsQgAhTwKZBZOQAe/U78dY7PXKrXVctG5MonxPrP88FbF8UA
	S4jZodpA==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

> Could you please hold off on submitting further LLM-assisted patch
> proposals until after the New Year?
> We can take a closer look once things resume in January.

Hi Ryusuke,

Understood, thanks for the explanation and review. 
I'll hold off until January. Enjoy the holidays.

Regards,
Kun
