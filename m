Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106978;
	b=LPoMs6FnKtCPQeSjwTizTXu6nTCE9gHXSbzt0bhrnKR8EK2ICCUY6kZk+4jghogh70L+
	 cykb1FE85NNVXJl1DOwaTx90//IeK9wqI/jKvoTdcT9AgHERhGWoFtRMOI5sjUyq92C2S
	 H3kTjUNNvCKqdpGQNS6wjbNTbHRLKJTSBLX3T28n2wizt55a7taKKstR6B5yVX8f1NiLY
	 /HEfR1adIv9VnHHUpNfaxk8HUYvjm9OyWgCEssbMfvLyheaHtd4mmF41GSyJs8xslqXmr
	 +zAxpaayTFL/iwAMolIELckMHE4yUwCtI7egPkWZ8mh281o/7WISs5LYf6NSIggLWiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
	b=SYbOh8ElA/OP5PmFkfPDY2TeLL7eXpGL7CyJfBkE1QXOac0uBuvo++L92BjoL53iNuGw
	 6lbvd3nmmlWrRpdJZ6cboQJWVxZa41kGBF0Lu7dFIqOKle/BIaPHr3sSIg8kmrLow456J
	 DEj0b+5y7myi3CGYQuZo0dWutm4V16f/N9ONk6r+9h/H095QDSn0yF2lkb9Cf9ItxDyRa
	 gSOVPNaYpMkD3J9aAVNKhm8sf/8S42tXzf8aCnSBAUh3dXup2eRq0+183EIChyEz8fz4g
	 VqTi7LsXDLBa0rgs7SW5IyICSbcj4HQ5kH1h6J8J7lVE5cS2BHYJq3w85qOTI9J+c9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL5ovXRh;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A41D606A324
	for <linux-nilfs@vger.kernel.org>; Thu, 24 Dec 2026 10:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A41D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL5ovXRh
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f083477981so2836145ad.3
        for <linux-nilfs@vger.kernel.org>; Thu, 24 Dec 2026 02:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106978; x=1798711778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=YL5ovXRhhqea7b2UjO0GojEfr83L/qJzZOIN43lJuxWby56hPHAaNidvOhXAnAGXYt
         h8Y6ety0xerALLSK0mG6KWuWu0jEJRWCYb8GgLVQ70mxJlWvqT3NwtSR3O/ywLLqKx6T
         fHofy+TrhMMmprHEE12AOlU091bRbAJztUEYFO0w5spTfRJFov3EBi6+c2c9m9VlNSAj
         sdnlYmqRlYXbBnvvA81090Snbnj6fExvAp/kzJB47myfSUiDFo+mJK0fvEqMdft9OArY
         4FUTyah+0XbLcDl7JilpNBa7/p3f7+E2/JPxRns8jubOHTGYO1SRaZNJYTOUx0C2ZRFN
         7lcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106978; x=1798711778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=b8hpHpWsfAFUfbaSK2pFA2BAYjUqDIKbP27j789EGytj7z9qSgIMLtf9074/VdNpww
         capw92tZEx7FTRAHuakA268/SgY9qu+2l8L80u9b6nTCpgEjO/4GrQJscKfROlCKKH/0
         6UrtmcXaNXcHqk3hImNSu4T8roAdscAsmG0DaW9CpFpSLBMbiMRgCINUJk/yPQWIL6S0
         KdqCaELEjeXo7XGW3BEE+FNkepuBJiMnla54+s6bQ2n7my0IMcyjNMs1b8IRPkTCfy4s
         T/T5LnGWJhhR7Pff5mwJyZ93esXMt44qFQHAdJBtHo15Pv1qc5wEfbylcO3CL4uABZwp
         bjDA==
X-Forwarded-Encrypted: i=1; AL+hErEC1BP4LSJYhjH3ijAWsg85K1xl28dzcOQRb5Mnbxxj1eC76j6GGISapxdc+TITheMbbyce05CFtfHHrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq3rA9YvwtOHJL/lLBB1WLDu9ktGTkGtOZgV87R+wGIZfZB94D
	oPMd0q4QGzl0c+Zu2CAY0GTTTfMSSDKFVPICcXb6LF0E9DeCAeQo3GAs
