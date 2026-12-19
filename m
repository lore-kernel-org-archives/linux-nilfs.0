Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676793;
	b=q24A0BKKJoPlzIoTvtRZsYAg14irleqUNC+IajetF3YbnJWsz58pApDZdBH7te4dlOxf
	 4dfX04NvpltFSfu3h/gk4aTkdHez3aSI3MqGZrqHvSwAENXC1UxIBRlNV26chje1HSmSq
	 qeCUWFAZy84BeB+Gqlif4U5aI9jLeivwK6ylXJXH0ME310kLwfkrP8D9LuYNngDCR5YRN
	 FIV9VNDeBW+tzTqV0EO4d5qPcGWSQ+VtbB0wR1phXDXkrukTLQuQTiwofbBcUC/7w5ycv
	 WosYKoGVhCOV7Ud7xmU8ctSEqivBRAmaz1dTZdKnjNhlMSjX4cmyHJZZUH4tvETRW9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
	b=02SVKQYyuj/HTIJ6YTAlwWNkhrkKxDJhVFgHawTUY3E3jbCfvcCrrRmKHxKugzQRRYMH
	 4VuzMjr0nIV2sdBjhYW3/LcUH+uxXnhJVsJciJ45m7RhJ5By5cLcuS25agQ2t1ZFsJ5XF
	 1xuF+l7864R5NySGpwIJ/x6hXdRgj32EQsZwgD+HYhfZQzNiIhGl3lGAdoh3jveZ5w7vw
	 bnqCzqFSOUjFiiIz9BKzEr8Z8PNdUxG0Q9MJVxesqT3bQEJFwDhi0I9C3pUBbCqF66Z1M
	 UCggbaMn5x/vqYdtUfwBGhTEWzilTmBSySvsEeNUx2smeIvF19/rOkHADWPxR+yXHTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB3SNSmc;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB948606A332
	for <linux-nilfs@vger.kernel.org>; Sat, 19 Dec 2026 10:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB948606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB3SNSmc
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f5147ff0f0so4229365ad.0
        for <linux-nilfs@vger.kernel.org>; Sat, 19 Dec 2026 02:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676792; x=1798281592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=nB3SNSmcfPVGd+214esvK471jYPPllGtNGpyAA2us6+BBorPlLtlKb2lCd2mjRHQCt
         CkpIm2RZ04VfXQINdzQ/b7T/iHeEw68wI6hT4UJjYBTQb0PNA7e52sbEUWnCgIuV3OCk
         p0hKWYpFonrEIC2qcVIsAdD6KM+OMRtg3W2LEtggYo/Lq7W62/DgDPBiAtCpm+QutmSX
         0I+r9z46n3BoNcGbMuvUOBwRqPoi11XsecNPYCL7pNsKrdobz4dzb8xZdKe5HMKRyNe1
         CHoafnshByf+iCDrZgNvDF+5gns+0xjFZlR/W64WaMyothUb/NDVD/m3aoP+srHRo7Vr
         liRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676792; x=1798281592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=EDLlBhNLpOg621h4tK53YdSKrCS0EXxTRAo7U7B9wj6UJXhbkNNyN/X6H4o7X/BXjF
         SlnVjgwx5iMv4GcmAK3HI7Erw3l1bjRiKprS0Sl1KdeA1ujre6JaO88BIIGX7QdvoYNS
         +dbV4btyHCXXgTx0jREmOlyQ5xISJCHL/zWLQUjPWko6LTw6Pbuw6/OiHoogY5M25OzQ
         e60iGmN4zb3oByDAvagx2VF5Z7I8kcBCyuamZg2mbEc2X9+qeyk8qY5XoB5g3YBpEyAw
         sRS7RmEUBF0Tj5kctbuzhVJ0v8RCHwa+LiT0M25v+A7dlhmM8FzGPzoyRkBCIJAwuoYp
         fEDQ==
