Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588980;
	b=LQgVvkHUsLIjvGwmv4+Yf+rm5Ro+AumGu1wtNqRRuWxD7+WRmMLfiSZg+uSLj1v0kHBp
	 3teGOM69VoRr5uBv6FNYQ5qwDP3oAbNFmNSpWMrFEG4ef4HH5gozjVzkiBmEqzJyS11Wc
	 ccgbmpSWTvSeBqGFzwTx2pk4Mv6mJkJyEHJ+F5hG2dHFwM0QMJ3M2s13fXpwfR3yr7f/F
	 s74iYoMaQopD9PdU8RzXrqes35qDx7wjQjD0DFqnyYXFpdRJB9J59Vrg9DnjOSj+scTxW
	 IvTtjZgEs3SEzfyRDmdh12g68hKq2NaQbEiA9X5CvKAYa/MeBnVCGQxbKDhfwtSy2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
	b=HHXN6UXB7Hn25Xw3oJj4YBSGRdghc6dHG00wQgWxTHQxtwlqbZO8yBtWPXFuSc0zwIPH
	 E3kniUBHmAUZtW33K83wq+xOQtctc5G8aLB3BjgqyloWK6iSfy4xw3LPjqgTcpcyloXnG
	 HokuDnFBg/Fz7FdFV6pddldZnj5n67cScndRU5O/Udnl2uv04MRKSHytNYU7YBT5hI9Vy
	 0TP2bu7QQ+/V9qAx8OFo544GlBYuPWutpbgMrURqSNjC4O/NfAHVz/R0seo4TA9fmyezX
	 eG3cx2dVW2xrZqgvffyvU0ZEGQ78JGUGLmCCPoaT0e9MykNayuCEL2wJSJfdxSUmEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bI99xfwK;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB5C606A32F
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB5C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bI99xfwK
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so254034a91.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588979; x=1798193779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=bI99xfwKQ2nxibsliKRx5h17qT7vESN9hPc/yTHWlKjw493KrEJOq5cKPBjEhDKLqG
         rgkW0YoHJZ5ETTSBvvvVYwVoB8HMEYqKdFfNee0Bp1Gtdsaz10/YAzDbmv8O6wi2M4qC
         gpj9cdjW0IFfBEMFr4oEixqTiymoERXvb8r9u8+d/FgexivgXi11NQdF5ULx/ZssRfsJ
         ncNox6eC4QoRA+Z2p6OypHQBkZKROCg00B7n/llRjO8IWKsTEKXc6TQZeZKioILIWATg
         V3Fz6HVLLT+G0OAL6vf++1lVXbnw6u+EqlS4CLTqyIoy8dQjeDXvkl7WT8uSysXqE6p3
         hlnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588979; x=1798193779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=UDfUagJdcOyhS041T67wHsj7nsuzGkodpkbos3l1XR7jAan0OMvyjF+q9aL1coc/Le
         2YbkoEQZgxmt41Url5Ky0I4Z98/oo/n5wa0P+MaVHFtGFIece3xDcPj20PDPtlimlCb2
         FP1fxdES6BmnhhpGdRdP8ekqt0pibxVqLGm3AseWfPXS8dK9vZkMy9X+mY0qid0RWnRl
         2Va/jNGWRm65y9e59mG4yZzoC3s554EIkmPsV6YwraX40CSPqoHzEy/eezoiMWgAR3oy
         5Gxw9RAuGAizVj8NeWKDfuS22oo2o7wPk6HWzHYZP7eWUUV0+BXdfbcgrnDXIEm9EpIV
         mxXA==
X-Forwarded-Encrypted: i=1; AL+hErETp1mKxzPoNxUqGTlDlNGl4+FTmb0LhB17XnRPAjw1qvmDsCJdrRBqMe0DnUkuZLS4yit2v1NjsJzTsQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEg4pOzH94v/BfO5fh3uhSZg3k1tJEXe7OztZ2cu6GeNU0Gk3i1
	jMIEbyjftcjYh+hZZzGA2fOqD1NGEZSFza/8Qzs8HTco7R91NfmmLLR8
X-Gm-Gg: AZFdTZe8/QOjLAYMrsxSRmkakk/GxhV+LklE562F287h089G5a8uiYhMyq1C58HLqY0
	JIYr1QAA+bjlJDf8jnE94d4SksnjUznsPQpYGP5cP69ZrLWQ58z8iR8Gm3kCB+XKQ2y+akwGawb
	BGBNmXz6AQYbf9RcXZTj+9eg1iiZzLDsvwbsK8eRJw0Xtc18l3LOIJHMRSRhdYb+JCoxMhz4r/H
	KV95xwtT0WiJuAEbfC0wIa8UQrr5Eu0hmVOJer28iDIYtLb86QTUD4nnQ8MH+Q5SQDlsdOBM91Q
	jr4FbUm/3H+edyNTHArLCBLyOw9UYMqo1jzFZF6HpZYdUICg2JQNDWURHNS/y5kWKT7zL00OQth
	hkKM1c83UhfdnsERvopn8C2Z8wu3a8nDZorCWWXvc+hZelf+q+e/mLFsripgZCthk5VUxWKxpSd
	xQdezdeahApCd4hMFsGzOlggG+XUbBfU8Pw7P5aX3L9CF6cFUDUVzuEoQO8zykodWknXbVgoVZz
	Vej6Ikc/7rCE3RttdXTDJt7MXKMLBFmdWyiyOeg88BLYPfZd61WzuMS7WVxfsz0OsrN9ewXN1RK
	XVm7ZeV9+Y33gwjKoeZJek27gjABJAGCIKWlFKj35RN/vgfz1CE8XAlvqADfr61o5NBbCzX1h0U
	RReUTjdC6IMQKRCGK8tiADl4tfbw900hJ2vIg
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr6556722a91.0.1797588978835;
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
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
Subject: [PATCH 05/11] fat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:56 +0800
Message-ID: <20261218101202.241119-6-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

fat does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/fat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/fat/file.c b/fs/fat/file.c
index 70583e791bdc..24d49991f04d 100644
--- a/fs/fat/file.c
+++ b/fs/fat/file.c
@@ -470,6 +470,7 @@ int fat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	struct msdos_sb_info *sbi = MSDOS_SB(inode->i_sb);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	stat->blksize = sbi->cluster_size;
 
 	if (sbi->options.nfs == FAT_NFS_NOSTALE_RO) {
-- 
2.53.0