X-Gm-Gg: AZFdTZdTWxron4XTyf/dWaVPpivnlWA7Ef00dSjUcb4PLS3EKsifpmQY4FRLnIVgwFY
	ph5EmD1p1x1Mr2t2aBBqdiq+eGtB7cIWHcnniyPYWhbIY9spFaqtYh07ZkFXUfztk6KKke4GxSv
	MWprucRiu0DNpeC/ILNqqB/6Nxw9KMCJEOiAO8iSMQ+j365HXxRCfU4KBld+wOJl4Gj40XaDoZr
	Y9+p6L2ZpWheap7MBNhdPsgJCH9Avyx248L2Rck6XWRkbhUp+rh6ertPNReN9r53slrcOytVfgO
	6jN6TNkG9Wl7JOmjOyxXV+mcn36SbZbh1kBrHmVIedk+u5xMcDWtNePRGx4U/pN++APyIUudOfr
	+mQxYszF3IZ+6583gTRl0talur2KX7+8HC2kIfrr5i6wRAQyNRqgPM/ENir8krskwXilAOjYlEb
	j4vhZnE8gLP1zNVkfhTU8u+ORXVllR/gGv8yfOEVWfEi3kLIo5cBHCLumB5U7QUTyzbBmLdqVIx
	1TkT7+3kf6ySD54oU/CBadeYF0g8f2f3EuDF5+F5DdXXiP+MSEB328Q1ny89Mll36LjdBHJB9pb
	jq9Q9xLCpO2x5TNwbYiAAqh3NNufg4juWHDpAp+HOOOKR1noVLxhzFlQTye4XD9o9I8t1FB80w1
	IcXSYwoFBLRyZp4ZwUw/Y2XzuWop2UR+XdH/yia0BR8GRrUFkXZyz2X3VeDi3DVVtSBCKBOgmZZ
	W+Lx9jMA==
X-Received: by 2002:a17:90b:3c02:b0:3bb:7067:14ba with SMTP id 98e67ed59e1d1-3bbbadf4261mr11906983a91.0.1798106977527;
        Thu, 24 Dec 2026 02:09:37 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm22247812a91.17.2026.12.24.02.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:09:36 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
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
Subject: Re: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Date: Thu, 24 Dec 2026 18:08:59 +0800
Message-ID: <20261224100859.7555-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073038.GA9118@lst.de>
References: <20261218101202.241119-1-zwwe1f@gmail.com> <20261218101202.241119-2-zwwe1f@gmail.com> <20261222073038.GA9118@lst.de>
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

On Tue, Dec 22, 2026 at 08:30:38AM +0100, Christoph Hellwig wrote:
> > +	if (inode->i_mapping->a_ops->direct_IO)
> > +		stat->dio_mem_align = max(stat->dio_mem_align,
> > +					  stat->dio_offset_align);
> > +}
> > +EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
>
> This is wrong.  __blockdev_direct_IO and the ->direct_IO not quite method
> are deprecated.  I'm also not sure what the check is supposed to do in
> a function that should only be called on inodes that are supposed to
> support direct I/O anyway.

You're right, v2 drops the check. It was meant to tell the two paths
apart: __blockdev_direct_IO() needs memory aligned to the logical block
size, iomap only to the DMA alignment. A generic helper shouldn't care
about the old path.

In v2 the helper only reports what iomap needs, and only file systems
that use iomap call it. That leaves out the six from your July mail [1]
that still use blockdev_direct_IO(): affs, fat, hfs, hfsplus, jfs and
udf.

Should those six wait until they move to iomap, or report the logical
block size in their own ->getattr until then? If you have no
preference, they wait, and v2 only covers exfat, ext2, nilfs2 and
ntfs3.

[1] https://lore.kernel.org/r/20260710050744.GA6720@lst.de

Chung-Wei
