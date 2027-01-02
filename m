Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855711;
	b=wlhZRpB/8K9peM9rsPnO0WXwYpxwWe3ZADujLch8icouTs6eGxsV4L5J1Et7GPpevXCu
	 IJJ39ktlPYSLAyf2ykW7VYembp5GFI9as9ZtBr4zsO9hNF6e4AoGsXvwy1RMrJp48tKqq
	 qwHdlT4md2y0dAG836TMd/DMswaCMNwJaWCFxbxrU2MA6vwrvAxiPwtu/WSClduikjN0a
	 cWy7lLEgTCCXlsnKmSV8DV5SttbP0gLp2+xnf9YyvxmiPMDk9z2dyyRFEJlDiK0JySKRv
	 F71sAQsqqOO2mTQmc2Kx3DcyxQVjpTeqqmZwQLRLQMx1Q7JBU1OV5jrccuGl2b350Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855711;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gPZkcPF1HTrppwDdOepH7mTN9Ig81AF6Z5LVUkz+XPo=;
	b=JulKeMvDCYANz1H1isVy1CSgU+bSpjgzTdhpfWw8PGaV6soWJReH+m6QMyT5Fxtgl5mq
	 XmPjWhmxvdLZIk5C+d5odbnLiycxuFAjMV+bO99UmeuIib+uX5vM+N3EVEgUP2rgPU7no
	 K5ZqeLdwSzZTvxzHw28u6BQ8a0SOCiVTlG0VvhW/4NDlByqoNlkWzNkw4j8/27bBP53kP
	 HGyMYftST8TmI8cho6yi0VtX9VQneVGX2EEmPdYBSwIaFRANSdgVY6H1HA4qJMS+Nb8Me
	 sc0FrdzdzPjiWeKyWnWhMt5CcWkt+WlEHxJsf/02WjbpbQfIQxWCQ+7QbphmrnSX2mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=XrZbaLpo;
	arc=none smtp.remote-ip=43.163.128.44
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD79606A31F;
	Sat,  2 Jan 2027 02:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=XrZbaLpo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798855700;
	bh=gPZkcPF1HTrppwDdOepH7mTN9Ig81AF6Z5LVUkz+XPo=;
	h=From:To:Cc:Subject:Date;
	b=XrZbaLpo73XMBpWxk7dPiI2s2Xjmm8T4mWVKgBuE/qvmMk2qXZ7I+GoBBY8jXb8Er
	 gHakd4EzE9ZBKH06etcnG1Nvtjg4vNC92x4+lD+8kFa7HbBfSwp2R5MSyMSAQTRnTS
	 17vxRN+lYDNDigRFx3TObu9g/wpWA7FiyzrDCkoE=
Received: from localhost.localdomain ([2409:8a00:2541:64a4:c8bc:9cd1:4eaa:3])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 211B883D; Sat, 02 Jan 2027 10:08:17 +0800
X-QQ-mid: xmsmtpt1798855697t32859r13
Message-ID: <tencent_56AD485144CCCD09A6C766AF0FC46F590005@qq.com>
X-QQ-XMAILINFO: OM81xDxpmoVkEjvLsZBWr61S3L4RxIwLd8H/MKGO8gtJREIqcZG/mvLSGlweA2
	 BaKVIVoBQj0ZvUYfla4ET3mwyhdW7jOjWS6z20pElcF2PvN7yl2w+f1uyV0zdI28J7t+YFQTc71j
	 ToEiohYLPMuJUxhTJEWm+PLGH9tuCL9aVZfRy1E2Drdt7NgDAZ2H3kDAfLQAN3h0LLB6Pq64Ou1C
	 jvIt3O+KBVJOfW1Zaq7UzbtGkiLJnYQRDCXlRId/KTmWp6J5jnOMIOPrlN6ntCL3bU/PquwzBUPS
	 OIgeDVBMwr0YSrYyie4rRCQyLMHdLoMSl+sEu7u2hoEHPZPdtsTv5YjUyG24nONJ5PVwDaupp+fb
	 Lf4I+2c23KQ7ORAGmsFXOrzFQVvzJjCeIJQl69HOTC+MxKw85iqqlnUkPGrJ/lhr3dTKGCn4pyu/
	 hzTbPsvb/ENhPcJfRBWJNRCgywx0VoQSmIwryMU8YfkVtV8cmppmnQK/70fvUI2fqg/FQ5vDMJLk
	 uS0ZQJUWp6CTNdpLPior7KDjPrH6bEIvOiAW96xQqHhiDetw76DtKbynrRRm/udGdy7cz+djKmi0
	 YXpwxH3Es6wmwWhR50OXDa1mNw1xwxtN9cOE6nyGMJ2cJDAcpK9Clp72MYsgXm2loXmXPvttcASB
	 mh9Eo5+47mai8/YI4smmS8x/zlyrAly18wbeqbBgg2Tlmmp2M+sUqrmRvU1bEkc17oq26kmErUJ1
	 4fU1jxMhTKFBK9nlj0l9H1S3uQz5YpoYJliaZ1BxgHpX19CfCt3PjoBZDvUHYNyo858WbAErBHfe
	 gq5bepeG+tOMthOmE6g2r9JUcT+5yrETjTM6TcgMBVTHKNGFwi2+i9bcaLbaoJqX4KsLk3aAIzPd
	 OgEQYfDV65EjmkRGxjdJeZmFS4Y/bxVoslje10/4FrRbRtowxcJYt5bsJm8Qwmzl+98rg8jIr5cF
	 9dEoK4k/YlZ6fkZOzTQAp6Rfoq9h72FoK6yOviJvBKKCz4YfHZBhL1ZcBH0/o8zrQQzdosLzu1OE
	 WS97qi08QnsV1dZqH1LP3ha+/HWzJag6f1pYTx/cbbgDgRkDKs7yb/cl+zMHYTNkccTJKMWJVKoc
	 S4OmuqyhxEiK8XkJI=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Wang Jianjian <wangjianjian0@foxmail.com>
