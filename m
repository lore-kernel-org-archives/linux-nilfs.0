Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066312;
	b=1rAcI4GSwek1e3HRNWjuvVukww641CL3WGDpKNzhaNOwMGDeV3qFiO0om+BTCgfaauSC
	 XGsZECJxb4W6cYIeCu6dcVXyjxQ2NnQa8GtYtcRAcv6LGKyWkTb+29AGogesoW06PE4Qa
	 glniorrluadc31hDWJYKEvi564aE2p7OcK9xy3O7RzynM/OlSMV2mp+jmReqQdosELUS5
	 I4zyhekubAKTRqRGlCJmYuc3+WaKlP15jVZwiZU1Xct7I/UnwAvyqkbq3XVhiWs+kJjXh
	 IGp3zl+wQjhm5ZLnlZkRe4LDsnFG6j20QQY/S4XxO9lmRlcC14RSeMRE5tDN95dfRBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
	b=d5L4Kj+6Sio7WAT2HSLKj5o8XhrueqQlh0dFLZ/11uz4FE9LTCYv5YBBwQYyg3OYG84m
	 Hfyv/x7mmpNnEOzUWTuOMvCNREQz5KTZ91V7se+ClmG7jiH1LhQMIQ8qWquKOm9PhZ1Lx
	 G7GOIkgouyoboQlXVe3Jinf/vxKQ0knjWCt3kWDp9AHGjKzblZe9LAdilOceqKVw2MDIO
	 LmnLbkQWGKQ0QlCSpWDbsd/JGas1ehvWzRV3zCUYOGBA4Pt3ym0OaNLdH3MRK2vQI0vMI
	 Tt+Zn+Zlpz5wdL/u2XsABMSeL0JlQwYpF09Y4XwbPLuPtRoNdTVnXY02K+VT4FYi6LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAPGEU8c;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0504606A337
	for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 22:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0504606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAPGEU8c
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5606ff21b94so28058941cf.0
        for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 14:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066311; x=1798671111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
        b=dAPGEU8cuXdNUnuJ41Wesv5T7+IvJegyAHAfwxKCdvWkZgL0rKvih3aR6jat6GdaQA
         wrBs6ZzTbBEm+OrZEBLPDe4c5AViio8/wuVxB+WNV2Y/S7AAbbSiQjf8U7kEaG8kQtVh
         vWyZL/fcP74s4RriX87AZiJXhsNnSvT1R/R8TVF0Bg2zMZz7/FfXQmV2e4XavUj4yWuk
         rT1gxuRtiigzrol4QzfK0MlOJl+Eot23mxap4Kr0+ytJ3apopIMhEJ8V7DdrK61ZB+KG
         i5GaJLveCLWxzV2AqQM1CY88iqwmE1MnEckIyVsyiN1cNYFd9G2tlM5ydtbSSJBHTAgc
         cUfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066311; x=1798671111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
        b=E7T2cvItts7EuEvfCHqVxcWRstvY4eZwVJ6ENVvTUxmcK60ZA75IW0eqwt+Y+ULBuk
         bVcKcByEN1oONauGFqKRxaGJVIK+wUc5UmL/us5jb8FgBte9NQT7Lox+43kFJKTTCHom
         NQtmYL5Tt56nvrL01cVvunfOSlj+tVIvi/XXKW+STpnUxI/eqU3UU2KGzrtv6fras+Q3
         moOvbiH/F3FER5LSvuukdUrpYYIKjEwZOREz8hcuQPTKYSuO41gb5HhUjkSBD+mk8w+b
         3a7AH/3uhrGI9Fzzl8tT+tTlNS8064tUgRg1zIdJ+j0Zs0sGTBhOsSqKQ5aJ8U/wXUkm
         KAhg==
X-Gm-Message-State: AB4q+uHmU4GNupiD+iABhOV6JJ+8/yJZuXZgVrOgpfiNMECnqibpnFSV
	l8NIZNVM/wdmuJZCcU0qwR5kipkjXuAq31a4hcEgnm3iqLY2hmxxuOWo
