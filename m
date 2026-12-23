Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066310;
	b=JNbMGMEycp2BXQKgx+FR3UjMB1wlHyylmXkxo+SrOjSXBsDFzYGVud3/qFraBxiQi6fo
	 jeP5AULBMZTe1sxy2OTjliC2mkimYcpH91v91NSxvgztd2/JKBOqxS8f+4skguTaWj6NZ
	 dMhbp515IEmb+SUrWd8Un18HVD1r4emp7NXGA2LqgUR6xav8H1zZZn0Xh8tG+e8VX1uK/
	 WYXSECVNIf5tFfx2Fq9s/JIb4XXVZaZHpn+Jo/28nYNqz7WIsjJc3q7JhSd/irncLOsdc
	 SWIXyJwMrjGhC0Hk2+0OwGQb8tiivZUrAludbDkno9XXr8sscNQP/e0JOMHnS9q2TLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
	b=t/DJuFXNtUSka3ONhNyEhqdZci+G2SRH6LbjAJ0nHvgh71Z7nwYADxVY9juJmEqoA2bB
	 j1JgDj4dgKCn8if9wVQ9ozPNLSenV86XcI7ipxXhDW7XUmPUY0fldKaxUPIVHJvpANWRN
	 fdWv2HXOYHXdKe+TdkKU4ZHhJ39QovvVqg6VIjXC1VlPE6PEBLV2XE48zIgBwHi5vNBKM
	 plRnE2WT5PK4QqlWL7oce63CXowJCBxaXy1cc3J/JC4T6cOk833g+Pjc122xk7Z9f0yMw
	 PAmn/0MYAJ4YdKd+I2BqitNnthDoXCHUv7ailUwFRWFYu/+iRsh1fQlQhWkOK6QxejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g72+FITX;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFACB606A686
	for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 22:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFACB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g72+FITX
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c71ef500aso183421585a.2
        for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 14:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066308; x=1798671108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
        b=g72+FITXV/tv6FqM4AmfOSdNY04Y3qAg1sJYmZAiM5DAHEBRFaG3PT0HHAp/MWQyUe
         KVY0tE/YZmoSwKaeEN/8cSq3J1uCohk8d1XBIGI5mf7Qh4N2Tbmt/wonz6yRIy8zaQdm
         X659PLCVugiYq40MMd5q+aVX7MxJUjaTWm1MXf2nZsFFaKrZd/1usccx1MC706vGgDEn
         R2XVdoVEhHjpxS5d0Hl0KFsNb4vzgXrGQTDzIhjgAQLkNA48gXOUmAWo/YJ1iyFdd2KL
         cSthUNExaUbpKjTy/mHlbHzEqvs6fZHfMo4HWu5eYsPP0CCyPkbyW6Osd3uliM4Yo6uX
         ETqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066308; x=1798671108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
        b=bKJ5OViloSrf8LQtGD5M+mXtgcxVDBTfJRMEprWR0n+8NfDGl430iJ2yYHqqY0n6+X
         ymO1iT9IBs3MutjkRXL9KO4aJC8XvtIsJTV0j+U2+90vjCGOdR/E/KybPtnoGdLwA2Fl
         Ld6XAhHVQhY13m7bghMPz8Rg6mqlj84pjrONtjmYagWp7ofSHMw7oqS9520kSYvkMW1p
         v75k7pNnzNlOYP0+gRoMA9QSWr5OQI7FC7CfQKSOOny9ZS1k62Db0B0QNDjCyWer3Oz3
         DRVrpDDJiQNxVGG209bmIIDfwQ/2jYuCEft71dR5QagXKWWvqNRgnTdC6YVzrNf5i9r7
         fM+Q==
X-Gm-Message-State: AB4q+uHto4kn2cgm+fdnvh6plQwImmKp9epn4VilJUSIu1sZVEo+lRxQ
	lMHriSRI3Ngtqt76bt4/+dAm3gnCiOHy++ZUpk/t+W3kyEP6jiUXh71N
