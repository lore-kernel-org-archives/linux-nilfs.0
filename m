Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378125;
	b=b17wPzvPCHlE7bejqNoZL1osUF6t944MDR4CRJKE+n3ngtANmk5qisxKRlC19C7LTnrD
	 UMNT6Rsi7tIBjD3D+CxKhP76EK9n8JqeFZxpL1K/GVS/H1rtoCIQ+T5A12ge0p1tNG0Gv
	 iSWzXT91J1oIk/WVl61cQwfw7wT1Eq1cJMzcNjeoJBfv9L67FS0DYYqjHjtJ/RFq1t3uu
	 ltPexddVPoGe4GmnbG0fYc4qcnQ7+1IzwcoBrPIioROGfncogp+o8ogL/t9/FJgEVnjLO
	 drzVuTM30KMKssE8GoVoCR9kd3p66k39C71dplQ5Q0Z2xqr8N7r/pEzkX27hnfu35QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=EI9QPI6L6Qy5xMOBPhZMBOsih8AnCnZVb3ZcI8Bwt/8=;
	b=YgPYUkibh9OxVIFY6jFrOek8ELwvtO0yqFejcmZPHWH1BjhDARwCY6qXAHw3rKaVZofy
	 4apzwtom4UBJohzgJSNLvcnJz1mhBIJeKKG/VHwADwJ8TXdRIDiI0hfg+imAHQLqEz7rL
	 L4SJ+2GVPb8NfvBc9GQu5wJXa/ri2FwcUdY4oxvL+ms9Ct96rdQVSnIEBRfVqnFPrO2hz
	 /C8SkZpzQPGy3Ytiv2yrTjsSskEPlk43Jb0BEOnQl2JfFXJKAaMONMqqOap+/j2XoxfdV
	 USrzpDJxlF8b6Fi2cDrWh9aYMsFwO/Ax5KlRhCn+vIDtbxDwUxSP3748X4SzdwfpSzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFjuX23L;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CA5606A322
	for <linux-nilfs@vger.kernel.org>; Fri,  4 Dec 2026 09:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CA5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFjuX23L
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so494576a91.2
        for <linux-nilfs@vger.kernel.org>; Fri, 04 Dec 2026 01:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378125; x=1796982925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:from:subject:cc:to:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EI9QPI6L6Qy5xMOBPhZMBOsih8AnCnZVb3ZcI8Bwt/8=;
        b=EFjuX23L2b//ggVEeK1Y/WHVXWbhz3298WTL3gTBwomgFqt/5tnhkFpNN0OySMcmo4
         0n0CSuG19Yd/wYjRlsgIt5NvVGisXY39aAWfpmDH7q9toHLICJGObqfON5UEAxTo5DSX
         MlLvO/lH21L7TdlFUDYRAxmQdZL6BzH0lVxdsu6YxTPCfQ3v+fDvwUM5ZyN3KDRN4pAq
         yK42s13Iv6+w47Z0XNWp4wfZAgqDqNDWtTV35+yqTxV38fljteb8H7W9IKyP2HwtZtqf
         0IGlt5YzbU+NONGj5PixhLOZ+BZwBI0a6AbtzCDz9lfEaL0M4PYRVIu9U7ugVnXZL3yg
         eadA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378125; x=1796982925;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:from:subject:cc:to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EI9QPI6L6Qy5xMOBPhZMBOsih8AnCnZVb3ZcI8Bwt/8=;
        b=yzKVPyIgWZ53Zdw+R24rk9hhGR2uJLYxV9Nmw34lT58a/UwfYhjeCZtRv4TAZO8gdk
         w2F4P8lkOVnRDGw3QjM/iwLu17s4HnVzKVJAaH9vDVJAcTd35srQX0fUQAqea2Pznoj5
         i24OQMez1Rf3ebNUloGCbpgxfh2B4ZedIeHww4Fys1VzVZJOP8TN40To2GKiHOnM3yEu
         4ngzmQh6PhRbJDR9U2Y20pdCSMWgH/vCrW4muVnaVVPuEUSEOiXEYpjr/PcJp4VXSZC5
         xHfTPyba7HLg7qxpZ9g+wmwOc3YLzJcDMLQNh0FjeVFOL1xDLpaj32z8fhp5J4YUjXTo
         He2g==
