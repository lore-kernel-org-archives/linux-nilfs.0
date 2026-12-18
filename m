Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617401;
	b=CdQTevv76xQ6JpJUDZGBpRKkv+7ZKt80LP0qX/iaeH6iY22X0u13Zk29GXnDrRDsHIW6
	 vDryV7icbL2wHq0v9Q+5Z4P6nRShUPdPZ+aaiS5lQa2njkjWJwzjqFkzpSay3RYOlm72X
	 O9VS8LKU/etg2+M5QeR2b4CQ2NTG4yQ2ZtgZXRaFLGAVLXApc7ir6G6Xqfvoda3yV1GNt
	 cdly9av9OyiAM+vm1Q6Qg6GYqFouOddbOX8Lte63G5BFHDzQM3lAfrUhOSpsiLHSO87u2
	 jodDBRRX/10qJ5CuF+Rk8KYUF5vp0TNdtHXhAzLtjBwD9SPw1J4Dae2v97Dgm0lLzzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
	b=ofZO5u5DSG3ZPm8lmHftOpOalYhJR2oeJ8SJcW/nWSorijOoCRwHNyOBjgXttFDK84/G
	 UXINcyAdQTei4+McAPzZInQF48XB2k/Y5fcuGWZrhFISW/s9gu/alhsLImesMIDpOkgqk
	 j/hY7Zk87MtyZTdxhDiNEJEulev+XMueIbAKcj8RcZ8iyRf5PXMoTaus03HhQuOiaPMQb
	 9c7B7rL5HtjTi8B74zISZUzrMY0YLmzlDYSF0JlyEtIk943E0Q33hvPvtZManNBotBU3g
	 nyDnHOipbkpYd+3E5v1Yq6rOckKF3SDCVaRERF9/0YmS6Mry8K7LXWGHcNjT3RXMX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RI3jzmmU;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578CD606A32E
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 18:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578CD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RI3jzmmU
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56030093250so32462741cf.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617399; x=1798222199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=RI3jzmmUeUntTHOlIupEU2+P1+oh1CsgpkF4hWX0DYgGKJu4fExT/v+KZlx7RFN8Nj
         jYvGCUi3Ni9n5cQgQ38ph0jvFfjfCIpCXISDhRNhI15mQR0G9RrrsXZCJsmKn+jM9SLE
         1Px1IUroMQt2FDT3ejqV3pjIiPp2txrANNnSV8goEVBZIklX40vKrIdn3G/NqZ7E45GT
         gCdQGmFOWyD2YwisIiHQPSbtnfvULyZtGwInRqiqRXnePPxjFR7qYIIEBvtslnzvBDPr
         dQRuqnQqHLnhl3+t3RK1vSVBf5ljXoucT/j65r0rY5/6JHE+VA9Oe5ZJoCabo7PoPHSM
         dG2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617399; x=1798222199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=yMAgGe984T+tPfGiAbrGGbLHobPawRIf6pLc11QSerNaaUSm+9dBe9dGzvCJGsTMlQ
         GLEBZYVkdjbEIcfJlL06XPt7FawIGGXbvxnRh0JJhegrs79m1mT6BlDlCCY/eaTjr/T9
         TBF7CfPJdDd1PxYN/aFp2SLguTix5Jjf0z4f8cBSxeJkNnPfyiCiCYIt4BUyYj8wCWEq
         yt3NUajDy8mBd2eG63E7wM01JUjw5uVBBcS7CWTmdWyK85nWNjTacL8jiqLAlv+w3a+B
         lWePezAhSIBW6kf59n0mO87iGh9gSfEblqYOAHAXZQVo+y8fLqR7ibNrOsj/kKkgRw4f
         vViw==
X-Gm-Message-State: AB4q+uG0AJUbkOILdtJuo52emnMZCmtaugbxH8abPgkhJ7ALwgwRJVop
	yWfJ6SZ+8n/9Y8QyA8dJfYm6dbgO1eIJKALBRuSxY0/kSVMyenBbEjGP
X-Gm-Gg: AZFdTZe5cIwXc+HNLCv9eJfHR/l4rn0J+MU2nZ7GeigNdNJGS6ANWmhyZX3/+esgO0X
	JYZFrNlUWic4nCZW9RQEv62y4spYovcKDmwm55PA3OpVtzaHZrNNSde+vxg72IXb4gRAZw3mFaK
	Z38GtnisRQO6zIvZ6LJnUwMy7XAvEm9DtKUqyxbL0IYLdbIzaQ9A7tMSmmfJheTv4Xv25amjVh7
	KpInmXJ1OePzKm657FAuaxzXAL61gyRqCVfvEQhm46lO69DhdGUHpA+jFOsmrHh0sH+eF/hyHsN
	fgh0Z+VvN4bsrJq3ZR1W1DVJHjNBSFb1bgH3k1Ub4gsWs/09WdhLboNGJ6tK6dDWpsNGVALZsBR
	tov5dTZ98BFlXh1ywxIRntLA/tZdjFoWf8Yv8r2pvvua/982ykxI7QAWxtUJKw0ozLgVQSl6Ijn
	nfrZW7hjJj/gfbrvR9Pp+tRhbGnTK+e3ZzoAW1rcz08SC1BLTC7WtsV5E5a05S5jhbI4OFo7+DR
	1R+xdXcrRSSGMrrbNuy8A6R6dfaH1JKO9J0OGjLygdjKejZUCBro3YInxaclgw1FfIWn0bl5yxw
	G1o5QJyT/Gr7rJyUISKaxOv69mgDx17+YbLgHo71B07qsliWVobUyovHHIG7wzL0/U07r5CEUtG
	DHVJF8NwF5cNG8yYFNttiBlE7Iw==
X-Received: by 2002:ac8:5e4d:0:b0:55d:876:8691 with SMTP id d75a77b69052e-56050865ec4mr121394021cf.4.1797617399232;
        Fri, 18 Dec 2026 10:09:59 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm74671441cf.19.2026.12.18.10.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:58 -0800 (PST)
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
Subject: [PATCH 3/6] ext2: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:43 +0300
Message-ID: <20261218180946.77-4-ndokutovich@gmail.com>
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

ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
(n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
page indices at or above 2^(32 - PAGE_SHIFT).

Use loff_t for the last-byte calculation with a 64-bit page offset and
use folio_pos(folio) + offset for the readdir position.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83..7bb97035a895 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
 static unsigned
 ext2_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	unsigned last_byte = inode->i_size;
+	loff_t last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -289,7 +291,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0