X-Forwarded-Encrypted: i=1; AL+hErGGOLjeoUmSSR8y3IAi4c4BFXFw5SdmQIZhMpfV15JabevFYJbHOwhi4V2tvzcdzWUl2vhBnooPhshlbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFQ1vI8kI25a8HKX+WMP6w9kVqS76eNUy0WFv2E/E2/nJhv37Y
	CLvnoroVPuK/5052mKQTVMyq4aRPyr2dgc60gWja3irNRzxEO2865/0k
X-Gm-Gg: AZFdTZelLFH+vz19cZcG7Ys0Pk84J2wi5QutRKMpg/IH3oLU9Umt8NvFt5oBqXYuL0q
	tVrhFhcNZ2zScA/7KfeGfV4qUcKfgqaf0cyPNNhL5elmvYRqHRoycqEpfZq6NYeeJBXmyzgOtP5
	9W74sRY9Zp5Ux7hlnq5VxlLm2JnncSMSFh7agJltBpk0R6/PNXjZUqyglcQ/JGt8aAPuQx2Gx1h
	Inv2RRFrkphkjIfn2dHZxEfPWE92wC8+O06XD/apH9TavJSnMpMA56cXsEt4YBZgCu6q+3hXzbA
	aYYrsjtWJyC+QCsB8+/c2DgMt78SK5s+4L2B7wzN8zpNGPY/OeLyu5gl4pJ8C2KHJnH72Mr14FN
	e78/82lUmMsmmUkeC3R9Ry1dH0kcZ3Ro/Bv6XOcJkalF8h353dvfsIiD4mivh7X+Tau14GkDJB5
	pOJt630Ni+6Nc9Ofx/9JDl90O3H4SerX11JIx1RCkjgU1oDa9ldjcSzV2nbztEIteZaMjZ9nx7w
	bDZ6DCmEZ9G8IteaXki8aM0xy0GmnGhv00x7MWULX1A1XRk27CGGMgjOxqiBGbPCGLSCZvSSh/n
	IvB5xwREBYfYjKS8IQhn3vjn688kYTdrst6haAvidX7JMLfRT47lEX+Ymzn4AkeVCZvTlqSk5/r
	48MFpeQ96OL1okLn3ojHzFcX2qGQUmNNh+aMc
X-Received: by 2002:a17:90b:3c8d:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b9b41b3f98mr2036514a91.4.1797676792184;
        Sat, 19 Dec 2026 02:39:52 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm4695281a91.1.2026.12.19.02.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:39:51 -0800 (PST)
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
Subject: Re: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Sat, 19 Dec 2026 18:39:35 +0800
Message-ID: <20261219103935.44634-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
References: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 03:05:53PM -0800, Viacheslav Dubeyko wrote:
> The series moves hfs_file_operations to fs/hfs/file.c. Sop, I will
> need to align this if your series goes first upstream.

Thanks for checking it against your series.

> Have you tested your patch? Have you run the xfstests?

Yes. On arm64 with KASAN and lockdep, on Linus' master 93204efc930b
with and without the series.

For a file on hfs, on a null_blk device with 512-byte blocks and a
dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 512
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
writes and reads at that alignment work. With the buffer or the file
offset at half of it, they fail with EINVAL, with and without the
series.

xfstests -g quick (master 71641219), with 1 GiB brd devices as
TEST_DEV and SCRATCH_DEV, with and without the series:

- hfsplus: the same 156 tests run, and the same 13 fail: generic/091,
  128, 193, 258, 263, 294, 394, 465, 563, 597, 634, 740 and 760.

- hfs: the same 35 tests pass. 93 fail without the series and 98 with
  it: generic/016, 022, 032, 058, 061 and 064 fail with it and don't
  run without it, and generic/020 the other way round. fsck finds
  TEST_DEV inconsistent after generic/006 and 013 in both runs, and
  what these seven tests check before they start depends on what is
  left there; generic/013 runs fsstress with a new seed each time. On
  new devices, all seven are "not run" with and without the series,
  for the same reasons.

dmesg has no warnings in any of these runs.

Chung-Wei
