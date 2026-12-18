Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617407;
	b=wUx4h1wKKxM7gnctO95MemgC1M2d4HCjsqSxoSIoNFLML9TkXpHHcHj0qw1oRIu5q1gl
	 oz12pjw5QbFM4wZgteZJh0Q03jqiMNok/hrHJB6+9HkkJ7dl3ubEnxGY4AXMTE1C5zeYt
	 t8m1evIDWE/8nSgv3VaB7jz+YRJPLPuLFka+mifFgJAnvrpxDXplgXAEKncOOAoN12Zkm
	 4h5ikZBTnBcX3RGDfLrkBAO1iMVjo/Tqrf3jhYI9rlEJuj6yx2wQ0T3Rc70Aqq8jxtBqK
	 nVwiP+hDSNHwUAYc/OjKGsS40AxaNsoNCqD4rbUNZCuDOWUjb53koaqm16/9oW7RkeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
	b=onI0V0jRBvX1NKbkCo6GkS+1gcGDDW3MJfvXklaCbJvex4BSbPaI2HYoPUhdFlQ1JT82
	 loXeQ0VUJI5SR5Ha9QWgFf+UkVSw9dKqxERHMj+YgbHuu7Eji5zxjoTxqa9EF8UatW/Q1
	 47O4o7te/nlvdAaiGFGjXz7hTPhETiTV6LWn/+ZWB9F9DtTYleMqCMg2hYtRWn5uQ4gkq
	 mP7Y/Oas7tndLICf7SOhaotlmGWPpEfKXIFO2fCEcdQwZa4O6HZJ/19eB0jZ0n3Jb6w3R
	 3g7Qq+wDdF6nP1QIcZaGKQhQW7VJl0Hq2XhfWroJ2G6Xoz9OPZCLgj5TlK7hvTZpoLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaXzgQ2C;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7270606A33E
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 18:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7270606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaXzgQ2C
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94958650b09so203828985a.1
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617406; x=1798222206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=FaXzgQ2CL7Sahd9neDUMgMZW8QDGcLdpKwYM/OnAJtQOdvsLSl4X70nusT2vyG4edW
         urkgvEqB4lS8EzFvqnWMl8jTxwYb4zkZrhc3nJpLeWjVUowY3sFWO7ULNxS19yo5gZUF
         3yOe4EWbABo2Dx5NBQmEWXqEKw1VTIoQNYqkSugGeqVlr2qXwBOO/G3nsDibZmS4Fwa7
         Ml78JP1FQYri4HPUem7UKHfeysai40VMxGYRv/UToOJEixjAfqxpLj0tooi+mTNEL97C
         MrU4xfADJuOYcQtglSSYm8IaiEK4Ct+hnFcMdNgeOWG9czmGZEi5QXXQSGfRf6lXOz48
         4enw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617406; x=1798222206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=hg4SEx98PElqflU7bps74UyLx9q6YiliNtTfrGDH86LNqXg1KCFiaZbA0AzjuvhpFv
         CPGu9xHh5HqTUUlZc+IurSLCubX+g78e+Svm9akCi7s/EhlI1lyWA7TCgDJZ+2yGoyTU
         c3HncT3u5Eu62/GEzFuYNBXHO/UP84gJOecVkxZzsItCrJiOfzBlvZ9uOwS9OHC76Mrk
         ilyaU6zhiyc/qMst0ql3c3PIoGLZj1zYIgi44Rc13/iBCMs5BXlMwen6+9nLlzTJxKQt
         QeeP2rTQrhP3F6Eu6b6EjIP4nM/Q16QL5Jqnres1rmOt7Z9hiJjKVn906lkjAKqordrh
         gD2Q==
X-Gm-Message-State: AB4q+uGXMvb708WHToIRz93NMs01Nk53pQfKaJrsoebk4SRUYZO0FFQK
	syA09BJG6Qfy4LSVpfdJ9PF3ZY7h9u1Xd1G8b3x+Vkcn8BeazenqMh/f
X-Gm-Gg: AZFdTZfRaz1iEvnEdWuY1CEbFkjEc95hu5y7rnKPRe11N0w3cRRG8zW/9xvQNULoL9y
	mwCBgKpdXdUY09a9BT7+sORv+8yOuS0P32m236tms/sUhMr6aQfGV1RmQVc7KOCUaPgtwGLqQdE
	iA8ZufQ6jZjTaQkD0GkfEkSFIPwPGLLK1JvloiT9UTlejZp1cc/ZrU1c52oaY65rltaamNM3nue
	4wyOhZOe8wm2vkwJrD14a1Jo2jTFsOb1sFzkj72GH6hi5Z2tt/8/QdXPdVhFxkoQGMCP+zhps4N
	VkI/8LZdK3nHUQCRF/JKpfq/iQrK4jWc2nb3Z9FvNyrqegRkSR8wWC170VRQMP0Plxh6tV2QMVX
	7xEg44DvWKi8on0hnR9uXozX+pqMNtHajxGclLukbvANUI5eMna6lEtbRKdyVv7N/WezQqmOycP
	T3L2y2T/zYB24kz2kkaAK4nYlXO1wxU0JMITD8ucKSAx+kD+WqDgSZQcCDHoYlXUiMBCQD+bsMl
	KonbIzAW9MCcPPpztvQ+fDW0kxAbCY9cw8LtmgasxVrAQ4ad5QT849obquBGKXmPEl8p0rWpPkR
	3+gSV0ED9vM4s2rXcsWZwAIbEmpY472ftV0jQ9U/n7e8PMjB6lBROOgBWvV1787IdLeM3bE7g3j
	3A6HYCm7LsyTtSxKFk89HzxNPiQ==
X-Received: by 2002:a05:620a:3186:b0:94c:6567:1f8f with SMTP id af79cd13be357-9504b60b435mr624713285a.4.1797617405659;
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm709182285a.41.2026.12.18.10.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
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
Subject: [PATCH 5/6] qnx6: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:45 +0300
Message-ID: <20261218180946.77-6-ndokutovich@gmail.com>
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

last_entry() stores inode->i_size in unsigned long and computes the
page offset with a 32-bit shift, so the last valid byte count truncates
once a directory reaches 4 GiB on 32-bit kernels.  qnx6_readdir() also
computes ctx->pos = (n + 1) << PAGE_SHIFT in 32-bit arithmetic.

Use loff_t for the last-entry calculation with a 64-bit page offset and
cast n before shifting the readdir position.

Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/qnx6/dir.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
index 56bbaffe4b44..165a41351d55 100644
--- a/fs/qnx6/dir.c
+++ b/fs/qnx6/dir.c
@@ -38,8 +38,11 @@ static void *qnx6_get_folio(struct inode *dir, unsigned long n,
 
 static unsigned last_entry(struct inode *inode, unsigned long page_nr)
 {
-	unsigned long last_byte = inode->i_size;
-	last_byte -= page_nr << PAGE_SHIFT;
+	loff_t last_byte = inode->i_size;
+
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte / QNX6_DIR_ENTRY_SIZE;
@@ -136,7 +139,7 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 
 		if (IS_ERR(kaddr)) {
 			pr_err("%s(): read failed\n", __func__);
-			ctx->pos = (n + 1) << PAGE_SHIFT;
+			ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
 			return PTR_ERR(kaddr);
 		}
 		de = (struct qnx6_dir_entry *)kaddr + offset;
-- 
2.43.0

