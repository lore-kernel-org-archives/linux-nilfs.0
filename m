Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588753;
	b=tgBg0cuahkgfu4I7dEKpJx7XLTvhL1UYnMBYhCEQJNwC+sUg51V2sTMvFUAlgsKGOEjh
	 97LXJen7Gv+8HXyXgmNgn9I612nBBckzEYQTpnjeAfpMhl/25Q1rZcbyWGZoHYyQb6lxI
	 f7bXj346BB3e2vFuc71MEmqfR18/N+FckArYOx9pUoCj4QQm4D1Fw67wP6WytbZttbd6G
	 ogZaFdE50MqEIImxDU0wJ+KLcklfG20Bmoap/xXRY+IcBOLTpcdSI+5NycwGGRVE+Egde
	 2yMNgM+M3+MzgM6XZYeApMBTyddUjc5+R136DfVnbxxrdBE9l201ZBJ5z4g8cjCaK8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
	b=SR9x/+tTY4kXGZQxZuIPD6NeyWLIjtjLrvoJcfO2Tka2YS7QfIaZUyL8fh5MNj1maMjM
	 0UZyKqMdasHhsNI/Nc18qeQRQloBrarR0LefcaCtN+0rxItPhrgmPP0cPCetPm24JcsWu
	 rcZ2Q9pzGyitmLtNhWPOYtJqpKErAJEW4mgHblZBqOS/kx3Zlonkf/4L/NCBu/ibeLiEf
	 /5oDsbDYGATF7w/A3yM3wibxv30ZgnHz9bYoCylt8Z21ype+03yHhZOqc5QV4YcqW8WEN
	 MZRnplo4/NcGakfs7R+Lm4hQZl+ODy+KMmuhniaIg7zZJ9/SPsg2JiJ8lmoLuwDm2MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R98UdSgA;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602AD606A334
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 602AD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R98UdSgA
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce3f0519c90so159052a12.0
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588752; x=1798193552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
        b=R98UdSgAbbLA0MjChuDvQwYWPQp5KMAo1CZzuUshwAir2q8U/bswXLSpke3qbVfob4
         +co2h3/vQWmQpDlpM4bpbK80RYCju4BeuETTPU5aVLlUyP6pH3iukp2a7bv/tM/lDr3Q
         YbmhpU0COtVnu5S3Ghi774xtiGWvEd2K0jk8M3b8XBazNgbQKhq4ipVIXBLTja6ypxaB
         AFM5Ih5UFrCydOjb3kUDlNk/yS28AonXSLehvzTFbN6hJ6LQM+lP1OfV1D/KkUqkOjfT
         yFkd8QomAhgV54jOoB7VCvt6BInFHZZ1HF2vl3JOk1jb3ernp5+jkq+8Fuz8x0mb55Tt
         3cJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588752; x=1798193552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
        b=TcYpeCrY6hmzUJP64DZL8Fhxt0UPyKxVLa7i25WAm9iOCaTqs31IUlSF032YdMCFzb
         gP5BrnvLDk3EaKTnF2NISSry1M3722p7dh+QBKZQY+c9Xjx8xJq8842evMLB8vNdlVS+
         vSj16sxbQAOP3lM2gRjLLKwzRiTJ631yOGg7qO1YvTmoY9NGPH+b+UcSiQlnUyMCjpxH
         oLlShdkpkWXzVvxGaKBBBhWVmwe7Vh2cwCC+srXDpTGIoRYkyVmePBfIi9mIKvgv7CAS
         U0kMbXP6d7JNUAg0cW0AoEzZwSXVLE0yKIs8Kjl7bYe3ECOqllnIKquB/WXHz5WqU9Uy
         20cg==
X-Forwarded-Encrypted: i=1; AL+hErG95W1TljEpPeP/mte6eGDg7KY5byPaXEfav08sgpJ9Hr1k02rLjzY1ZWbtcVc1MnMeRsLSnV2bfFVSww==@vger.kernel.org
X-Gm-Message-State: AB4q+uELVOQtOW034Zl+jqAiGKE10qLFgh+50kZH3tDzvX6DS7E2DgxB
	cqjdaBxNszjlNJJ+hmQlWsIrXyZovDYHvHWfbpD3UUV4sUQTL+oG6G8/
