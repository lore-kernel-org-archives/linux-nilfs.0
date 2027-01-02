Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902823;
	b=I74Mk7JgjQGf4a2Bgrl5/I+Vwe97nT+L1k+J6l0i9XY1/ACryrlvnNan2JJcXlDRzK96
	 z6dWG3A36MZnr4ixTkt8mXs78G2W0AIKzARlOwaChWrS71vPFPrB+s0He0LH6rcDkEntG
	 LPG6FxfTQpN4BQJZjkbzSC6q8dZJ7pP6pJo+H/mZ74LyhFNXkJfg6gWuwmfKz3Q0XfuyZ
	 gGa6boCuofkjfEFYHLSQOeY3O/MD3ea1DoqvVQiUTE/GxqdUMABXrLIpcFzq8uPNfQWkL
	 y1zzsrMqJ7FsMsyAs8UCJgZ3Ful10HPeNAJ47QcfauyC0wJ0qaIzhm9kXUiTxmcYOCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902823;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kXZG2yttKwkHTVu3T+aAcEm6outoGiQjr8dp/9pSzjs=;
	b=bheF0enrYrhBF0l2WeVVYtMoLZEGSSk6zZX/oE6vXylJ8SMERV6fRjzXVOLK/6YP1tCK
	 zEy661/z/XM3O4LfmWaiXi916eQC8fM7c9udcldXhGkgDrTGsKS6Ev3r4uc7Zd4rz2boL
	 A7X5OM6FuEX9Z6lPK6v2gs/lNLWOjBJR5kjlHLxGHd+5hastEPLO8D+bKr0mCiAEhFN8c
	 0RyXtD22TQ14IvqvWGLr5MNfKwrioBem/vEa6viCgfFVL45f9LYNYEsTBU3Nf2QF9Le3M
	 jND+YJh42GJghQ1j5ERGbVz4B4in/pIRnvqm26OeilDRWH0oiP9RzKYKbtU3W9MACMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=C0z1RDJa;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C9F606A697;
	Sat,  2 Jan 2027 15:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C9F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=C0z1RDJa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798902817;
	bh=kXZG2yttKwkHTVu3T+aAcEm6outoGiQjr8dp/9pSzjs=;
	h=From:To:Cc:Subject:Date;
	b=C0z1RDJao1fjjGboYoj28qxGfqTP/BMIXNGVf2evHGWhL/fehowMDcdXoNs1O3pCO
	 ykTv6/l0L8v//bKzhP6PQnUhzMEvnD9Yc6KMZlS986kDo9vtVpdWYVJb4NSqOzw2If
	 GEs1PeO953RaypSvpva6eUOjhX77Upubhxt6j3/4=