X-Forwarded-Encrypted: i=1; AL+hErEX7hwrbiCi/T+C1xlvWrXIYM+SutVKM/Vq2FSBueNGCeoEdErp0c7UwNbf7CD4ay962P8Zf2Z9rBVJdw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8mc+awtXL+Y5a76JgyUdwhAWeegl0G8Yo2+YoG/ojvLfSJadrg
	8yxqNIHSvt/DY/dIHFOCRIa9z40OvC8zzIlVS2s80Dj7mCsitTzlRxW4
X-Gm-Gg: AZFdTZfcxjiJPgCmhRyM4LB7PwB+Jaj3A5/Z++phjFRkJ0+o77oGtmP9mTzs2N44OcR
	ty9PHfOYXNo+0MJY4iBndzLgnnjcVHSLNRh3D+Re9Y6jkxQ6iceWiJYiHwuGtN536Kvz+OLz1YD
	d7J2FrOaf7wg3lC7NOjU9GLxLcj3xp1H1cKMERzrBWhP75Ve+vRtHUOK4z/lF4Ciwk1JQ7UQ6Is
	R8j7qCjFN2jSr81EUHACXTJXN29wSKQDOsgAN++32FJw7Lb8rh7Rn9UYn4+b9VQWeADPJG673H7
	ZR9/Gy+6iU8LhOuOElWDOQPECWKeFqISJMwqfx6XUD8wAAC7beTHmtbfwDCiKYZ3sh/giMbwLIR
	Iej8qtF8ox3ETfOtRPhDZChON4Uf4saxCDEimdDjFE2p4W5KcEqs8rzkhSDmnPYHGtBpLqFTZ4x
	mHXK3/RK1rT7gmk4O9BoukKYN73LtKrTLy5dVaGejeJd5u70mEcFMRnj2slw6Iw9Ttv+HUm21Ko
	8zlojPqpVHRIqVoIlW1UFptTmZgGt65vy2M9aBJ00fn/UOEbDX+cvFvmZ4p+QIX5V7vUiZhT7nV
	xkt5wVhpSNcv+ZAMIjNxnypzx4LjdFGPgjQwTIq7+rxnivfE/iltXmHZkee5
X-Received: by 2002:a17:90b:2748:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b5e064ece0mr1190881a91.40.1796378124553;
        Fri, 04 Dec 2026 01:55:24 -0800 (PST)
Received: from localhost (madb688455.ap.nuro.jp. [219.104.132.85])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd23a70sm1194964a91.2.2026.12.04.01.55.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:55:23 -0800 (PST)
Date: Fri, 04 Dec 2026 18:55:20 +0900 (JST)
Message-Id: <20261204.185520.402375389557099738.konishi.ryusuke@gmail.com>
To: kyuwon.cho@skku.edu
Cc: slava@dubeyko.com, konishi.ryusuke@lab.ntt.co.jp,
 linux-nilfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nilfs2: validate segment summary sizes before recovery
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
In-Reply-To: <179621427629.2668950.8242567196312880856@skku.edu>
References: <179621427629.2668950.8242567196312880856@skku.edu>
X-Mailer: Mew version 6.8 on Emacs 30.2
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Fri,  4 Dec 2026 01:41:04 +0900, Kyuwon Cho wrote:
> Recovery trusts ss_bytes as the initial offset into the segment summary.
> A corrupted value larger than the filesystem block size reaches the
> BUG_ON() in nilfs_read_summary_info(). The ss_sumbytes field can likewise
> place the recovered data past the logical segment.
> 
> Validate that the header fits in its first block and that the complete
> summary starts after the header and fits in the declared log.
> 
> Fixes: 8b94025c00f9 ("nilfs2: refactor recovery logic routines")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> The reproducer mounts a crafted NILFS2 image whose segment summary header
> size extends beyond the filesystem block. Mounting the image requires root
> in the initial namespace.
> 
> The decoded trace is:
> 
>   kernel BUG at fs/nilfs2/recovery.c:268
>   nilfs_read_summary_info (fs/nilfs2/recovery.c:268)
>   nilfs_salvage_orphan_logs (fs/nilfs2/recovery.c:355
>                              fs/nilfs2/recovery.c:693
>                              fs/nilfs2/recovery.c:832)
>   load_nilfs (fs/nilfs2/the_nilfs.c:352)
>   nilfs_get_tree (fs/nilfs2/super.c:1069 fs/nilfs2/super.c:1222)
>   vfs_get_tree (fs/super.c:1881)
>   fc_mount (fs/namespace.c:1282)
> 
> With this patch, the reproducer completes without the
> nilfs_read_summary_info() BUG on fe6ff8d5d675. The patch also builds on
> the current NILFS tree at 0a99f20855ea.
> 
>  fs/nilfs2/recovery.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 