X-Gm-Gg: AZFdTZdjtCjq8K/3cRczNVsr9JdCVNjQFpHl2HBj9Iy4toLef7m5yhh1H0Y3SldS+u5
	Zro08NSwI67T0QUKRlCLNDaByuJa88qjp3isV5Nv8g3HeB8jWsUXYH+kZumeyXDsDR8xi9bJnEr
	rAUKqkHyCl1mrvICu+j0FkSGnJ03htY0a4TUATwLpjHrtabfoW3guaF3Mw2Xp7lsCJG1LIPqWd2
	k7j/L3xq0W8BYrEUg+pEc4lFuEtPBkM3e0qYtIIk5b/aUcmyAAsYVVZZAwoHMgO+gkdDgQki7gx
	He05H/OOZXFxaggQDASUiBz1NiA5qTF3fKJgxFf75eFEexDnYA0nxe2L+4yDI0+8zUrhq3Fm3DI
	e4zxHYLsBBsCsIXMIGSyPPij7X6Sn1JwoGosIRYpwQuxW41pLbAaOMczi2WHdGeqS6xqa4ez/lx
	RWbLLl2ghNK4F5NxBR7XcMt71onSFm2DLrEH4nb4+/ipNh1G1xzWBb1rHGfn0CsHu57MZbbohcF
	eERNVZeHnF+5NnRtUMJjJ1EJ+z/PPe71xCyjgPZ6Mkh49u3o8KSKt4oXEzA4mxHqNaBbKzglBpg
	1DHNPcX2ysTxPqjyDJgrod3vynIiRAgZisog1pRWAVvjkM7Nt3aLspiW7HdhXv3GnGM+P2H7g0D
	+jvBwQAnMme9E+y9f9ZWOKnK3OnXf6X8ujxPMY10=
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr6794320a91.2.1797588751647;
        Fri, 18 Dec 2026 02:12:31 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:12:31 -0800 (PST)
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
Subject: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Date: Fri, 18 Dec 2026 18:11:52 +0800
Message-ID: <20261218101202.241119-2-zwwe1f@gmail.com>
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

Kernel users that do direct I/O to a file need its alignment: loop and
zloop set their dma_alignment from it, and the NVMe target needs it to
use direct I/O only for commands that meet it.  Only a few file systems
report STATX_DIOALIGN, so loop and zloop fall back to the limits of
sb->s_bdev for the others.

Add a helper that reports the alignment for a file system that does
direct I/O straight to the block device it is mounted on.
iomap_dio_rw() needs memory aligned to the DMA alignment of the device,
and file offsets and lengths aligned to its logical block size.
__blockdev_direct_IO(), which file systems call from ->direct_IO, also
checks memory against the logical block size, so report that for files
with ->direct_IO.

Suggested-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/stat.c          | 30 ++++++++++++++++++++++++++++++
 include/linux/fs.h |  2 ++
 2 files changed, 32 insertions(+)

diff --git a/fs/stat.c b/fs/stat.c
index 8662eac8375e..4427b3967ace 100644
--- a/fs/stat.c
+++ b/fs/stat.c
@@ -165,6 +165,36 @@ void generic_fill_statx_atomic_writes(struct kstat *stat,
 }
 EXPORT_SYMBOL_GPL(generic_fill_statx_atomic_writes);
 
+/**
+ * generic_fill_statx_dioalign - Fill in the direct I/O alignment of a file
+ * @inode:		Inode of the file
+ * @stat:		Where to fill in the alignment
+ * @request_mask:	STATX_xxx flags requested
+ *
+ * Fill in STATX_DIOALIGN for a regular file on a file system that does direct
+ * I/O straight to the block device it is mounted on, with no constraints of
+ * its own.  iomap_dio_rw() needs memory aligned to the DMA alignment of the
+ * device, and file offsets and lengths aligned to its logical block size.
+ * File systems that do direct I/O through ->direct_IO use
+ * __blockdev_direct_IO(), which needs the logical block size for memory too.
+ */
+void generic_fill_statx_dioalign(struct inode *inode, struct kstat *stat,
+				 u32 request_mask)
+{
+	struct block_device *bdev = inode->i_sb->s_bdev;
+
+	if (!(request_mask & STATX_DIOALIGN) || !S_ISREG(inode->i_mode))
+		return;
+
+	stat->result_mask |= STATX_DIOALIGN;
+	stat->dio_offset_align = bdev_logical_block_size(bdev);
+	stat->dio_mem_align = bdev_dma_alignment(bdev) + 1;
+	if (inode->i_mapping->a_ops->direct_IO)
+		stat->dio_mem_align = max(stat->dio_mem_align,
+					  stat->dio_offset_align);
+}
+EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
+
 /**
  * vfs_getattr_nosec - getattr without security checks
  * @path: file to get attributes from
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..7dbffcabc963 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -3224,6 +3224,8 @@ void generic_fill_statx_atomic_writes(struct kstat *stat,
 				      unsigned int unit_min,
 				      unsigned int unit_max,
 				      unsigned int unit_max_opt);
+void generic_fill_statx_dioalign(struct inode *inode, struct kstat *stat,
+				 u32 request_mask);
 extern int vfs_getattr_nosec(const struct path *, struct kstat *, u32, unsigned int);
 extern int vfs_getattr(const struct path *, struct kstat *, u32, unsigned int);
 void __inode_add_bytes(struct inode *inode, loff_t bytes);
-- 
2.53.0

