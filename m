Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962686;
	b=objhclb+oFa/X8l6do0zSvaDno9bc74TIaMrlhIJdsmKelI6n8fKf2QuG52S56sofqBo
	 cV3YtFTj9ziSLuQTWaKuL8Ic563yTrSu1qSi2fF43oPasDbczhZBVPaVOH64+ZuZaH/5r
	 MRv661ge8ZIke14u4Det3qQW+22fNf76C/uOrL00/f5sErP8yN2Fr6OobWhuJIL5IKM6w
	 Zwaw5MTviHVCBEwWLwiUNcEoYp2W5CS2lfkez5z4/W/+IvUnGk04nLkqkMXa3QZ4TlB47
	 g/HIUhp7WZwmI6a0MxFgmLV7JL50LKMDVKLPw6iKiTEo4dmAJCD+HNn39Zpfex5nARw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962686;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=YaolAiPRss4OjXtcz2NqByXzYengDbjIkbNUCmDE5QU=;
	b=A0veRckebOe3drsE8NNryzPVu0+OrJcbJok7mBM8uYxmsaCvxFIRmGmyhwXsBgciDHWQ
	 L+WTAIRQvv8cxLd3NyOPzIkj8Ma1nNzg6fOqFetOVEoCGtv3In+4asVb2pTJyQMgRn77g
	 hCVwX7b+Hl6ewzJp/K/vBM+8kB1OqSPEcxPvxVK4iXefvJkVg0+mKsXI+Pvv0qXz3PSl1
	 hiA5Os5p1S651qS0kAr2dIgXdA9o1DOXTJTvXQrXPm2Jy1bcXj4J9+mqlJQ++l44T1Vil
	 /skgricOqLLbtjUimccLI0lb4m84/JCEYsBoeRFnAWhpsknr431Yo8Q6hUoiog+W6vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G60qz1Xt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22667606A33D;
	Tue, 22 Dec 2026 18:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G60qz1Xt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F355B1F000DB;
	Tue, 22 Dec 2026 18:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962686;
	bh=YaolAiPRss4OjXtcz2NqByXzYengDbjIkbNUCmDE5QU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=G60qz1XtEBK/2jzwJRz1sKW1Ald0Zesrc9TPoZmvdO6uWANG5EeDNZI+gI9v8JILE
	 tnTyN1mvTfKEfBrrHeTveV7uuekyhFVkz4e228V7dQCI0BjGu5mQM8eF8UE5TTWogs
	 DcLxtywuz1C00HVqRdp0xXl4BcgibQwV+lW6pgY7Df1+r8K6ioe4oL3aFe+pKlm8lh
	 aSO8+8Ex3Ruw9pIXQjubrUPK9vIMPXsgV3bqGeyuaIh1VLaRnc6UBt1S5nroPr3VeS
	 KoY34ILsXR6XBauzzTvPXzlrCH9PQ/G3faAvBgWyMhif/fVtkwL2TeytUep89jbXhL
	 qL2nwGQhKzHLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9B6A3808236;
	Tue, 22 Dec 2026 18:04:45 +0000 (UTC)
Subject: Re: [GIT PULL] nilfs2 changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <3031a4676f6ef13206da8130763b0783ec44bf37.camel@dubeyko.com>
References: <3031a4676f6ef13206da8130763b0783ec44bf37.camel@dubeyko.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <3031a4676f6ef13206da8130763b0783ec44bf37.camel@dubeyko.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/vdubeyko/nilfs2.git tags/nilfs2-v7.5-tag1
X-PR-Tracked-Commit-Id: 124a4904ee3a18a6e98b386d711fa55ecc12c597
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f4874b217b8e258c63d3bf3109559bda9e7d14bd
Message-Id: <179796268470.1050280.12080025219386129628.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:04:44 +0000
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: torvalds@linux-foundation.org, linux-nilfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, konishi.ryusuke@gmail.com, vdubeyko@coreweave.com, akpm@linux-foundation.org, hengyul@cs.unc.edu, kyuwon.cho@skku.edu, evanfengff@gmail.com, x-professor@outlook.com, wangjianjian3@huawei.com
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 16 Dec 2026 17:40:53 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/vdubeyko/nilfs2.git tags/nilfs2-v7.5-tag1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f4874b217b8e258c63d3bf3109559bda9e7d14bd

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
