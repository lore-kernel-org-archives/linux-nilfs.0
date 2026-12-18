Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588958;
	b=j9dOj1hXW/5h6vgQQRusRy2WSTN4ETO+601YYHQTY/i+4hkstyy3qddVu/MYJFvepIPr
	 tlgkaz8j1BtFAH4KaJ71Z7bLAjNMJpMhi6GSD//IKbN6LRPMjmUugj9DpoikPHbiLUgaN
	 LrjIrsvwnXzDADUGUBISWreBD5EJ5uRo/tGbWTyqW606WzC3nLC76jVdZBC9UE/MyCzW4
	 45dEvdInoU+v8yYQMf8fXF8zeEOhuWrNRq8cQ8OhH0sfCYyo/GS0QxG0n1hmEtT9ptB3F
	 20or3HsTrZiwYiWig0DdCoAvHu82xDQMCgxIss0oBU0GNIuo4yCZoFZ9lu5VRyC2nTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
	b=5crresMboOKEIkSXTlkDmtwMo2S/jR3N/Oj1+1CEdBH+/SHOw5accAT4GlW+60MNbeGP
	 zXxVd6/Md+2T382t2lTYlMSlEFKfaJnhdoR19NnOcNZS4rqO8UvKriEUnEZGZE+nWdu2b
	 YKiOG6UT7QlExNMtn3V9uh0Qpoj18HLkPFFm/orGvLXA7kG4LRk9c45BRAURElpWbMWYi
	 hIifEC7RQ1K9fqrIj6JPWF4IcpxAjWNgLuhj69hcvZ0b+lZuBb8ZsNKmQuDpWpCkqQpaM
	 Oz/6oGZYD4d94+MQDIjmT2wuOLc/Q2QZf21gkiSDnM95WXUTE1eEpo+jK434Tz3BYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lS337mQt;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615D3606A32E
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615D3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lS337mQt
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b51284667cso110445a91.0
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588958; x=1798193758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=lS337mQtk76UHrHe5k0dqDABlJrv1ljLXKKH5RDV2H8Gh0B5z68RkmkH+RvFuBlHMa
         j3lljFT+Jr0mGdWfhn4grkLOvDwmpF7E9YG+5Gk3QTfe9++88/eyvDEai3V6ZP1gU/3t
         VXFmVhnRhpFUjK3hLBwD6tJjyOwW7vBUjyi+vkaPxFFFsnITp4EunodOPJnVPCpBZ34g
         v19A9omBeGctxN3Yxpl4JCyUjryF1kUNeirOy+wNp4tGDRnNQg7CmP4EwBU9Z0Z0cNQ9
         qHPWCfneS0hJJbWTGvw+dUkuCEvamGMleCOFdG6IZZiRddaF0t9FfKuX7OUtkiYg+L8I
         M5Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588958; x=1798193758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=LxzlTof72w4LVflAZxRLsmqdDO1+jXom0l8bSPcsFfJVd7ymiNdKhZt0Xqq8ZPFPoi
         +/Qew661CKcd4DvhcTLD3drQNArEONoB4JO/eVCzwnBJBEaNWr37IOi8PRjITjJQKQnf
         FPc4D+2KEGz7cF4XjNjApw3u1Epy60LQUzY5nN9NV+H5BxORznEcka/KEiJZapazHx4R
         jdhyhCmv22RHiZi0F4sl/tp/CCEAVHO6ofdUG3moRpb1lkYSf2REIQ0VBvp8gHtZ962Z
         U2vH1YWgrJKImoplE9npfA1WfhNCWy9jTw69aLPR4Zu23m7QGjjTUlOC7P2G2/Rl/aCE
         WHsQ==
X-Forwarded-Encrypted: i=1; AL+hErHNyZPXYyFKX6OPiOO16Z8va9QTDmWe+cSb+1oRNL6MDpgLkFbB73JJkjWfmYdiJu8ghI0X2cKq6Xx5dA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF94fN5IgKkwIQ1hDMYIteBakz3YtolHKWbRVsE1qbKrss+62i7
	hHlMEzDWlseGqD6/bOeMryFvtQXS7q3Jzvr1qy4PMlHzJT+BQe+SXdTX
X-Gm-Gg: AZFdTZeC3AYerLi65NqaNP+sFbGmD2rWxhPU/mhc86eckOupfkb+ZKGfCYES1tZ91yh
	L6Id40yXo1STxugigsVAhm5+WIg3FtrDF2lf7djIwcuwJBA7Nqp7Wr/QQP9R2o8pqpvr/c/pggi
	R8vOTTPmQNKM+sdYvcV6XWYZE8Vmle+mX37sPkDLE7g8u/25U8t26+2Qy+OwlNtnhJnhEL0wwrq
	+FSgAuOria9HiS/y9x4Z/XK2LKHvSca4Ape81B/+LfgP79ThsL/9K9SInFy3jH+cOj8NA8c2Soi
	ggD5SXR+ZWp/hracwlr2IptRaJSxOEVF69yhplQ/fFX4M9j50eF75jOhd+ZqhFevMwzfYMz4X38
	btMYhlrKvNN5b4BGkpbxk7myZpEXhEe0+CZZsAXlAM4MkIvRwiIfty9USU2/niBpXb/HTnd4gHU
	kKR7c8AGut3FJ56d95/IAOLz9VJnGoXc5jl4dC6qxRU9Av2opmDnUhPpO/xC/1NpXvSuR0wpAhr
	qjP0XXcswFhItdhvDaoFoOLg6Qmdn3fkykEiYQZycGFp9S8DI9vEXKeMoNuw0pIxhpge5UDDMPk
	dOH2eYWwjyOPIEDiiVGLOwB+zCR9DaF9zEM2HzSmWQrzCBjjY0SJTCJy7Pb+JK9aRHevSnaAbEH
	gY3bhVSgOUNyKZpl0t843puCylKpMdkPIfPqS
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b970165039mr6161006a91.4.1797588957662;
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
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
Subject: [PATCH 02/11] affs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:53 +0800
Message-ID: <20261218101202.241119-3-zwwe1f@gmail.com>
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

Files on FFS do direct I/O with __blockdev_direct_IO() to the block
device the file system is mounted on.  Files on OFS have no ->direct_IO
and can't do direct I/O.  Add a ->getattr for regular files that reports
the alignment for FFS with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/affs/file.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..0774cf7401f9 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -1012,6 +1012,20 @@ const struct file_operations affs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int affs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+			struct kstat *stat, u32 request_mask,
+			unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	/* OFS has no ->direct_IO, only FFS can do direct I/O */
+	if (!affs_test_opt(AFFS_SB(inode->i_sb)->s_flags, SF_OFS))
+		generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations affs_file_inode_operations = {
 	.setattr	= affs_setattr,
+	.getattr	= affs_getattr,
 };
-- 
2.53.0