X-Gm-Gg: AZFdTZce+69k2qQYyCfGMDvkKFN0stCVFHO+JH+xb1KCyIyw29CzDizvffr3XIZ3iB2
	nqkdiRI23KjP7V3GDKg5tBdu83PsjB7EgeCK9czdJPA6WSi7prgCMmn1/bzCiHfZSOKDG8RKg/n
	Y9b2Rmli46r/UkVeoxjFybVfy7GKAmd2M32MDZCB6DMt9WCwqxKwWtRWk0yOZPp3bCGbVUXqDmS
	w1IC6mwC8UCWnJ6SGHfZX5sWigYjxmmX3lkXZOzg5JzhptUwNdz+IWRgcKKoxrqsX1Y00SQO3TI
	/pRTJ79JtRuysNxnDYB5LDYuI29rSF7o7Q3grv78M1Q5laPd4GhhfMWihK837m8tkMUWq2xy7YI
	68Iq3EjSK+NK63dgcHK8u/kkb5CGiQwryvBm2TuIatPb4yKtkMpLkeERVXyDFzSnicpyUwiXDnM
	nSfH1sYSDl456kgWdzGJbFz1D8MACkIS+3LtVxiacTzY04rXB8mq/VnrgyK8DbB1U6EXbgEdAia
	ODDotFIaBNjlmtG/r/dvzEfEk7S+LwTp7mOwFMBfOvlfZbCFA5ay1mv/vixqt3jvbQln0TiYeoJ
	63OuSdqy+dbcqnI5VWiLJ+BzsCneXvduYfG8vfun89WVn6nkt2iMPuqBBH1jfEDTJ6sD4Gc3ShL
	A19G1Is3tdflRc5ArY+UJBUudKtmPukWVYa/Vy5+gc3Mf490n
X-Received: by 2002:a05:620a:44c7:b0:953:2649:e4b9 with SMTP id af79cd13be357-95627c1e89cmr1333727385a.10.1798066310964;
        Wed, 23 Dec 2026 14:51:50 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm1184391485a.8.2026.12.23.14.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:50 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 10/10] fs: fix 32-bit truncation of directory page count
Date: Thu, 24 Dec 2026 01:51:21 +0300
Message-ID: <20261223225121.304-11-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

dir_pages() computes the number of pages in a directory as:

    return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
                           PAGE_SHIFT;

The cast to unsigned long is applied before the shift.  On 32-bit
kernels this truncates inode->i_size + PAGE_SIZE - 1 to 32 bits, so a
directory whose size exceeds 4 GiB - PAGE_SIZE reports a small wrong page
count.  On filesystems supporting large directories this can cause readdir
and lookup loops to terminate prematurely (UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB).  The preceding patches fix
the 32-bit page-index-to-byte arithmetic in ufs_last_byte(),
ufs_readdir(), nilfs_last_byte(), ext2_last_byte(), ext2_readdir() and
qnx6 last_entry()/qnx6_readdir(), make minix use a 64-bit readdir
position, and reject directory growth past the on-disk or s_maxbytes
limits in ext2, ufs, nilfs2 and minix, so that those paths are correct end
to end when dir_pages() starts returning the real page count.  The fixes
in the preceding patches are prerequisites for this change.

Use DIV_ROUND_UP_POW2() on one i_size_read() snapshot so the arithmetic
is 64-bit and overflow-safe, the numerator is evaluated only once, and
32-bit SMP does not see a torn i_size load.  Return zero for a
non-positive size so a corrupt negative directory size cannot turn into
a huge page count.  Include <linux/math.h> directly for
DIV_ROUND_UP_POW2().

Do not send this patch to stable on its own: the arithmetic fixes and
growth limits in the preceding patches are prerequisites, and the four
growth-limit patches intentionally carry no stable tag.  Queue a
coordinated backport of the series after it lands.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index e180e6ef21dc..57a783b2519c 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -8,6 +8,7 @@
 #include <linux/mm.h>
 #include <linux/fs.h>
 #include <linux/list.h>
+#include <linux/math.h>
 #include <linux/highmem.h>
 #include <linux/compiler.h>
 #include <linux/uaccess.h>
@@ -1580,8 +1581,11 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	loff_t size = i_size_read(inode);
+
+	if (size <= 0)
+		return 0;
+	return (unsigned long)DIV_ROUND_UP_POW2(size, PAGE_SIZE);
 }
 
 /**
-- 
2.43.0