To: konishi.ryusuke@gmail.com,
	slava@dubeyko.com,
	linux-nilfs@vger.kernel.org
Cc: Wang Jianjian <wangjianjian0@foxmail.com>,
	stable@vger.kernel.org,
	Pierre Gronau <pierre.gronau@ndaal.eu>
Subject: [PATCH v2] nilfs2: fix lost mmap write
Date: Sat,  2 Jan 2027 10:08:38 +0800
X-OQ-MSGID: <20270102020838.242799-1-wangjianjian0@foxmail.com>
X-Mailer: git-send-email 2.47.3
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

Pierre Gronau reported a silent data lost even after msync(2). It
happened as below:

1. mpage_read_folio() try its best to use page read so no buffer heads
   attached and set folio as mappedtodisk if no holes.

2. In the first page fault, for the particular lost page,
   nilfs_page_mkwrite() takes mappedtodisk shortcut and mark folio dirty
   and nilfs_dirty_folio() takes no buffer head path and add file to dirty
   list.

3. msync(2) trigger log writer and nilfs_lookup_dirty_data_buffers()
   creates buffer heads if folio doesn't have but not set buffer heads
   mapped.

4. If write this folio again, nilfs_page_mkwrite() still takes
   mappedtodisk path but at this time, nilfs_dirty_folio() takes the
   buffer head path but they are not mapped so nr_dirty = 0 and file won't
   be added to dirty list, then the write lost.

To fix this, after nilfs_lookup_dirty_data_buffers() creates buffer
heads, if folio is mappedtodisk, then call map_bh to set all buffers as
mapped.

Cc: stable@vger.kernel.org
Fixes: 136e8770cd5d ("nilfs2: fix issue of nilfs_set_page_dirty() for page at EOF boundary")
Reported-by: Pierre Gronau <pierre.gronau@ndaal.eu>
Link: https://github.com/nilfs-dev/nilfs2/issues/180
Signed-off-by: Wang Jianjian <wangjianjian0@foxmail.com>
---
 fs/nilfs2/segment.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/nilfs2/segment.c b/fs/nilfs2/segment.c
index 34016804af14..b7e238ee3081 100644
--- a/fs/nilfs2/segment.c
+++ b/fs/nilfs2/segment.c
@@ -751,6 +751,18 @@ static size_t nilfs_lookup_dirty_data_buffers(struct inode *inode,
 			head = create_empty_buffers(folio,
 					i_blocksize(inode), 0);
 
+		/*
+		 * if folio is fully mapped, mark all buffers as mapped and
+		 * pass 0 as block number is fine since log writer will assign
+		 * real block number later.
+		 */
+		if (folio_test_mappedtodisk(folio)) {
+			bh = head;
+			do {
+				map_bh(bh, inode->i_sb, 0);
+			} while (bh = bh->b_this_page, bh != head);
+		}
+
 		bh = head;
 		do {
 			if (!buffer_dirty(bh) || buffer_async_write(bh))
-- 
2.47.3

