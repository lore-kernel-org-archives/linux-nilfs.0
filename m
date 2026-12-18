Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588964;
	b=nE30+TyjO6V6wY77Iv+6FzjFNZ1hEqRoVkdIg9TJpf9oyZhbC7b289pUKiTl0KjFGE2R
	 GRvnyarxDRgEyJRx5S06us8x+/AtqAspRX0yuerxBrtw1YB7U1Gkm/5ZA3H3AuGmDPq8G
	 GvqhwSLMdGSvceGhxn48mNWnmRsJF+lwWbdaI8z/IVasPsVpM4Ir3DMeKCJKgSeODs5FK
	 SbtsCINhUtG3TbX44h2g6WCcLsDyTVPgRhKwsK9yKKREOqItX8va1HHQ1qmGPDZztYJeF
	 4pW9X9PS2z3yrW8dytma9CD9mwY9qm4b2KgbK1z+vh3cOf44L73PxTkCEvPlBD3EYNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
	b=UVibTjMFWugPjad2Dc7sTCGFfIlU9MqsJqBKBgafBOuSXvWKr6iJfJwWitunWN7kPLBH
	 RVCoq27UbqkSHAyfFa+XtzU2Sda16wxroKwAy/IqnXU3wOiwlNMjkIfsL1m3bQ+Suvk1I
	 G6RJ16gK0ZvijzpLO/9DcipR3Pg+Na4M+5SIdwHUv4zLuxwzJisxs9Sfj3+gtL69belQz
	 8F+OgkHk1G5k9m/pz/m1XTpIxISt8iVla11cphIfVVDkJqON76rnY0Q831RB8R2B5Tr5L
	 jwfn89snk7Fj7HxgoJHF7lJIn/BT2KTkejjb4WBkscRLeKiNyjnpujWdLUQlKkZYFjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wjwxoyft;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE55606A336
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE55606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wjwxoyft
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f45de3b78eso3718665ad.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588963; x=1798193763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=Wjwxoyft3+MIXFjFEL3xJNLQZbBSWh11445ZnqdfBVIuetOVRignIPrvMGTFhsEAa/
         x6j/LjevDIPyCL8Ciex+DyMjCrActfdEvUWiQhBX/QvhmuLt6qNJc8umVF9gc2YtLzgh
         jKFnLrVGD/3mPF4FfPb1syZpB32O8yYgaGkYCbVT8b+wJuSXZisNo2hDk3LvGkDn+CCC
         Ohzw8r3xm0L4MS62aEz+9QzMYJt3G0fgUK/57HiF9x10PTxsl9GkeTkE4eyRMqLu+QoQ
         0BnHVzyZvN6B9rEeAHNi9CMgXPY/x+YPDPwWGYgjnn4dmMog5xuTkxmvcThD9M6QiFAv
         qiFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588963; x=1798193763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=A9AhsCCMDkAKj0a8sqRvTxTGdEmOSx1q2J9Aon4PhGm3WdFJSziyzl/ggdyKnqSjN1
         8AZYpGBXSEEKQNl7K3u2/35IluQGlDv7SSoVuBREltawoFff5tVOPfUhg0uopDzRkm3k
         LgVD6nd4RjcGUiS5hh8mbUzjni4io5iNZaRpzuVbLc5VnYB70gg0/kVRKAWv/3RICezS
         TNtD9C0G1XTlwyvEhwmgEpDVjumQYJBJIglEltmeZ6mBFsDrNeT2syxfjQZnhROY6Ru2
         rIcbjrbU7eFUx9/HU1sN+2bo5rvVddKCgqtGuOjmdhZyv6qwkn2GR9cklg/0pE2PI343
         DqeQ==
X-Forwarded-Encrypted: i=1; AL+hErHPgDlxRC2hguiSyEELueqQxhWKPu+f3dzmszEezX2v3cfvsGFNkPaAl3oXjcfPV5kv6Pk3V0Kir8eyeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG747BKVcf+VEx7iCL1aqwNm3lqbNSydDdC1rMZH/pVAoWp0AId
	lMWJQXj3l4XVZsomBZcyYcjpONu7QSuDsPRFqaCQsan8dZgzcUemrcLJ
X-Gm-Gg: AZFdTZfW4wdUzfvcrPCMBK5l8ZZS2XxdSmYuGsDrzIElU3UVALBR0mbDo3yqIvNWW/0
	dqfsqdJP/b6hgLpNZEgR46PACxK8zoNbZR3Gpel992/t6xo9vXd++ukuHFH9ggoYI/Eiku8ef5y
	dEHpqZPuEUMEd/UGrW+COtfbQI0433k5456gbQs3FjC9Aq4B2kkda9E871SKQFp5Vq+sMRGkWRM
	iJUPy5xePqCOFpmCtZhLUeaMKndSS0kqSO9bLhXpHdI9uZNOAVwTLPeA1f8Y+4tkjlKRPxm9Pum
	OHte8FJ4BPbv0HS4OyTp+gkpAf8Sh4VxeKN9btrsTFn5EXX6bl1x8MsL/vbuzk7WiLKP1iFh4gb
	ZlWkniGdfP2N/LlaI3EyUgskt3RTzWg3tImW6BBgOZlhtj0Gm7VbGs0KXcKim3iPw65xImDQP17
	gr3I4ID+ockYLKQyjUa4XLNg/ET2amDQZySltYDNUklkwjjmupAgtSW8yWipVWy9WlHl46aIfs8
	dRVaM7rLUae/lVzdTKVPRpord8FO5/lrocvRRqXMbkL4KXHXXMrO4IGEV3wZKaMRrAcFGlm2rdO
	UEkfBHSbtKWgOFpEu3k2arJZkeUUK/TaPUCGXiBJkjXyBn2Y/33vRi4AiH2E99gQV5d3O6ETmoe
	BUTljbBsddFW9mgrqWWREET4YgxaXOAqescF7
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr6806287a91.2.1797588962879;
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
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
Subject: [PATCH 03/11] exfat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:54 +0800
Message-ID: <20261218101202.241119-4-zwwe1f@gmail.com>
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

exfat does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/exfat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 435bbef288b8..cc6baba4fc2f 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -388,6 +388,7 @@ int exfat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->btime.tv_sec = ei->i_crtime.tv_sec;
 	stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	stat->blksize = EXFAT_SB(inode->i_sb)->cluster_size;
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

