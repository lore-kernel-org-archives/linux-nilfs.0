Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672107;
	b=z4qcocg0GWKaYKutKsd865qGJlM0BYR9ckHw3s67i+huMsepDMGT3bl9HwUklFdBK0yr
	 qt2kOkfvlKlwEH2hk1r+T1TLMXdGN03GsGvilhbNkBeHPZX7l01ybwnC7EuqHIQBFYfFJ
	 p6ObzzvxhMnJEA3MgSPqO/OH0Bu2cWokihBsrkZx90nXT72IkhKYc/C6y4kLuvbfVc3zl
	 WQPKl8BfAN4+wu4WhG0gG4Y8neJoPIRF7Rhxk3ln4WuJPYWx1MwvlSdeNfJyiWWh1lzxK
	 dAORTipwSYTe3SmuULiVeg0MfURVlsTWdjHgmxSEJ1oC6LVl1R2LPz8KKwzEtIdXVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
	b=WKymY6cRHQFoQ3JyEL2GGaMRedc4VLCwK6pMLa/CUhpF8HusUGw+GPhyUGZEXVzi0HrO
	 ohpG6QSQAGDrkeeyJb55XR2oAjXXFkOO5LRP1UeJwz2fnplavIkEaQEZC/qqH/4D5klXe
	 warBoKeKR4WYDot7w8fyJ3uz0spFO9RDeOCyHO38q1yfGBC0L5yDwPZT7bKN217/Y1BgJ
	 7BYsAqqBWR4UxyhRLtW5dR61a8kSzvXoa5CbN2d1l2g09jQiSzMy6xWHwD4rqrzUV3ISN
	 keumTZs8u+DWMoklt6Uel6ppvPk+/40OqXpvUzNzXrEeyeJPf7cygGs0dy8xVOamTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTZw78C8;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5534606A337
	for <linux-nilfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5534606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTZw78C8
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b812ca755cso313871a91.3
        for <linux-nilfs@vger.kernel.org>; Sat, 19 Dec 2026 01:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672106; x=1798276906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=rTZw78C8b5oVnVSIllBVkZZsUwoiGZgKwlWl8Z5e+f84N5hmD3Uqx1plgF06Ol7haT
         JZqMmhUucPq6UCfjQiOat6oKrowFE4fbz0nxRq0kJEyCXqE/F5mRObcIskt7uKJ71MSc
         A8WvwzGSRPVc6gzEW2GzrPIUXdOXDVtX6hY5EVXiMsJUIfItNG4przfUQlmsnKjX4pes
         PdDc62p3FPM8Ax0rjSpW3Iwq8T7xwAhQCIt6D0I6pPcHPAZ7c8bI+3vxD3RpFAxjAzdA
         R9tajDTybk2XcFar8aOWCmDI7KDtY2u426s7ymBRongF2r/TVF9lUj9jlSlhL5q2pTx5
         9Afw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672106; x=1798276906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=t2PILGRIy3M/RA8K4GrwbBtsXAxvPMSqML/APW5on2fRZtCi08ScvWhnjOPmhUonCm
         wPDOkuob84duJptTqzALUBrkfXoM1ApNS6cZjYDMRdvqf4Yg5o1DL1aI0zW6j5Wc8y5y
         GeriMrUWHvXw9v2j0eWOizonKhkLZ9HJrTDzMuKsCcN3RaIJE3HuYEI3JjV5UkCAqx7Y
         Uc6IRrthlAvtSes2Qya+s2rfjnAlt1yMiNAu1cDd73s4osyNI/fbZJZEebRb31mn9jeC
         6W/F8G0bteE0bxT/fE4L+whHygXvblGIUR+53Yh/HtXDmp0EG05anz7IwRTd9xWnOTVe
         Qa5A==
X-Forwarded-Encrypted: i=1; AL+hErHQF2Abbo/T3JBh1Rq1iPzm5MYY5wi677RrG2WQD5W4FCuuRbSyjQHZIhTW4cBSdq+k0jmkaOeERolQMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2QrF0bzKXIFJSdSPZtGghP477oUZva75WRxnpuWSMrDzdRL+q
	JeXOlmVzcMDzHaXfv+N/i4Pp56+WuvjByIWk02f9rZKhYLhTwJU3kQDD
X-Gm-Gg: AZFdTZcPFV/E/IQJ7V8Z92Rmt/9iZOAyQ+yKT0SeSYX0wqa03FgFl4M7swLYAUFc4Uj
	lCZDwEZKyBOTzt7hQiOrxBw/5PpO2hYK3/ibg+wwhg1/faN2j9MRGVRWZ4Rf1qBU0+Fzevmdyjy
	EcIeGsh5zfYM85AAjCNA5ChWMX1mgGJSBLcArXHzwPvfxXHOqHugjhij8qaaJb7m7Q/aJsBr7d1
	z0oXAKkN11SDCMhnSlp9/InAx5YtQ6uuNJ4a2Il7GvqWZU9OrAWUt7MaThUrqz6JJheUvelQuQR
	liu1IIeMmHZswS38iRBV9EURhAXM8OXfrB/cPzqp0gXsqMMVHPO5HyAoHag0SEvEUxugPUWIkK9
	8xsd4sajjbvA1Pxf2aG0y0bvRZP/5y3MvrDstlyWuu1RnPtdwusfZaDjRjXCXJ1S6mxtojhc6ut
	J/KqphRTK1Z8O4v7TCGYjZ34TkPUab25w5eE/LCd3IjCJlc2E2sT1zOA/OcG7rWotpcSjJOH5Mj
	cE+s+jY3cuLnOLmpN9Bi/Cjnh59Vm+aj83+aiV7/ZccxnMgLO+XydWS/qtBjNdgeEEcUgVUlWNb
	tQ4U7Pf2QrpEP1NGhyDNoGuSNWM0wPptu2If/fd5M5kEgAeUzd0ByZzzXGuMEiVU09Gn5LOXA12
	9ppqkESBQytD4W19OILMF7l8RKVpHEF3oFhN1
X-Received: by 2002:a17:90b:1c0a:b0:3b9:836b:c850 with SMTP id 98e67ed59e1d1-3b9b405b4e8mr1705936a91.3.1797672106019;
        Sat, 19 Dec 2026 01:21:46 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm2098650a91.7.2026.12.19.01.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:21:45 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Sat, 19 Dec 2026 17:21:28 +0800
Message-ID: <20261219092128.42905-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
References: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 02:44:11PM -0800, Viacheslav Dubeyko wrote:
> How did you test it? A line in the commit message, for example the
> xfs_io -c statx output on nilfs2, would be enough.

On arm64 with KASAN and lockdep, on Linus' master 93204efc930b with
and without the series. For a file on nilfs2, on a null_blk device
with 512-byte blocks and a dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 2
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
reads at that alignment work and leave nothing in the page cache. With
the buffer or the file offset at half of it, they fail with EINVAL,
with and without the series.

But Sashiko found a problem with this patch [1]. nilfs2 turns every
direct write into a buffered write, and STATX_DIOALIGN can't say
"direct reads only". When f2fs can do direct reads but not direct
writes, it reports no direct I/O, see the comment in f2fs_getattr().
And nfsd, when set to use direct I/O, splits writes by STATX_DIOALIGN
into direct and buffered parts, which is wasted work on nilfs2.

So in v2 I'd like nilfs2 to report 0, like f2fs. loop and zloop take 0
as "use the limits of the block device". The commit message gets the
statx output. That changes the patch, so I would drop your
Reviewed-by. Is that OK with you?

[1] https://lore.kernel.org/r/sashiko-outbox-277370@kernel.org

Chung-Wei
