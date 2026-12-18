Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617403;
	b=QtFojULk6RuQRodY1la1X6HbKvIvRS9pM4ORE2o4TvcuOZCY/Ber8iPqquhsTrFjfZDC
	 /GJrbvfug5b5ixBGsiKYZjvgTkFOpOE862axq6jiyzXaoGVsrdJd9Xz55QV8vJfyR2XQT
	 X3jGvL9bC9pPPt8hjxcqCwd54OKeAEhk35dVtlXoIA/wTOyTDEAayBe7WQ5GUJT6g+phL
	 0aoUPY5ARx8VYvCV+i6wUl5Zt724zGDyLsfx9N1WCrbOIA3ujVKdUwb0rxjQNGnY3cJMC
	 OwXYJXYtYhhQSf0PvTZMynJdCLmxgY5c0xR5jJYv9JkkfmVA2hyyWJdHOMepv9o+OQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
	b=06XwNr0viG3ZSIUgsQ+gkc3x8WRL1sEljxJGBJHfdK/DLUsTGk2tD/0I3R9xhwZkezEn
	 6XcEddNf27Ttu/8m0ijh5BhYmg9xOjU1w0Z8lL0JfH24ec5plTy3JS2h34TFG0L+2l41+
	 U+K7fyVtCWzilw+L61SH3550SkcJUsZ76GsayEIfk4y9tNVn1Vxho/dmCXUhkRlkxqt7Z
	 0e0KO6lhVO16GnhIsfVXl2w0lvLOr+pWoHsb9VgsFO4Ku6woXVei4nP/KHjqiiZYiRR7b
	 3ymOhYQt7q6Mh/Eq2TjyaMGMQ3CoMZkgAi+up9qJji2FaOBwLYCo6i5yMThSDdKCumg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vRdf22Y/";
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DB9606A339
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 18:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DB9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRdf22Y/
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5365f9a04c5so26118491cf.1
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617402; x=1798222202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=vRdf22Y/VIoNVZszBBdsKgrSN/TnLGxd7PW1b1iqtGVt+Kyb+iqBH3eufbSz/wdITj
         xrUa1iEn1ZsaRsr60yRdaGA/n2RO+hB7zaCtdG5UB0wJD6HPkTptzeZ2InCbiFctwnsD
         mn+Yt4G3xD5K3Y4iaKRL/lkAM7L+NFIWacbgZfCN1mkvui3zmzQ3fng28IOJQN4YXnFX
         L9BXyU5Y/UPfBjW47kr5l5FynQYiuYZc+J77ZJ3U8tmbsIpdr6oBhJJXB9ZGQpwN88Ky
         9NdB9AogNNaPOJnwTTXKH85maqSGGIXf3A/ATDOURwhAAyWAeuphAiY91VPtT7rmLc+k
         h9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617402; x=1798222202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=pzt6Ny6xA5a+XhzXI2zxYIczk3fyWc85DP/opn3QI7YFds2W5GHqUyypVBSYvoPWZC
         BnsztUZ9SIc1a/Xcx6/4RruRMqryM/oDlW/duhgmVtQVp8jy/tar5wjp8AQk0+jlyqVI
         eS9nOoDNuj6Rce/YmgWD+8bRBRJyiZeUZyyb6RwZrHLJMUxFIUHPKKJipRAGZIxsXaQj
         9ztMfE9gJD8c9tjLetLguh+QZPlAXO31/XmtU2hKj2qRVi16INGr68WFpRxzYN7m1+aI
         YlXwfCPlSiJr8kYyYhBfmJ9O2L0gT+MTQ8bF2Va2EK1SG3zzxk5u8zjWPMo6nwPxcwbl
         RxeQ==
X-Gm-Message-State: AB4q+uG+BzGx2NpX0D67aK2bSWgX2ABzaYtzcYQT6dcS8wb856uU3g98
	q7oSRq1rYp3KxK5AC3QbftUFrF7lZgv78i4IXSN5+yM6Y5n749bfzyPE
X-Gm-Gg: AZFdTZfi5JJyJP6ddZ8o9aqUtpaztpAfp/8i2mNqaU8snxRY8cc8Rew8HUYbEnnitn2
	3eti6hRSyDUnLlm87oRS5YNAKxFEcPOLMEMDp6siRzRZaiKHpTJoWLip9zqlxFQrfW7wuOPzpTV
	nhsRvLU9zsiWtDHNewUy1U9Ppficifg63OtT1p65FgBTMqxIkRGU/W7TGQvHM/eayFzW2WBo6MO
	aoaiEZHO/ZPBKaSm286rOsEgK8X0KmU7LVX2RCE4vOd+XkisuEj+u4jLyNjHIecGcMrzuqaQVzz
	wT8vdAsMMd+7OlQyYsxrA0/LCq1ZW1T+545OBWD1t5hLNh9nk8mGSvwi5sey7XZ2yRKkakDbkGL
	8VfIbtfx/M3Ikw2TRTrQBI/y38oZxlZAsOtAofoxbbg+jG0PWtiBKv1D2cPwClCdzxITwmabyml
	gCuf2KWiYrmSVqx0BonwCqXgsUtgNEETbZUaJQmInVNUf8pfpAHg70aROBwX5NEkUk6EkzRQPe2
	HA8imaLaje1rkCkOdJP3JaupcEPn2GwHc019mAl+nnBamFsEFjG98csav4Dtecu9FqKWoAaqOV1
	58VyHr3BueWSQwxEGiore3Dgafete1BRFV8EKz5VTlFvGdwkcg5Wf7/3QPf2vrXuOkoC0ed0TGg
	fdxPBbwkZrIcLWKqHgTqH0/sOPg==
X-Received: by 2002:a05:622a:413:b0:560:2e99:1d92 with SMTP id d75a77b69052e-560508e452bmr117358141cf.1.1797617402178;
        Fri, 18 Dec 2026 10:10:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09cb26sm75726571cf.13.2026.12.18.10.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:01 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/6] ext2: reject directory growth beyond 32-bit size limit
Date: Fri, 18 Dec 2026 21:09:44 +0300
Message-ID: <20261218180946.77-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
field; the high 32 bits (i_size_high) are only used for regular files.
Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
writing the inode back stores zero and the directory appears empty after
eviction or remount.

This is already reachable on 64-bit kernels, and on 32-bit kernels with
page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
append a new chunk when it would make the directory size exceed U32_MAX
and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 7bb97035a895..a20522ade0b3 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -511,6 +511,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size + chunk_size > U32_MAX) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

