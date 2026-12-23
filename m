Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066301;
	b=o3xbKdDmp+LjgmOAzDUNck0UfwfX/k98f1xFskzpq3uHZApCzB/pomDS3qUfZnBiWmyv
	 wXoOFP/9HK1F7aPkIpsaJABJ/YcCcm5mt1rU+bn8qZfrCFCEegvcaxRJfJQ9EC1OrwKjp
	 8HBFkeARNu8gNFalN3cK1sJr5GcVQpVieh/T1GY9yYTBocioD5Nq+KXymaDlQhOIJoEBD
	 Eome9CkC9Rd6oGWVmnVHpKcRslfp/yurezsTr4MWfdGy9YVSr9rHDfmzpdwwsUgHcLmz9
	 Qe8CDJ1f1RLz/WeJsT5lXwp7/CkIgjEanwADCgcwnb7g2StQuUUEbGx0xwhfP/y9jJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
	b=rNtApmqbr/D3HzSadhLgm85odZ59PHWjd6o5Y/Hn4ilDKmV+vRaruITtlb8IaPJBAdkB
	 ydqztE9w3lspV2qywfNkwr94eFOdbGSepU/AFf/guR5XuDPZydj8gK6ZgePG7XgPgF2ig
	 XzLqPVMiSJLjGiwA77VkaX1+47DntpRKM4tK85jPlGsh9W/PFZpe4UDrwybgwjhiKioWA
	 GGiphJOLC+sW+VpMRcpsk81WievboHfm0Yftfu53e07n1Ayh+VqgKD/U90J3oOKozEsP0
	 UW9FbtzCfLjNEUQCkQhT4q0XO6hougSzv3rP5MghHAryj0XBcBB5lbrDxXoz7d+RtaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGncg2Gs;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD77C606A69D
	for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 22:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD77C606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGncg2Gs
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56074c14164so23414761cf.0
        for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 14:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066300; x=1798671100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
        b=CGncg2GsJT4wE+JZ87hHxf6TYm8KlwQO2GXs6HIj1hUFuwuDZPIrrCID6r0CgRB3pK
         3+KZBU6Yx2xoaHEr0J90AFUBTNtrXKe2w+swS1m7IcgCpLmgU/G3EIJq6sEGVAFzMvNW
         5A+tIDBGJVTmP6gxzVZb3RDArplj2nqW7IqISgBA5dJ/nC1KiiLi93gXl9JfNs+Jb9Mz
         AekLRhPBYQPY8RRsn03iwq1ZR9soWZJOAuBYOYpU3ePgwoz5k767lOwZjXHV1GLg4WWm
         nvUaQxTfTEF/1NhFbUO8Vk5Z5eyM/PGGy0yfp/DUmvZa7WPqc/sFR2ccTXh343k19T7C
         gGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066300; x=1798671100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
        b=gAQE18UNG/exnetgjZ/TFW6lgAsQVVbw2i/2xES2OK/AuB7nInbUeE7ZU6QPiMFamH
         gTafyW7ymgm9lM7ZenCflxrYZxXGpgLmins4SNe9E8UKgo/uZNMIdPFuZz0AkjmEqOUy
         qBWsffTsfkkyK5i6/CZQkT3oUQX9SE0EhWbj6HxdZePHj5qRiZzC3ff95MQkxutcFhUg
         yhZENukiH0gHa5t8kj/Gk417KyxZpOnBjYBcbMDdQmKOvXlUVVqvx2rSZXeVjNWTDKnU
         66xxcqPsDw69EYq8LVFrh66eCOygyB6x07mO5oeyBbCAszpiuIzN+/HYaXLwa5Goa3cN
         rnvw==
X-Gm-Message-State: AB4q+uHEWw3LgWKi9vzc2TfAbQZuBah6Wcvk9HkYnaW33VEqdWvdRL/l
	AVgqbH/ZSRDXqELHi0I82q3PX6JshQkRZ8R/zTXpdjCLPEMD5jRpargY
X-Gm-Gg: AZFdTZdxg/CYez6ZWkPV7MxjAyW9c7BgieJFQIFODLD2VAkQ1FM3JqaPEhsF4pFmJ5Z
	V7zSTdWLHTGwMBwaoKT1notVXwp8n1eZaWRXv38eIKumaZkxfoHb8OUCYWbdpQTyIFXC0Kcl3cw
	Y6mI+a5vo6kUr/6fVFoie4AU+hZ+0Q9JpADq4pcwI0q/9tj3SXaT8Sz0x9CgAjpnT06m0sHYLYN
	ncbKsae8Veb2D/2l3uSTqpd30MFScxGz+7OLAEkfOgTPmKEFubWvitl8WKaSQvJjIiV+Ws6vcwC
	/OVoTq9zz+OCCPKW8JxhgRcUUlGti/bWzYluGHnBdNGH7++7esBkqMX9jxXA1HJZF/R7hm1u5vp
	Pgy24CEodV7EPtzqogxpNc4PWEhv4Py2T7470dBYHRfgcCUqumxyTOgwSTCqikUibQV3Pnm6nx5
	4Be99LaRGtORCTzbLFMaVCf9Mmwytxv5MzEw6pkR8n3kCtsDZOmu8HVCP6FS5x+/YezpXYJ07dR
	nkzq35lyNlMhODDgDqOrlyh7MyriNOwvVUsolvMALgLqyJ/FaAkQW/BV6hg8C5URfuEPQEaLd/Y
	qu6m7/nlKoDznxngoDt1nQMdtOxwhIxwBgg3/3+2Y2GJpUbUV7kp/3buUTeQZIBOVJXLIXPbdZa
	sRBahk1l/CzkfA/WKiX1CYbQW7Q==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr121278111cf.71.1798066299856;
        Wed, 23 Dec 2026 14:51:39 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm120413896d6.27.2026.12.23.14.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:39 -0800 (PST)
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
Subject: [PATCH v2 06/10] ext2: reject directory growth beyond 32-bit size limit
Date: Thu, 24 Dec 2026 01:51:17 +0300
Message-ID: <20261223225121.304-7-ndokutovich@gmail.com>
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
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index de6d95d8113e..55fc953782e8 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -556,6 +556,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > U32_MAX - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

