Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635158;
	b=4u/18M+8G3pcSr7pmR1MfLU/Oj1KpvEPz5eLordtBWgIgQ/VKNxvaf4mvB6KoWPaByAA
	 uFXGI4QKsnbZzFJvzD5ORBt/7aflnU69aD77jpP6E+HFtSQfETi+Hf3taTxDvNbUcP57e
	 F85WBPIep6mj4+qRIeg+DT6+c/veCB6daajnBzkYr3tLjSi5dnNUQZCVceTaVez7CXK2K
	 BR/ZUSD27YBpY7yWMdZSGmtzNdVLMcKN52JGTyA6AIvelFsZck8BeoZc9rvzx6+5iETQu
	 2MLup/t/h31dVY4Nqx7gLkUPHZuzRDLxaLfgVTP8IUseLLspmhXa1oYRydXCspxsicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=VAWYkFcsREjBwxDNETHJ4EPqJIufPX3I3xIxwdeXhaA=;
	b=wGK7M8DkTA13EnfTxYVSOZKAtdaG8xtokJhzD4XEWRHB+h/KDcOdDQb8ZNsU9Pf6x3IH
	 zmH20x5SUO2DQOXZYyswzxlNCzKGOaB1VMjSbsU1GucaY0CJMTluthfwVNHemCdiBuJeb
	 WuPhpQ+4JqziTBcsopLTj4kbM5Ud7BdI3rC+F6cY3u/LgJtQE3E/1wo2ietStwCe18pJ5
	 XplQI3/3P7x0BmWKvi/cAdJWw0wUM5AcwfznXea5rQjxA/O/sIcuk6V5hXAZMwNTXiAHH
	 kmGxRps98+DcUoYi2/hO12p/hVEkMRF7VCiGLAMEPY7MIWsQcE2FcEiNG4MX6eWWyMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Pn/KvAsU";
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642B3606A68E
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 23:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 642B3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Pn/KvAsU
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db23d8892so2135080d50.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 15:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797635156; x=1798239956; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VAWYkFcsREjBwxDNETHJ4EPqJIufPX3I3xIxwdeXhaA=;
        b=Pn/KvAsUy6zFHVZhVHUatpFJ9GUgYAdsE4haYyM+scCZyx2isWuAYDfDpQCy/VeVwv
         R8TMqwRj/fEZBOBxHywKyStBofMBBhJ4vU78mWt/dxLa5ZxcQWVw7ygmJaQaslYL9kWW
         sR6yCMcLxgksXpzUQU+rdr88CrhTXVUOuo8dET8B0gUPauvQUctnUDVe0dlP7bvJJ0iN
         +fzIvoqETgYK9CTqmS5HiUPIx13tjzIrw2LI1gxldKLgeC6s2Om7DOg6KOgkqk45GNir
         cvbYAFQ9goTic4JolRa2w2qov2VA7lnN6/eMpKYw1RrVzGqizRwU1gjLD+6tZtbX78TR
         7K2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635156; x=1798239956;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VAWYkFcsREjBwxDNETHJ4EPqJIufPX3I3xIxwdeXhaA=;
        b=0FyDZZ5TWCoT3jq/HK11NVVkzHEvcm75HgyRShGT3ZSHe6cQ97hQGmVNwjOfD+Ql5F
         1DZ1c0tHzaaJk1lgRHSGFVFVX8Hbjek6ZpUCotOe6lfzjCDEm6S4SKcilz9VLmkgtkmR
         fXD9CZFQe4VgrHkQ3xSOSb0k2sm+jnK2PJPtM2UcjSRv/8uH7o+ZerM5f5PdJ3mxeBCK
         QCcusEHTlwPnrftpdU2oNGcQnlezrOU97Xi8X1hgZtvJZQr62A1xyUBArWcWHR7v1l45
         mJ/Hi5NMclcVY1BE6tEPwwDc+hwmkLV/VIvIKDE9zonS73p9+MvbHN0lEdB+7vJ79N2q
         8ZTw==
X-Forwarded-Encrypted: i=1; AL+hErHOk1wObnojyz204ShBoCt70J07WL3LCEt1NqE5Ct4/LRdSdIDgtpWNlLtadS6jCwf/1+cZlaiEU6MJuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHw5DN+H7CCpQnlMzDBh4rF//gbxyLXFrO9eRof4nrnFZuTmTf/
	uSU7KgelTiwxr7m2WMfmtN/mE+N3cVVqRYuhTFRdNTuSONdji9nNwO89fTSpOcCz348=
