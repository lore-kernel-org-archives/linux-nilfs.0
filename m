Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588986;
	b=S8xl0oM66iZEI1p5hCJmCR9v3sg8YrjxgxO6CLGA2Mrk9z59e+ptPwqkwGU5Zip1U/2g
	 zGz/jPT0Ti/0ldAxpdDkxkJEF5TOjVilIaZ5Yy4WeMZG+8cWt7LJbeiNNoo1M9VbnkAfr
	 abKCHtSeWg3R8aAkulFhxM0/8nF60XoQACMNnYaZl1YBT4J6hiPXCaNjhGTbTYp0bJG+e
	 B9w+LK7DuHzUIHjhhLyJsg6ghG7Pm0zDnwirlDVjYJOel1gijP9JA9Hmp4WKCiwz2340S
	 5gOX6r0LnCM4WFulJcD0ss2nXJ91K+3BBfLCuZ2ZukcO7cisEY9tSgqe0GvrAnvkVsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
	b=yFfwE/oHru3JKHkPuvXi+sMJcGrBcAYmyLeUuqy2bRivB2vAOdWMQcLW5Zw3lhEBm1Xc
	 /V+6Y7sOyKIPDmM4x1f5SGNrgDM5v875xkGYgnUWmBIixsqo3m6ExTEIOr3Z82gRQdgLn
	 XE5bmkLjjIDOD7BgtFjnyxVrGgzgfHzNjBoUFMd9g4XD+cMw+saaDJ1bDEzA2+VrQ1zqX
	 Y6PlZ18MQAnQrf6DXWWbRUcq8uK9W7DllrJG5GTkOm2onIx9fHXWZ924Dy0wikO77vXWn
	 VDlgdYeasG05m9NKLyUJ0Wh6pUHVepb+gKIcnUqac8lxc4tZONIx/NHKrEIptYSHEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANcTs2Hm;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10412606A32E
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10412606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANcTs2Hm
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e3ec810d05so67530b3a.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588985; x=1798193785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=ANcTs2Hmd1JYstds9c4FAbc081kf+CqKA411L5MRi3pvsnT9ZEmbZAiNf5kT7zW9U2
         74VwUH78dAkA+QJp56hpI6IIQ0PEL3Ae25IgW/A+F+x5Vl5FvAcli6FdQL0uOxIuZzLs
         0p5U+CjBlsk5PEvPjRcFSJTyzpfANqKKZLKXdqcX2wc3tFWYF+RQryNo1HpkR/Jz6mlb
         Rwr9PBt0eaNNKM9m75ABEVO8WGNjY9RspeSAv66t1jh43kryKLcqrZK2bRuYnIQiFsf4
         wSFtRNMCVaLvttc6XN77OTgyNkbpYdGA4JoPhV3vTagOhqo8WXmCaykwD/jIOTiyznXQ
         05Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588985; x=1798193785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=P49hLG4S4g/iXF3uqJYSQ7uYdUw34WuEXVC9r83iN5ao8bb6tC1dzsVfbnAASetvDj
         rBmpMe0zttnKgHVxwBAPrplF6P70pSBUfF1JTx9HY6VU45PeWzmk3dNLK55Mi+VnMz7Z
         hbYlx3t2+2yamGoWcGOJYlZxtEZoyGSN6DuLB+ArIp4Q56+aHD9dJDwNY5nRHAmYJE0Q
         7YjEHSU6JtyYMtY0V7WAoCpyZQPD+MDq93NJoSBa4XylfoeOQPZWynayiDfInPnQHZ2g
         2d8X4osCd3ALdNdp2auyaKHaD/wfAwqMFCct9FnA+F6LFv1wcTpRtVJ3HnB1fM8d0Z/e
         volQ==
X-Forwarded-Encrypted: i=1; AL+hErGqsQBRYdD4HhPdeWJSTKiL8/f3mZZP9nHFW9Wf5ly9hOIXUpGLlSPYf99YCGlNn8HGncd+sShCewzU9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCMBoTAbIuBeA2kl1Wy6HOC5GZL2scud0LIJGeSVpcYBMlitSM
	EtSSX1JuVJLfcdXtKMa4x3fE4wKEeqGMhrRJ5rqvVQjk5LZksp2HdAqg
X-Gm-Gg: AZFdTZd4xAd6yOvqps4ScqEhN+FM+vh0TwlkjPfFB27sYn/4e5AmFhN46xiO4LGINS2
	+UwtINltAO4ebTmhXh2mu2WHLCfIOMij6dptaeDr0G1iv3ApT71/LX6cd9CU2C3w4e2DtOBfMTL
	4JygHDowHcjnzTboRNKlrH+RWgu+wYVRmo2eSc+m3J1gLbHwRzdWKDmd0KLQEVDynAKtpUEJSDh
	Q35TkMFWQjTbk9VlnwNAxpojvu9sfOtsQK5hLgyH/0xAkPD+Bp8lTlsOcEOJbKBl2Byz3rCcHsd
	/P/swWq801LbcyhoWeLU+0SoneA37mFSgfvt+UC3bHKKamXK5X2fgbsVet8nhP0+zWxssDmQUNm
	/fyq1mwxnSkX9SIT9Q0SicS2aY5nSQAmPOySvhje8sCZWemoQ5XdnSQyHW3lVKv7WlSyZjRUEOB
	sHqYgJPyyAE2ikJ7s9/lgp/ONIveyDZSey2TclGhahh38DXEZ2llNsAIL503jmZZQKtAeDO2cAs
	NvIexThkHv9L0Oj6YEfXr9EqZTMpsyDCeldZ5sUjlfTCKH9tpeLTjrviK9qjDx1A/5pj6+U5/50
	23AHYVRGdZQlwE7kkZ6TVBUFb1q0Pa1on7AS5+sZRu25DnQbvQI5Qxdmqi98kIXMsqQbDaR6AQb
	sdrxBjPNFTNtglvXuvQypths+vThSWQe1FfqZ
X-Received: by 2002:a17:90b:35c7:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b970027898mr5907397a91.6.1797588985346;
        Fri, 18 Dec 2026 02:16:25 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:24 -0800 (PST)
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
Subject: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:57 +0800
Message-ID: <20261218101202.241119-7-zwwe1f@gmail.com>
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

hfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfs/inode.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 40c169d67664..8e3ad35cafe7 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -744,9 +744,21 @@ static const struct file_operations hfs_file_operations = {
 	.release	= hfs_file_release,
 };
 
+static int hfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 static const struct inode_operations hfs_file_inode_operations = {
 	.lookup		= hfs_file_lookup,
 	.setattr	= hfs_inode_setattr,
+	.getattr	= hfs_getattr,
 	.listxattr	= generic_listxattr,
 	.fileattr_get	= hfs_fileattr_get,
 };
-- 
2.53.0

