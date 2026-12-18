Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588971;
	b=mOcl2GZUSoLSGu5IoTaMuGkF1onM+pKQeZEXu/YDEvJhvbj/yU7PgJ2nBoYrIJzIxlzf
	 /Lw5skhite/m7ZKAd2u0afTBKmMBPMiLAwl2Hi8KaBxFLbp5SnNLdTpnu7cJcTeLeBrfq
	 zKnTGt1quG5qgWfL4J8UoX3W4QGGW3NdjgRWRch2r9azzdykf1+klySTpnbaUd+0nLqB4
	 V1UFKFng6zih0K0MpSaFR81yqxfJVzdg996OzUS2MimqvN4UM7bj83QcnRrqmmJU0r5kh
	 dfyOFwM9LE3tXFgYFdC0B667PT7Q8AcVOP+P7FyStNict/p6mwf/gufXt6SNuqRpuYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
	b=R35XQTo5/Lt73hsgrLoZ8Nh5TgAONcfyEdeNvTElPrbjHRpG8GHhhCAMonWpC92ii62b
	 HzGRpgs3HwkA9vuis0GptnLmcK9l1JoeiQC4WKdImWp4Gz+3zibsHjo5/7/nWH6zRoCoK
	 C98+dLb/qSFZOHtwIPmPU8wrPEXWVn2Vp94OkX2+vNhTNunDXDxYN0m7Yfg8TMBFWpnQa
	 DOQ/e7XXjQFPkPQhTq8GzcaPOPTIxvi9lTIssumC18TYjpbFtxFpyBOURqwNLVPK8zA64
	 REvRt9BtioM29Bc8S3z10o7iPqPIN5TrkO69JefwTEU/8idtbz26Ypi/A4Mf32Srumg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDU7qpJ7;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF569606A333
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF569606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDU7qpJ7
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so254007a91.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588970; x=1798193770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=nDU7qpJ7QHJJEk7YCp3YBdFyFMs+KSk5VXwZ/AtXrvRT94qKodTOURuAykGM335Ei3
         4o0h1qxm/ouWUfaUId9/OzwxLMQD3e/Ru0xrcJRmOpKHBw/IEwT3TjLSFOxS7qTNuMOb
         uxrjZ+sIASbIbj/LT0owVCFN9e7DRUBCjBWHYT35H0AlMwfXSKRaZFa+NcgSAp4Er0qg
         NkFIY+fVqQwaG5vzYAmPJuBkBmz77Pzj+Kt58F8C9wHZ9uFCLqQs+O9AjIeNNz96auAA
         imjn5G3nHRoXTIgBg72Rx/xLMrMGFSB4I9ucGvIMlncu/hh81vYCj3d82J7GzHSvIBjT
         jU9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588970; x=1798193770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=g6QrhYkDg3ML8QOxVcgcOnmcQihEQlJVtTd5RvXu/EgH6Wp2l6D2FCgewx5WN8ZDtx
         QaCC2wfMPFUPI54GoaB7UNwzWeTpnjNiOCxZQOQlbMKA0sa7FITGNMBgZTVssSJae9HM
         WoercrbPCuZ46pPbr9F6KnketIL2fq7jKy0vIb0XAAt0SdxqP8T/LsU+nDqKeDVPKMOC
         +l8wEHPSYAKlcFbaSKilpN6i0ymqEdeeGqT2H4BToqaLgtCP1hiZaYN9HyXu1fezzdOo
         rrnScB6LkNbsmuTmrQZKxz7BQVcBcEaE6KfpLNAsu6Sjz2mVS1ra3huWIHrIjK8YxXdx
         WH4w==
X-Forwarded-Encrypted: i=1; AL+hErEsWcZIkjzexjaxtOnifDfOgPs0pm5d91I5mobIfnn/34MPoOQLoftApJXp7wWVBOIErs7Qxo71DlUoSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4BWEGc6eIV9+Jm1HxjKSaoOJ1yxXElUIrgjrB+2IpS5p9i2Q0
	lU0sQOLBzWWx6YMn1nwSJpRY9LOF+ywmrKTYqFRAaBY+OuzgBZxN0982
X-Gm-Gg: AZFdTZecibYABQ5kRDyU+tVFKWh0O81JoPbK8xmJKKlJ7Svbvexj48k83DPswxFYnh8
	xWUH2rYL2EnC4gAI4D0un7X4E8HDCxyvJ6m0LdIoees7IzUHr/u6iOzfkr/RewGZd5v9saTSaXe
	wMvFhPtAVaz2ZaMhnsBI6xqiUl9yDBgK9kyV9cavPAm9B8avuFuYzosgK+KCa49xAQw+YIh5/qy
	GzemKOg5zkqWCUV/yJyNopGtRmqlw3xVZGKRMlJxREDdzgHLzn22cGPxHbk9WGdZVArv0h8d02+
	cLJfgjqyypIIB8snpJtnDP53HDHXGdK9e329dBvj1yoy8w4qjrTnZoJufTK3dEOzUV16vyxtrF2
	8kYVDjdPqbael3xGDFp6vVHOwrq3TVI+3fZU1rKkpdli5FnIdDU0/3mDisIoN1QjILvinudRWXM
	Rfd5nYjW61b/8SNhhJp2OjwlRFyRF/d0GOEiFNkNJAwnKXFq6WdjZW+NOBGKdJtAt6FptADT8JR
	VqTzyLm4BWpEL5sJEOuUXo+ER7TYnWuTNN87jI1SlA+jxFdnz5RTSCCGfWFEvLETvOn0AseKnyZ
	dnMP/t92LuNgAAGgGRRB1cAbSeBc2EZ3PlX9uk+SeDuBq/kn1uwEXx0g2AEK0fVPS2NKOf7k1uo
	dsE2n4nqdtBIksAXBQdBMToi1SOODl1rrp9d8TZ2p7RqUEvC465fOsK+a2Q==
X-Received: by 2002:a17:90b:4a50:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b96ffe48e7mr5939307a91.5.1797588970036;
        Fri, 18 Dec 2026 02:16:10 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:09 -0800 (PST)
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
Subject: [PATCH 04/11] ext2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:55 +0800
Message-ID: <20261218101202.241119-5-zwwe1f@gmail.com>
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

ext2 does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ext2/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ext2/inode.c b/fs/ext2/inode.c
index 9a5416fcd8ab..7db0d4f90837 100644
--- a/fs/ext2/inode.c
+++ b/fs/ext2/inode.c
@@ -1628,6 +1628,7 @@ int ext2_getattr(const struct mnt_idmap *idmap, const struct path *path,
 			STATX_ATTR_NODUMP);
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