X-Gm-Gg: AZFdTZdyt7uxHsibujVHcEpg0YGWpyrmm0+I6IElrR6afwxEpVF8xZiuTLcWbpkndFl
	F7Qp6HXmxMagCX0obHcc6LI75xqlvn29TJqUDc2RCrE6pfRkWNMkvRHNPTYBTfBETfh57PLD1zQ
	+JgJbbWPSkC6FmQ6S8PzrifBWV8WdMrqcPlqmp+8aQrSAY0ya+M1Chiipo7tCTsv3HI2Edg8DRp
	HG6f3GII5Xz4XRnTokQInUhcoxfKyFNi9ovJH0893vv4rxEAQdVrpyI7fQG+sA/O14IQIGMBwr3
	pXcS5LqZz0wDpB+U53H8bL8RAOgfZtjjiKzU4o44gVYdDWUpGSz/+jG4AyB/gpA0YjJxu9/4H8q
	ogmgNa/CgyUyE9USXstw5NPg3ABszyK/i4Joh4jQx9HhrRP4Sl9ePbBqLCT5z8+AL55WgayelxI
	Pat6My/59PsEgMyQ74KLTfxq/hqjM5DEC1GR+6+ZPUs7WnhvzRiuydNnkyqfA2DtGDmbkBLivqY
	CB7a5ecaEW/XPP3kPZ1pedClvyV8+BV123OF68i0EgwMCXFZNjSfu5ttoI9PJOSypwisrfvpyRu
	fdgLuGZSuH/FUfwUhpKUPgK6uMJoZR/FOwnwwQxiLTQntf9PY37Mv4pZpUbfUaCgZz/oxOptTRG
	y3MR4m/AkDuBvwXCQ2QRyInOVs39D2V8TfUfLazStLrhdei2Qo3HrDZwHwvdNq7M/+GcYyn9/jX
	JYPa8YT9v6nsf9OcdpztaM7tf4uhoxC3uD49M=
X-Received: by 2002:a05:690e:b8c:b0:67d:beb0:e478 with SMTP id 956f58d0204a3-680cf54c861mr1966596d50.13.1797635156394;
        Fri, 18 Dec 2026 15:05:56 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095382a78sm4878594d50.11.2026.12.18.15.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:55 -0800 (PST)
Message-ID: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
Subject: Re: [PATCH 06/11] hfs: report the direct I/O alignment
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Chung-Wei Lan <zwwe1f@gmail.com>, Christian Brauner
 <brauner@kernel.org>,  Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara
 <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, David
 Sterba <dsterba@suse.com>, Namjae Jeon <linkinjeon@kernel.org>, Sungjong
 Seo	 <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, OGAWA
 Hirofumi	 <hirofumi@mail.parknet.co.jp>, John Paul Adrian Glaubitz	
 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, Dave
 Kleikamp	 <shaggy@kernel.org>, Ryusuke Konishi <konishi.ryusuke@gmail.com>,
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 linux-fsdevel@vger.kernel.org, 	exfat@lists.linux.dev,
 linux-ext4@vger.kernel.org, 	jfs-discussion@lists.sourceforge.net,
 linux-nilfs@vger.kernel.org, 	ntfs3@lists.linux.dev,
 linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 15:05:53 -0800
In-Reply-To: <20261218101202.241119-7-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
	 <20261218101202.241119-7-zwwe1f@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-18 at 18:11 +0800, Chung-Wei Lan wrote:
> hfs does direct I/O with __blockdev_direct_IO() to the block device
> it
> is mounted on.=C2=A0 Add a ->getattr for regular files that reports the
> alignment that needs with generic_fill_statx_dioalign(): the logical
> block size of the device, for memory and for file offsets.

The values are right. hfs_direct_IO() calls blockdev_direct_IO(), which
needs file offsets and memory aligned to the logical block size of the
device. The helper sees ->direct_IO and reports this size for both.

I have a series that converts HFS file I/O to iomap. It removes
->direct_IO from hfs_aops and does direct reads and writes with
iomap_dio_rw(). The helper then reports the DMA alignment of the device
for memory, which is what iomap checks, so this patch keeps working
without any change. A misaligned direct write fails with -EINVAL in
iomap before HFS can fall back to a buffered write, so the alignment
reported for writes is a real requirement there too. The series moves
hfs_file_operations to fs/hfs/file.c. Sop, I will need to align this if
your series goes first upstream.

Have you tested your patch? Have you run the xfstests?

>=20
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
> ---
> =C2=A0fs/hfs/inode.c | 12 ++++++++++++
> =C2=A01 file changed, 12 insertions(+)
>=20
> diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
> index 40c169d67664..8e3ad35cafe7 100644
> --- a/fs/hfs/inode.c
> +++ b/fs/hfs/inode.c
> @@ -744,9 +744,21 @@ static const struct file_operations
> hfs_file_operations =3D {
> =C2=A0	.release	=3D hfs_file_release,
> =C2=A0};
> =C2=A0
> +static int hfs_getattr(const struct mnt_idmap *idmap, const struct
> path *path,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct kstat *stat, u32 request_m=
ask,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int query_flags)
> +{
> +	struct inode *inode =3D d_inode(path->dentry);
> +
> +	generic_fillattr(idmap, request_mask, inode, stat);
> +	generic_fill_statx_dioalign(inode, stat, request_mask);
> +	return 0;
> +}
> +
> =C2=A0static const struct inode_operations hfs_file_inode_operations =3D =
{
> =C2=A0	.lookup		=3D hfs_file_lookup,
> =C2=A0	.setattr	=3D hfs_inode_setattr,
> +	.getattr	=3D hfs_getattr,
> =C2=A0	.listxattr	=3D generic_listxattr,
> =C2=A0	.fileattr_get	=3D hfs_fileattr_get,
> =C2=A0};

Looks good.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