Received: from localhost.localdomain ([2409:8a00:2541:64a4:c8bc:9cd1:4eaa:3])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 36306E1E; Sat, 02 Jan 2027 23:13:35 +0800
X-QQ-mid: xmsmtpt1798902815tsed0w580
Message-ID: <tencent_442C96C9D0841551C4AA9CA87AC4F6944009@qq.com>
X-QQ-XMAILINFO: NtJ3KPVhtqciZUiKOuvGFAUkEGBDsAYNxI/bhSBGoUtXakLhvy/X0hC4B1uWQH
	 WXWgDgvN2LBF+8/g62UyD9+0vxGWWDEir8Ybi540SKFxaBDpDT2d0L8ia0TQ4d134BZXy5iTDInj
	 Ic3OrXsFU1a3AvWneAkEd7aidbcivXn6PhmSEty7KbJP03GleeOdhfMxB1nh8qQ0DvmNDKn+Oijh
	 X9L4Vru7pjcrRTKyWRigqwjftoWr4viHfhKa4Cx4Uh14Wn28DNopcYkdem/A41Od+r9xQnEkK0PH
	 dtX7O2KMMhoep0C4iGsMzoO5cnVqm/aqpc1z2hFAPK/54bDZ5shUgPI1Pgu7P2NTzkBrp50Xr4V/
	 OwHgKpDPXV0IxqSARk0uwfz9+IqsMH1llY/a4a/pSwPkou3fqbWWCcpXsZXnXAm0wITt+jhetxRD
	 +rg2hkA3thYo4A+2BEqyhpQjDi/6MDn2E841dAjRqpf3nzwzvbmBI5S79ik25QajEZ7a5pDM8hne
	 E25CVXWNQYsdvFi1oqXGpuxWBK4GfdzWKFEMbWS0ZSKEWct5Oqc/1+/XoRaZtyB62c1hANqzur6r
	 u37C1xSnG0fITwUxSX382rJ8y3bJGNh62u6yp0xkXjEcd0qQJNrnrCMA/flQ3nrxT1+6hZ8YIPlN
	 JgrVHQoSEc3yVTHh5ZLzlPPi77Mt6Y4a+BLtVW+xOrzji8UZWaF/50J3yJvZQfeUoJffNXEc2JYJ
	 m0eVGji/V9YqzT69GyTq8LPyQrkodkxT59Gf2vil0ZKZ1C7psUeq2l18mbSxw1x/y99bSpug7f4n
	 mKjxxB0rfFDXOtdeWpt/GunANrPEcjLizAu1bQXofgvzGTI4uu0b4eLPfcghwf87dpgUMKYcF1VU
	 WmB8F3m4t/wdcAnlo960aclSmC3+HvUBrDJBsVkgvfbiM7gtBoVFm3jPcvGcN8mZxXdG5fKd9KP1
	 p1F731s8dGDmMbEwdPImJ2J+KhpwmRmP1fwMnHyXStSP4ZKCcbpCoRpyqSKpKEs/LDRFXXxfHLJW
	 eo4uLeMv+GGOqfiJzQsTfKZ9MNoL6HuUxaaPy8HXaCzLchpYj790wn2PguUM3Ikd1jVCCdfjE1K3
	 K+2N4beGhDaX5/Vbcym7RjZC7ckGHofb9q7e/ZYA0hrK14DIYBsE01yyrFbg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Wang Jianjian <wangjianjian0@foxmail.com>
To: konishi.ryusuke@gmail.com,
	slava@dubeyko.com,
	linux-nilfs@vger.kernel.org
Cc: Wang Jianjian <wangjianjian0@foxmail.com>,
	stable@vger.kernel.org,
	Pierre Gronau <pierre.gronau@ndaal.eu>
Subject: [PATCH v3] nilfs2: fix lost mmap write
Date: Sat,  2 Jan 2027 23:13:55 +0800
X-OQ-MSGID: <20270102151355.272954-1-wangjianjian0@foxmail.com>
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
 fs/nilfs2/segment.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/nilfs2/segment.c b/fs/nilfs2/segment.c
index 34016804af14..e6c3ffd721d3 100644
--- a/fs/nilfs2/segment.c
+++ b/fs/nilfs2/segment.c
@@ -747,10 +747,23 @@ static size_t nilfs_lookup_dirty_data_buffers(struct inode *inode,
 			continue;
 		}
 		head = folio_buffers(folio);
-		if (!head)
+		if (!head) {
 			head = create_empty_buffers(folio,
 					i_blocksize(inode), 0);
 
+			/*
+			 * if folio is fully mapped, mark all buffers as mapped and
+			 * pass 0 as block number is fine since log writer will assign
+			 * real block number later.
+			 */
+			if (folio_test_mappedtodisk(folio)) {
+				bh = head;
+				do {
+					map_bh(bh, inode->i_sb, 0);
+				} while (bh = bh->b_this_page, bh != head);
+			}
+		}
+
 		bh = head;
 		do {
 			if (!buffer_dirty(bh) || buffer_async_write(bh))
-- 
2.47.3

