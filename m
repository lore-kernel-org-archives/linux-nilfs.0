Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066295;
	b=VUTcI5geAx3EEuGRTtybdisYdVDqgCqydik26ZKwrVZ73Hl3snuByX9/egg7F99GxABx
	 7/RYpAuZePZPD/N28L1rSMFpNphssSk2NgDxBbY8xrcunYmKAZ1NIv9dITt4ilJxkPgBB
	 xQkasvL9+SeYQ0qFNUbsTrD/wHf3rvwOJd9PeSJhY3HOVJRMNm/PjXsW7vMSBQf1xZcj2
	 jn5Olryduue/MbFVaUk+mgGqnhvO4Z4in8S7LmZNj58GuI+YnHmawwqYUaXLFEP+AC3e2
	 CVWRi6GHWV4w27TqoBIB7z0Flcwi3Pta5cNLncMKFNvfnxgrFIldq8Z5MILdAtGLkEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
	b=gK9v6+8cSynhWaE8qNJe9KZxhNLtb6BnYmLjlvCzA2TyDxWKzN9zvoo/jQ94Iyx0NEFE
	 yKbbmQLBX5/2Fz2nWJeGApHNus/0RoW58Lxg8958605hD75mt/9Eh+kRJFvjEvZBngI5Y
	 5Ej8k0YbIuVg22OiFD5jEovfnSSsow+LRBayN0RW9KLdvgmrtynEJUfDf9Ov+JS/rrK3d
	 89ZfF5cbO8IihntRBpt9F4WQ9PnimkC+7MBgIfdio3eLUlRyl/Ljn6pIVRlG8kYruzsjG
	 KmrTsPqJsYLC0NlnCRDffPv7H6dC2qMjf6dZCBvxo0IIIMCADXx04rWPSI11/WKwvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exkkeLWu;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81960606A68D
	for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 22:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81960606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exkkeLWu
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b0361b7cfso212413285a.3
        for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 14:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066294; x=1798671094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
        b=exkkeLWuQkle9E+uUSiWUiDL5Jdbg1iM1nAYwp8jrXwNRpdcNOs2rgVCqp8BKikT6U
         hn80t+vdTyni29fo/Za39Psnj9X39lqLbxcuXpFXRfv6UENL4+Nv8CAHD8KIgtKVUgfT
         FXJRma3C9fCrZlEEw8r7NpWFKtiHRaKnecieMprX7Qsaq92dWVqwUln2kn+EMRwpgKoL
         g6SQeLfmXGUhI17l1eJA9tEiYyc6tbQoq6UCWJagDbS0Bo02DeZNAwD8vwwFCnT+JfR3
         EfQVn/vY2xFYaKtUMRGUkO/NqpG88bVQjEW3sw9krP3DduWZ5nrAJerza8JoVjXUvs8E
         Fhrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066294; x=1798671094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
        b=hE62zXYVxoffDdnyNWfujORoyW0GQ1u4MSLHl92hvGAVVcoM6vBBlSnFcSDkzQniEg
         McmqrEvt/sN5RbL9KSv/XSmPbqTw56gV9u78C6bW509duTeW4A6LxmXnynm+tMij0xD5
         rcrkTx0n9vw0RLWRWiibUKQk3FURct4dwzs56sDsKkJW87IDCH3UCr3Z8aTgpd9dLmLm
         fj+J2l9TBnVe629bZobt42kMqAA+x5+xjQmtMcyWZmHXsN3R0tKWPMo8Rz53TO6GW6GK
         sQAzEcTjaBiwlernFr1RxenhZQ3sGGKI4zAkLeVs9MXhoHlP4J8BY1EqnGIws6KKQ1Rr
         l/wg==
X-Gm-Message-State: AB4q+uEKyAcat6gx0CYqytVx9An8QfIDvkGQBafp78c2efdxzp1zM+0S
	/ZgYvAqlpAhVEcezQkHd+AFuGdnr7d2yLdyYH2cVKuijrKxnalPJGEVh
X-Gm-Gg: AZFdTZfSO9x3PVVjzSh0iHUwE+5/aCnnSuRPHemo6K5fhMbSKbIpPi+FlZ5ELrrAaEp
	la/3y8cTqS7VHuKOKkozRPQEnIB2dL0hUJFln9qEVgzWEBbI9kN+ojMi/sLELk2+vz9AkE09Pwl
	gTvtaeckucoSJQtu2gftgGoBfoOn+ThyEHhGYhzYoyGrM56KZWojvFn/o2CnTSTnoMkqeIPaDKd
	HNTHsqTfF8CftN11BQR6Hb6v1AXJcWcgwA+FhnE7F4ivUFeE05XrHJ7tt84Neffe6CJN89kEOji
	MwfsOOIK6qrTzBTiRVPB003yoquUCQiRtNvdT5hE9YDxIfJifGG0QeZk0Osnm7dTBFIQWN2Z1aT
	6ZV13VuMGB2CHscETuW5oGNf460EaaQcUoMZiaegpKgmPqgG2Sp8S0jnTR9rkYfP5GqVq/Vj10f
	FYVQdVCMCGit7AlnC4WMKl4WAzGZoXAK/HDc1XspZD2STsF79DUfm/UiBntDVhG1ysmY3iD2GgD
	Gz90DWY6NoZ6c7Zi/yK0P0VL1R42rVM5dAuQ/2Rj7A0lKg/p6IyRF0ifvnx63L2zpdjRyMYuuZO
	1DCnSGjlyfi5KogtEWefSPsJMi5SK4W1CvKMMdLoPpDw7WrLt/QIbDMpmKhZKqEEA44W49B0qpG
	d5iYYvxaPd5/gQDawooyNpLwq5Q==
X-Received: by 2002:a05:620a:31a2:b0:955:7112:6f6 with SMTP id af79cd13be357-9562c0009e5mr1273884985a.81.1798066294446;
        Wed, 23 Dec 2026 14:51:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924842dca1dsm97576986d6.29.2026.12.23.14.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:34 -0800 (PST)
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
Subject: [PATCH v2 04/10] nilfs2: reject directory growth beyond max file size
Date: Thu, 24 Dec 2026 01:51:15 +0300
Message-ID: <20261223225121.304-5-ndokutovich@gmail.com>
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

nilfs_add_link() appends a new chunk at dir_end without checking
s_maxbytes.  With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-bit
kernels dir_pages() returns ULONG_MAX, so the "for (n = 0; n <= npages;
n++)" loop can reach the page at EOF (n == npages) and append a chunk
there.  That extends i_size past the limit; on the next call dir_pages()
wraps to 0, so the grown directory is treated as empty.

Refuse to append a chunk when it would make the directory exceed
s_maxbytes and return -ENOSPC.

Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 30e2ffc13a33..cfb51aeed3e4 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