X-Gm-Gg: AZFdTZdZ+ukXwCHh6l1m4nBueKJGpopR8v1uKvDg/QiM29iJQedBLZw9ADYJ+/Yc5Uk
	RimKZcmB3MsoLTwrPKsv8imHiMnIQdY5VxBvCf40Fvw2blg+BGqj8tUGcR9ha3IyWTJagBCOP1C
	BvNhBq40rrjmfylnzn/MuJ56WGlpJdK9bQfOExx0Y4xHePw4NB6dC9I2le+RlTiNz62VKQAKclJ
	wuBq/g2f9sCHI1g+XxQJ0m+2eRLly6PJZ59JNTK87oTj2d1aw8I0ElJroH9MsEkiGe+VUySO+Ou
	clowPdRilh/eRz5/nAeO/UWBY2qf7s92AM5nPPTaQ39MrsiIIGqG82FU5qXoEI5U/ywVanL4bUu
	GWC/OC27m01ybl+ZMC4YazCAWo/4PYlBVUq2e0YCN5C2SpB5TT1/KB2pmL4C6+KKXIIpwKzZwsO
	e9HyzGwLWxXioDmQ+20ZIshLTxT2pMx6flEsMbYQcwcqxYd6hNJ37bapywYJA/RSzTZQwhD5LGl
	X3YLQ06pt7qHz74rFqnojpP9endOkaR3kPAw2MYAVYRDn9HNUcBeVhs9GYhUpLZR8L+pTV+gFUA
	rxXA8lxnEZB+2lFDvdoazJeRb48+izHXcP389LhA4UDK0vi+u85/gbxjBm/QTR7gv4bsH45LboH
	PzGhNeshDuawOk0xgdiwBjIFmrw==
X-Received: by 2002:a05:620a:489a:b0:953:6409:3e0d with SMTP id af79cd13be357-9562d93af6bmr1297981185a.36.1798066308513;
        Wed, 23 Dec 2026 14:51:48 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm1108551885a.21.2026.12.23.14.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:47 -0800 (PST)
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
Subject: [PATCH v2 09/10] minix: reject directory growth beyond 32-bit size limit
Date: Thu, 24 Dec 2026 01:51:20 +0300
Message-ID: <20261223225121.304-10-ndokutovich@gmail.com>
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

Minix V1/V2/V3 inodes store i_size in a 32-bit field.  With the fixed
dir_pages(), minix_add_link() can grow a directory to 4 GiB on 32-bit
kernels (and already can on 64-bit kernels); the on-disk size then
truncates to zero, making the directory appear empty after eviction or
remount.  Refuse to append a chunk when it would make the directory size
exceed U32_MAX and return -ENOSPC, and check the actual end of the write
at got_it before modifying the folio.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/minix/dir.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/minix/dir.c b/fs/minix/dir.c
index ba0dd17ea8e7..0e5d97081ec8 100644
--- a/fs/minix/dir.c
+++ b/fs/minix/dir.c
@@ -251,6 +251,10 @@ int minix_add_link(struct dentry *dentry, struct inode *inode)
 				inumber = de->inode;
 			}
 			if (p == dir_end) {
+				if (dir->i_size > U32_MAX - sbi->s_dirsize) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				if (sbi->s_version == MINIX_V3)
 					de3->inode = 0;
@@ -272,6 +276,10 @@ int minix_add_link(struct dentry *dentry, struct inode *inode)
 
 got_it:
 	pos = folio_pos(folio) + offset_in_folio(folio, p);
+	if (pos > U32_MAX - sbi->s_dirsize) {
+		err = -ENOSPC;
+		goto out_unlock;
+	}
 	err = minix_prepare_chunk(folio, pos, sbi->s_dirsize);
 	if (err)
 		goto out_unlock;
-- 
2.43.0

