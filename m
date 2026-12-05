Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435394;
	b=InZjipzx+wp7ld+ejH+2V0MaGvfS5mlIMTAsX9Sz/IE/5oaKsM/mlkE3dCqu6T5dN/bC
	 fayzx5/PQKnH0apYPpRCeQv7bik6unAOichjGTO+m/65ks/SyF9UqDFbE3yxTXOIVCasH
	 L2EauLK5G1o1/vc+MOL8gs2ExjQ5e6SWQlst3isyITq1WTZfzIJTNpbbG5Onr05jxJQ4p
	 UnXg9of6rBc/RhaqNMHrv3yWhl/FMUZ1VR2lbEtrSCkJKehYz6/Jk3feSrReW5SOvLFXp
	 YcvzZoFdaHzdFhXbwW1++ffzvNqGIdibASvWC8q8mymuUi+/1FW43FUaoqflhbhjhJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435394;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=6w8uZdf56LRZny/YrXjK62ySjmFIT8XsBNRSJkP4RRY=;
	b=ccfFu17KV0v0XEWlfFUb8KXQNpdAuWl6y4fb/DcHsS1qXdsKf4v0n661os2KqF0XBF4r
	 TEr6GMEv3K352+pE5eLkpGARVcA9iIolUJXtE74v98AliiLBVN6F5ajjhcyMJ2EEC3C1E
	 HVf3YAjsuBdam9LITIo8KaOEaQK220UzKT3b199Azw2SMCFT8MhN9JCr0Oog+UJPUF5Zo
	 lygzIA3vIfCQkttpOu8new9HanyRt9zKiQ67nsLBiqYQssi275zEuoSjX36FPsyh3sHGx
	 mOr/Yzr57q4dZ7dHzhQBE4HDptJJ/ICf8tfZV2wiLqZQ+jXyEMlhTMD6m1b1cySSfYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=hg32mbmF;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=U2P0E8lL;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CF7606A322
	for <linux-nilfs@vger.kernel.org>; Sat,  5 Dec 2026 01:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5CF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=hg32mbmF;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=U2P0E8lL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435392;
	bh=6w8uZdf56LRZny/YrXjK62ySjmFIT8XsBNRSJkP4RRY=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=hg32mbmFBXg5RMQDC6aLQJ4YEdbqc9Xw8r/rjFa3NFBxy20/PW9yx1kqPs0VXAkCI
	 iLRpjr8laWTqPBqBUdwyqPRXzAlRZPkwDGRXXLJN+91PhIS8tsC6aTTYIASl6BG/gD
	 WDjQ1DKYURkLjoV9Wlu6AvFn+JHWCcrAA28favbdXgUSZZ6zi5z5DJ2JDT5cElT0Da
	 LWkwqvNrMJ0/MHEPYzBtoeIfbfHej5nAzVPlCBbv3MBkusm6A80KA/e2B74XWLw8HL
	 gg7JkSXJ/bC3gyqnBo0v6Ny5TKPcwP8xwjlZxJvFm/6T4l+z9IqOLcAJeGt7gjmie8
	 u2QCXaeIkcaww==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id TjnzlWLXQui02Y-kCAvOlg
  for <linux-nilfs@vger.kernel.org>;
  Sat, 05 Dec 2026 01:49:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435392; bh=6w8uZdf56LRZny/YrXjK62ySjmFIT8XsBNRSJkP4RRY=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=U2P0E8lL3QhK0Ezy13s8P56c4LUzUKaXO9nSSXyPkE5ReUmqAxsxXH621lqpPtLs1
	 fC/QCw5L3SowK+2ClZEXCo+wIeko8+gKQI9fYHpD+eJUX0H2oZBsW/Gm1ooEITd1V9
	 5j0Vwr4LJn9HGjG0MLAO7sz8meHeKAxdQK1DI5gQqwCWn2MMBQjfSSwQ5981pwZMzB
	 9EMWTkguax5lbolQPQtOXtRMeTsQSPbIvKfUN6WVb1aDzmuTtjyGwU5aUq3/IXRUjm
	 NufARg+rjaOlCoUKyAk49Egp5t68hAnoflktbSASQM5z/hYp+pVbJBi6ryPQKccRNg
	 egwRwiIJWebAg==
X-Session-ID: zcu-mgy4QX6yED0rr5lDmg
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 10:49:51 +0900
X-Works-Smtp-Source: sdbmFAMlFqJZ+HmwaxvZ+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id zcu-mgy4QX6yED0rr5lDmg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:49:51 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
 Ryusuke Konishi <konishi.ryusuke@lab.ntt.co.jp>, linux-nilfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nilfs2: validate segment summary sizes before recovery
In-Reply-To: <20261204.185520.402375389557099738.konishi.ryusuke@gmail.com>
References: <179621427629.2668950.8242567196312880856@skku.edu>
 <20261204.185520.402375389557099738.konishi.ryusuke@gmail.com>
Message-ID: <179643157802.1720721.3384841973123776085@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 06:55:20PM +0900, Ryusuke Konishi wrote:
> Since you are already updating this line, could you also fix the
> pre-existing typo in the kernel-doc comment ('NIFLS' -> 'NILFS')?
>
> could you insert the following comment right before the 'header_bytes'
> assignment?

I will fix the kernel-doc typo and add the suggested historical-format
comment immediately before the size validation in v2.
