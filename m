Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658672;
	b=HTKMGw3YJlHiqI3g6bYkPwRFZMz95Ad1T2IXXk6BsZIANYHpfBvDbpauG4DuEv2zkjAt
	 XGlKz7XUc8i12o6u6gUd5nbCmM85G1a+JgbKEiZxEJ1R7yc0zHG9oIbePeTkGUWBPCWnT
	 Eqrhw5e3EGao8qX/4VTh7AyB56kBSR+gCrymyhl1ZCmPH82mZsONulHUTis2grZm+MDxR
	 aIVMehQKXocJ36m7Id2CRLyGJljelVTxfUef/xawX4XVkMoNLEQq0a9tExnfDjGOVhE0i
	 u+Y7+r/iQ1fjrjOQTC8963NMYlvH8nXwXVYZGJXD0cCI9JBxBTtRo4Zs0Y/y7DRnIQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658672;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/sQltl1zQXOg7P/ssQ68EiwL7gRpu7YSIJC96LJbJK0=;
	b=pgXwbTcjgAdkdrlQhP/tY46Uk7xKpQKuVlrFtvHEirpysthF9IbbZBGG6CvgsdPRf8iY
	 PltCC0uMtIVYUH8ARhXmULVU6BF+FTrM62IXQMuCwUK3tlRvhIFHLAgXDhAgGw351FEJz
	 lS6NqM/XA1jG6CqUJsvxD9Z1rs1Kde5oNfixFX+TkKvbn97ySL4aMQHKkF02ncMqWdhO5
	 U/okBwV/LAkP3oJ2mkEwo45oDmBZYyg6R4it8ESSN2HZ1nKxqeJZ4aqHjO8itVJM+iPqQ
	 Zl3i+lzP0UJH0DKHC+klsNlnL6qn4iVVXuGMUEb2m3NCqB8EDfADheoXL5Ncrvi1bSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=BZ3RU6vg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.75
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazolkn19012075.outbound.protection.outlook.com [52.103.11.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBCE606A324;
	Mon,  7 Dec 2026 15:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBCE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=BZ3RU6vg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wkFi5zGNOYhxo+6xqgq0/p2LRa9DtGXKHwwSNSI0Dfz7LiKl+BPH9pQF8cFUCkL4xyr7lJjlGqB/S6hU9fPp4RHxYMF33AIeFATSDRRATjD/63g+XQuTWUtJbGgVsGRLWkrmcwwzSWRfULHr5bFV+IxtX1UP9VAnHQi5QX5zlDryovVAtfeypZr46xnplhOm3h3nbkWwNEUhfzIuuMOM63r6vWrpxRzBb8ppoR1QXis6EhTbL/fCjz53kY4VJ0XmEdQuuoLarrZCRe2bZ+qfkleXJUj0qn7B9Z7ztPt9wQfb7BHI1/DKiQDJkM6oKZqQsnIqsuk4JKFG7pBwfU1Asw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=/sQltl1zQXOg7P/ssQ68EiwL7gRpu7YSIJC96LJbJK0=;
 b=r0KyCaz7AJZhIfgwQm0NfLsNu5SN8LWnwCuNXaWHL0JuKJ+r2gEQdSVUZqQ5MiOZ0DwrbhYFPXivc9juyIuzQUiUwoQgAS2w3bEkUjt6Ep4QiE57h2Iy8SQgsWkHTrLa89oCdZ04oNY70RgjR8ZiE1FFAjZQdG0h/bhxVMenTUFbp+qsdpT8Fq5xj+toYH5T3Q0WxATcL6jKp7Zlj/bh7VrgfbLdipDt4I/TSGTHxOduMum73rp4SNfKUyhH0XQtVlL+6dzNWWnAWfZBZFqgX246Jv1F14gOY9UwW6mZkRDZS+vMeZz/Lyb9vS/F0JLzIZG3nFfbI7yzcxo80LNWLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/sQltl1zQXOg7P/ssQ68EiwL7gRpu7YSIJC96LJbJK0=;
 b=BZ3RU6vgT7Kk1kVAh/dn97YGGD77Nxskj86SrU+N2A+uTC7Je+jbXR4V7awKt0tlj7mJGXxle0CIsFT2ejfk9Anyc6hrPKL4PqxT8ft9iJ4Bv7OxgEY6DJuPHw+F10P0JAoH3uFAWT9QRj/06Ln+7AkiOx0Muse6ASrjdndGK9q6iQDxhdRS6EaD963ZaTjhP4GKsH0M3JPOg5xpPA3756TtRcY5q8aIlJfshFMCASQvoDZH5kmy8mZvDxTRkDcCYejRnbyFSQjId0m0uDL+VxycWDXrOT3BWPDmSOdIa1J7uqLO9zhcDjXyk5LIopCg02GuYZVGbQItnHgWWOwnig==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DS6PR05MB008814.namprd05.prod.outlook.com (2603:10b6:8:4a6::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:51:10 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:51:10 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>, Viacheslav Dubeyko
	<slava@dubeyko.com>
CC: "linux-nilfs@vger.kernel.org" <linux-nilfs@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Yingjie Wang
	<x-professor@outlook.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH] nilfs2: wait for sysfs kobject release before freeing
 containers
Thread-Topic: [PATCH] nilfs2: wait for sysfs kobject release before freeing
 containers
Thread-Index: AQHdhmLHRUa8DiuqL0uDTSFJvEG3Bw==
Date: Mon, 7 Dec 2026 15:51:10 +0000
Message-ID: <20261207155107.3474802-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DS6PR05MB008814:EE_
x-ms-office365-filtering-correlation-id: 5077d1a8-ee7a-4951-95f2-08df5479e9f2
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|39105399006|4140399003|25010399006|38102599003|41001999006|5062599005|19110799012|31061999003|15080799012|8060799015|8062599012|22141099003|24121999003|22091999003|12091999003|40105399003|26121999007|102099032|440099028|3412199025|1710799026;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?cCb9sBJtuUQXysgcNX8XPRdTXbulv4vrFnRicfELJL9tvrWjLZnv3/dTYe?=
 =?iso-8859-1?Q?8iWdAEi2F25rJhLxxif4UF0Kl0NPdpNPxIsR1syEc1GKQrPCwgqceUa2g0?=
 =?iso-8859-1?Q?UU0C7rBduvOXrUV77jmZJuQkcDqa3HwyQPmtcEoL5r/4NHjtq5VSL85q1i?=
 =?iso-8859-1?Q?oAgTKXSQy2geSoRx4rxmxSm2Rh9ResdOlFZ2uazMdO45qHtmbShbGNXJV2?=
 =?iso-8859-1?Q?3GZS0wPsBT7jLZknVfORezfwIT4rphpCqIPLeYLjfxYI0tkb5PY4tYyXW2?=
 =?iso-8859-1?Q?8IBuI2iqg5YM5YiSrIBYlmaUkgnkUZ8/caNeA7jABwLaUURLL5bWGTSjCp?=
 =?iso-8859-1?Q?BXckb7Gv3mLMtF+BHaE75oOruP71OCK8EFtr3sECioo079LlT4WtqaZ6HW?=
 =?iso-8859-1?Q?xKRLfVJjjn/Yzuv3iZnTfaNiITXE5N7wgn4CFPxOrVgI2+cxOEwFYHwD3o?=
 =?iso-8859-1?Q?h8Y2FMG17Sf6vx/Yp8JwXMpB0LkTcMxUhHxDLlx9jUiRi5kmsaN8eKhjOH?=
 =?iso-8859-1?Q?O/LeuDk9AC19/o1FDAO6+0xqd6LNfifrZNwBje/PSriaNK0WxTwn4U5jx6?=
 =?iso-8859-1?Q?kZDQJmpsSHXveou+Bkks60xhzW3IO+nm/GmIvXUpWGCtoW3ep3XGn1nMAr?=
 =?iso-8859-1?Q?V5fvs7pk0X/UKpUqCDCRGRzpP34/pbnvOeNO51GIVf20IBlzgAZz9Nr8zD?=
 =?iso-8859-1?Q?FJiKIuGO+Zi7hkuNy6kL+cGOpTsh+9fGLX6/fJ4MAznzuOuI8MZv6TEWTs?=
 =?iso-8859-1?Q?ZoA7zrEdsIH/5xEGkNjLumyeOBLs0AvhO8Ank+adinAZTHhbRCf2m++M2J?=
 =?iso-8859-1?Q?rKVfw8R4zZEckkxDBax5atUXK9ifMbDOxvQPlYhaNk6oued4UovbtBtCjD?=
 =?iso-8859-1?Q?pASKaMVTvu230zXpS4xqZflb3YVGn0o1nOm+tjAf3+zM3j0MIYOVpfBEuV?=
 =?iso-8859-1?Q?Df22qG+qh5NS1g6a5l3qwjMNfZQNy0mfIp3OGD4xPB12eBZbBDepXBtM/4?=
 =?iso-8859-1?Q?HBLhI6AQ1BOCimpXsB9hJvTQPPmnT3MFiNS8MUqXJjjAEF/zJeJ8gW8z8J?=
 =?iso-8859-1?Q?66kILh/A/FLlhgy1FyTFO+Ds9pwHzj1vb2OrcCKkcH0UeyPBVICqUoZNWA?=
 =?iso-8859-1?Q?6woQfteWEPWBjg+sQjbNVGZrO8kpWslAFOA3q4LSU2XOat6u3N/eHaram1?=
 =?iso-8859-1?Q?F8BN/wcw5mT1YEohxBCNBPPEEyovT0Ojd8z8dB00u9CQtAJNYXWnMw1kAr?=
 =?iso-8859-1?Q?q6Sg8NtrbyWUtRE0+twQ=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?dLWeS8zDE4Bu4uMgjkAMjOrXujd3iL/t+V/1QBUmoh0e4pfvYVeTmz8mSN?=
 =?iso-8859-1?Q?qFeqRiFcB1KpKF3dbgj+RwuczL+WX+Y+HblV2oMEqUZjHGPFyY8jI8BesZ?=
 =?iso-8859-1?Q?jSA9yJ8ZDmcKAurb7YgrJiwI/lqfq5jJeVJT7xry2Q1v436X2VHAaZWTdo?=
 =?iso-8859-1?Q?s+MM1mM/LD+L0Z+a30RpIV2mlqqIuYlKqoBp7v8xQgHcc+PClIPMIFtykt?=
 =?iso-8859-1?Q?NgS+hcMgzRte/6FFfiZ7FaJW6VW/5mdY/MnNpBNqwuYJEyfeOq0Xzi9vrY?=
 =?iso-8859-1?Q?YtlBV3dqhrofEFdAy+eQauQN7O9XMMVaqUXErIfGDCZ6TOrENKs/X+T6Wc?=
 =?iso-8859-1?Q?A9qzng5l84LAL2y3KRPsA0iok29VSWX4e4odTqdyMWJDEvbcyMRFzgoZ+s?=
 =?iso-8859-1?Q?Wt695s/C63kCF2R1wnoVfZumaW8DtEBCu0GYlz7kjFfF5AYBRxQRU3MTQs?=
 =?iso-8859-1?Q?qRr44/0i4uWthQF5kqzR3XxhVU1hFM7Tjt+D01dCx6mrKXMBrx3SOJcav+?=
 =?iso-8859-1?Q?aNYlCrjQfu5SHYH2egD76z94ZA5W9LCJwyCjnndZ2II/PywlVkF9cpCd0C?=
 =?iso-8859-1?Q?fGLfVJ4d4s+vJBZDdmahduy7ZwISh66Yb5rAJ5KDBKVQopgTB6/scP83VA?=
 =?iso-8859-1?Q?mwYNz77D9omHFfK6FNZSp9XHoKfvNcShZCaEhdyfW7pXeivWRriFpVSKQc?=
 =?iso-8859-1?Q?0FRr7SnO0cyY3EGpL+Ej78g1LjzwvjRiw7uIS+pP8cOt+NQYL+wC5bDF+Y?=
 =?iso-8859-1?Q?50tVyrWOERt7Ix3r+DMRMsqdQon5FQ1NTT4jWHbc7yd0aUHUW33/033lKF?=
 =?iso-8859-1?Q?3+6/T4ijZLGD01Y41DmLSMvh72EdGDGIcDPeEm9XiuHJ4+tgqP0gcL4XnZ?=
 =?iso-8859-1?Q?KrCnSZagwXNHVoMm8MdeTbfo74HfYFBn0DOLQhf0Y2PhWzMZVypw/oJ0BB?=
 =?iso-8859-1?Q?+qDFKKCjE3dtrIj/AmnltVjaaCrqpHVXykMa+rKBRh6be0vbirzRPt99c+?=
 =?iso-8859-1?Q?x+JNvShRiwByRL9Qt4nM1EsQkZHHZFC6DHZ3gN5wT7KUfQanp6CM1AcvRL?=
 =?iso-8859-1?Q?ra4zKe18vjgEG00MjFKD3SKVL9nv8K7CfTaZcmA9pF0IizJMg7GMUOZyPG?=
 =?iso-8859-1?Q?0AKXl54FbbQ38RRcrUDLZvXCDC4fnmGspB3vDfy2DRb0u75pqOQT8fJLJk?=
 =?iso-8859-1?Q?9fXR5RsylrGx/YYsJZtj94Qc73gMYN3mR2Tgm9xfvDw4hoh7UdCnJdEZLU?=
 =?iso-8859-1?Q?yeSwkJqdwweqkTPn7rFR9jPvcMvTQYUvGW1Wj1tgjCIOfyd3OsPQTtKesY?=
 =?iso-8859-1?Q?VKYYdZCZLGTa2kRUkrKyZo7rkhKuMcddBF1qBANq/iDQZyl1pER3EepJ0c?=
 =?iso-8859-1?Q?diKqBpANZXXxYL3QL0o8k9myk1hh5jolsJBbBh4yW07dY3kQmCzBK308rV?=
 =?iso-8859-1?Q?tk1LAzDL6ShhiIHg?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 5077d1a8-ee7a-4951-95f2-08df5479e9f2
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 15:51:10.2642
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR05MB008814

nilfs_sysfs_delete_device_group() drops the five per-device sysfs=0A=
subgroups and the device kobject with kobject_put() and immediately frees=
=0A=
nilfs->ns_dev_subgroups, after which nilfs_put_super() frees the_nilfs=0A=
via destroy_nilfs().  kobject_put() does not guarantee that the=0A=
kobject's release callback has finished before returning: with=0A=
CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_cleanup() is deferred via a=
=0A=
delayed_work embedded in the kobject, and the release callbacks=0A=
(nilfs_*_attr_release() -> complete()) write to completion structures=0A=
embedded in the containers being freed.=0A=
=0A=
As a result, unmounting a nilfs2 filesystem with=0A=
CONFIG_DEBUG_KOBJECT_RELEASE=3Dy triggers a slab-use-after-free when the=0A=
embedded timers or release callbacks fire after the containers are freed:=
=0A=
=0A=
  BUG: KASAN: slab-use-after-free in __run_timers+0xae4/0xb10=0A=
  Write of size 8 at addr ffff888104ae5590 by task swapper/0/0=0A=
  ...=0A=
  Allocated by task 83:=0A=
   nilfs_sysfs_create_device_group+0x7f/0x830=0A=
   load_nilfs+0x74a/0x1310=0A=
   nilfs_get_tree+0x7b8/0xf80=0A=
  Freed by task 86:=0A=
   kfree+0x160/0x5c0=0A=
   nilfs_put_super+0x8b/0x1b0=0A=
   generic_shutdown_super+0x168/0x4b0=0A=
=0A=
The same race exists in the creation error paths: a failed=0A=
nilfs_sysfs_create_*_group() calls kobject_put() and returns, after which=
=0A=
cleanup_dev_kobject calls kobject_put(&nilfs->ns_dev_kobj) and=0A=
immediately frees nilfs->ns_dev_subgroups.=0A=
=0A=
Wait for the corresponding completion after each kobject_put() before=0A=
freeing the containing structure, matching commit 2cb947450e0e ("nilfs2:=0A=
fix checkpoint root lifetime on sysfs errors"), which added the same=0A=
waits to the snapshot kobject helpers.=0A=
=0A=
Fixes: dd70edbde262 ("nilfs2: integrate sysfs support into driver")=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
 fs/nilfs2/sysfs.c | 8 +++++++-=0A=
 1 file changed, 7 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/fs/nilfs2/sysfs.c b/fs/nilfs2/sysfs.c=0A=
index 5bb74a45ad..50876541bd 100644=0A=
--- a/fs/nilfs2/sysfs.c=0A=
+++ b/fs/nilfs2/sysfs.c=0A=
@@ -78,13 +78,17 @@ static int nilfs_sysfs_create_##name##_group(struct the=
_nilfs *nilfs) \=0A=
 	init_completion(kobj_unregister); \=0A=
 	err =3D kobject_init_and_add(kobj, &nilfs_##name##_ktype, parent, \=0A=
 				    #name); \=0A=
-	if (err) \=0A=
+	if (err) { \=0A=
 		kobject_put(kobj); \=0A=
+		wait_for_completion(kobj_unregister); \=0A=
+	} \=0A=
 	return err; \=0A=
 } \=0A=
 static void nilfs_sysfs_delete_##name##_group(struct the_nilfs *nilfs) \=
=0A=
 { \=0A=
 	kobject_put(&nilfs->ns_##parent_name##_subgroups->sg_##name##_kobj); \=0A=
+	wait_for_completion(&nilfs->ns_##parent_name##_subgroups-> \=0A=
+			    sg_##name##_kobj_unregister); \=0A=
 }=0A=
 =0A=
 /************************************************************************=
=0A=
@@ -1055,6 +1059,7 @@ int nilfs_sysfs_create_device_group(struct super_bloc=
k *sb)=0A=
 =0A=
 cleanup_dev_kobject:=0A=
 	kobject_put(&nilfs->ns_dev_kobj);=0A=
+	wait_for_completion(&nilfs->ns_dev_kobj_unregister);=0A=
 	kfree(nilfs->ns_dev_subgroups);=0A=
 =0A=
 failed_create_device_group:=0A=
@@ -1070,6 +1075,7 @@ void nilfs_sysfs_delete_device_group(struct the_nilfs=
 *nilfs)=0A=
 	nilfs_sysfs_delete_segctor_group(nilfs);=0A=
 	kobject_del(&nilfs->ns_dev_kobj);=0A=
 	kobject_put(&nilfs->ns_dev_kobj);=0A=
+	wait_for_completion(&nilfs->ns_dev_kobj_unregister);=0A=
 	kfree(nilfs->ns_dev_subgroups);=0A=
 }=0A=
 =0A=
=0A=
base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5=0A=
-- =0A=
2.43.0=0A=
=0A=