Hi Kyuwon,

Thank you for the patch and the detailed report.  The validation logic
looks good to me, but I have two minor requests.  Please see my inline
comments below.

> diff --git a/fs/nilfs2/recovery.c b/fs/nilfs2/recovery.c
> index c384325a57d0..b09a2e512e16 100644
> --- a/fs/nilfs2/recovery.c
> +++ b/fs/nilfs2/recovery.c
> @@ -208,7 +208,7 @@ nilfs_read_log_header(struct the_nilfs *nilfs, sector_t start_blocknr,
>   * Return: 0 on success, or one of the following internal codes on failure:
>   * * %NILFS_SEG_FAIL_MAGIC	    - Magic number mismatch.
>   * * %NILFS_SEG_FAIL_SEQ	    - Sequence number mismatch.

> - * * %NIFLS_SEG_FAIL_CONSISTENCY    - Block count out of range.
> + * * %NIFLS_SEG_FAIL_CONSISTENCY    - Block count or summary size out of range.

Since you are already updating this line, could you also fix the
pre-existing typo in the kernel-doc comment ('NIFLS' -> 'NILFS')?

>   * * %NILFS_SEG_FAIL_IO		    - I/O error.
>   * * %NILFS_SEG_FAIL_CHECKSUM_FULL  - Full log checksum verification failed.
>   */
> @@ -217,6 +217,7 @@ static int nilfs_validate_log(struct the_nilfs *nilfs, u64 seg_seq,
>  			      struct nilfs_segment_summary *sum)
>  {
>  	unsigned long nblock;
> +	unsigned int header_bytes, summary_bytes;
>  	u32 crc;
>  	int ret;
>  
> @@ -234,6 +235,15 @@ static int nilfs_validate_log(struct the_nilfs *nilfs, u64 seg_seq,
>  		/* This limits the number of blocks read in the CRC check */
>  		goto out;
>  

> +	header_bytes = le16_to_cpu(sum->ss_bytes);
> +	summary_bytes = le32_to_cpu(sum->ss_sumbytes);
> +	if (unlikely(header_bytes < offsetof(struct nilfs_segment_summary,
> +					     ss_cno) ||
> +		     header_bytes > nilfs->ns_blocksize ||
> +		     summary_bytes < header_bytes ||
> +		     summary_bytes > (u64)nblock << nilfs->ns_blocksize_bits))
> +		goto out;
> +

The check itself is correct, and it is nice that you accounted for
'ss_cno' being a historically added field.  However, the reason for
this lower bound may not be obvious to general code reviewers, so
could you insert the following comment right before the 'header_bytes'
assignment?

	/*
	 * Validate header and summary sizes.  Allow the header size down to
	 * the offset of the ss_cno field for the earlier format lacking it.
	 */

Thanks,
Ryusuke Konishi

>  	ret = NILFS_SEG_FAIL_IO;
>  	if (nilfs_compute_checksum(nilfs, bh_sum, &crc, sizeof(sum->ss_datasum),
>  				   ((u64)nblock << nilfs->ns_blocksize_bits),
