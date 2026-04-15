--
-- PostgreSQL database dump
--

\restrict dvysrQLoJH2mvfGlYuikg4MoAz6NHv2GDkoTHc4q8yhQkAPj5XXfvZ6Zx9B8dsl

-- Dumped from database version 15.14
-- Dumped by pg_dump version 15.14

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: gold; Type: SCHEMA; Schema: -; Owner: warrior
--

CREATE SCHEMA gold;


ALTER SCHEMA gold OWNER TO warrior;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: dim_business; Type: TABLE; Schema: gold; Owner: warrior
--

CREATE TABLE gold.dim_business (
    business_sk text NOT NULL,
    business_id text,
    business_name text,
    state text,
    city text,
    address text,
    business_avg_stars double precision,
    is_open boolean,
    category text,
    price_range integer
);


ALTER TABLE gold.dim_business OWNER TO warrior;

--
-- Name: dim_date; Type: TABLE; Schema: gold; Owner: warrior
--

CREATE TABLE gold.dim_date (
    date_sk integer NOT NULL,
    date date,
    year numeric,
    quarter numeric,
    month numeric,
    day numeric
);


ALTER TABLE gold.dim_date OWNER TO warrior;

--
-- Name: dim_user; Type: TABLE; Schema: gold; Owner: warrior
--

CREATE TABLE gold.dim_user (
    user_sk text NOT NULL,
    user_id text,
    user_name text,
    review_count bigint,
    yelping_since numeric,
    user_avg_stars double precision
);


ALTER TABLE gold.dim_user OWNER TO warrior;

--
-- Name: fact_review; Type: TABLE; Schema: gold; Owner: warrior
--

CREATE TABLE gold.fact_review (
    review_sk text NOT NULL,
    review_id text,
    date_sk integer,
    user_sk text,
    business_sk text,
    review_stars double precision,
    useful bigint,
    funny bigint,
    cool bigint
);


ALTER TABLE gold.fact_review OWNER TO warrior;

--
-- Data for Name: dim_business; Type: TABLE DATA; Schema: gold; Owner: warrior
--

COPY gold.dim_business (business_sk, business_id, business_name, state, city, address, business_avg_stars, is_open, category, price_range) FROM stdin;
9872500ee2ddc429ad19ad00002ee182	--0iUa4sNDFiZFrAdIWhZQ	Pupuseria Y Restaurant Melba	NJ	Clementon	6 S White Horse Pike	3	t	Food	1
3c34e1efd62015f85c17c17dc99fd4dc	--7jw19RH9JKXgFohspgQw	McIlwain Family Dentistry & Ahrens Orthodontics	FL	Wesley Chapel	26908 Foggy Creek Rd, Ste 101	4	t	Orthodontists	0
bf879afc5017f0a4975b109f4a82a642	--9osgUCSDUWUkoTLdvYhQ	Will You Escape?	AZ	Tucson	2577 N First Ave	5	t	Active Life	0
60276437c725cb855576cd79c3e0e93f	--FcbSxK1AoEtEAxOgBaCw	Victory Car Wash	FL	Riverview	3820 US-301 S	3.5	t	Car Wash	0
e56f5bade020a76e21af5d8e4ca2d21f	--LC8cIrALInl2vyo701tg	Studio G Salon	FL	Tampa	6537 Gunn Hwy	5	t	Hair Salons	0
459277f298187dd7e497cf76f06708cf	--N9yp3ZWqQIm7DqKRvorg	Firestone Complete Auto Care	FL	St Petersburg	6291 9th St N	2.5	t	Automotive	0
017ca46d1c6d5a75acbc71933cd1e7ab	--O3ip9NpXTKD4oBS1pY2A	Alameda Park	CA	Santa Barbara	1400 Santa Barbara St	4.5	t	Active Life	0
38b200703f1b8597c1d06c394ed7965f	--S43ruInmIsGrnnkmavRw	Peaches Records	LA	New Orleans	4318 Magazine St	3.5	t	Music & DVDs	0
4546c6c0fa585ae98b47d1ee2cd99a40	--SJXpAa0E-GCp2smaHf0A	Winn Dixie	FL	Riverview	10667 Big Bend Rd	2.5	t	Grocery	0
0888fea4c5611d76c1f4a2cf376810d7	--_9CAxgfXZmoFdNIRrhHA	USPS	FL	St. Petersburg	3135 1st Ave N	3.5	t	Post Offices	0
4a73e487b8473ddd3a910b2b5e576170	--_lZuj_WCGnDG6n0emlRg	Ross Dress for Less	NJ	Voorhees	700 Haddonfield Berlin Rd	2	t	Shopping	0
4863aea11e33a7b1b94d7c4279ded0ff	--eBbs3HpZYIym5pEw8Qdw	Holiday Inn Express & Suites Tampa-Fairgrounds-Casino	FL	Tampa	8610 Elm Fair Blvd	2.5	t	Venues & Event Spaces	0
0da512460856f26bc539777d122c10f0	--epgcb7xHGuJ-4PUeSLAw	Manhattan Bagel	PA	Willow Grove	200 York Road	3	t	Restaurants	1
91faea10429d1985741d3c4fe2852e2d	--gJkxbsiSIwsQKbiwm_Ng	Salon Lofts - West Kennedy	FL	Tampa	4545 W Kennedy Blvd	5	t	Skin Care	0
ed37219ca66d9cbba25f01b418d2683f	--l-mz2pV40R0lIL4BQOnw	R & S Cabinets	NV	Reno	1120 Telegraph St	4	t	Home Services	0
0078a9cc3bad2efcbf169958c6f5af41	--lqIzK-ZVTtgwiQM63XgQ	Wendy's	IN	Indianapolis	7423 N. Shadeland	2	t	Burgers	1
6789262fdd8e4542c2c4e323bf1f708b	--rS-rnOIZxoiDA8yctWpQ	Publix GreenWise Market	FL	Tampa	555 Channelside Dr	5	t	Organic Stores	0
57a0b95ddbd58598c50cb3d2b5788ff1	--sXnWH9Xm6_NvIjyuA99w	Philadelphia	PA	Philadelphia		4	t	Public Services & Government	0
16d99e468bf345a1af8e5d4052a65b32	--seHXaJfDtWbmFSxkzaRg	Collingswood Dental Associates	NJ	Collingswood	610 Collings Ave	5	t	Health & Medical	0
1ba2a12e7d6844859ee025faf4d32789	--sgBOzb76sjOQ-Xhdjffw	Allen's Aquatic Adventures	FL	St Pete beach	W Maritana Dr And Casablanca Ave	5	t	Active Life	0
bab6f0a0508306e0a96bfdc77c969492	--vx2CCaG3wOSoTnRG-rig	Painting with a Twist	PA	Richboro	998 2nd St Pike	4	f	Art Classes	0
45b466c7fb92059e4ded992cd63113b1	--zb12mw2YK-7j6UaHzm8w	Billy Wright's Manuel's Style Hot Tamales	LA	New Orleans	Robert E. Lee & Canal Blvd	4.5	t	Food	0
dabf53ddb17d96148bb75cda3ece1c4c	-02xFuruu85XmDn2xiynJw	Family Vision Center	AZ	Tucson	7475 E Tanque Verde Rd	4.5	t	Shopping	0
e1ee39affd2cd62d5af47ca0a4a43cf1	-06OYKiIzxsdymBMDAKZug	Washoe Metal Fabricating	NV	Sparks	905 Bergin Way	4.5	t	RV Dealers	0
3977b5b437f4dc90364998ef09ddbf41	-06ngMH_Ejkm_6HQBYxB7g	Stewart's De Rooting & Plumbing	CA	Santa Barbara	415 E Montecito St	4	t	Plumbing	0
1fccdae1b555e80ed96fcac6aaa48833	-09Oc2D14vRnmirPh0vlXw	Cracker Barrel Old Country Store	NJ	Mount Holly	110 Hancock Ln	3	t	Diners	2
19e9344ad91f04a21910b73d2adda1ca	-0E708CsutslDLUuuzWGYQ	Verizon	AZ	Tucson	1927 E Speedway Blvd, Ste 101	2	f	Mobile Phones	0
53a4d01f06e72d4e7b198f76cdbabae6	-0E7laYjwZxEAQPhFJXxow	AutoNation Cadillac Port Richey	FL	Port Richey	9921 US Highway 19	3.5	t	Automotive	0
a3535a6c7897a940cc64dc1fa2d59632	-0TffRSXXIlBYVbb5AwfTg	IndeBlue Modern Indian Food & Spirits	PA	Philadelphia	205 South 13th St	4.5	t	Cocktail Bars	2
8138ed122feaabf0d0306c0a7552e01a	-0Ym1Wg3bXd_TDz8JtvOQg	Yelo'd Ice Cream	AB	Edmonton	10150A 82 Ave	4.5	t	Food	0
a7d28c4df34bb64e1a20ada745aa1eaa	-0__F9fnKt8uioCKztF5Ww	Piscobar	LA	New Orleans	914 Union St	4	t	Cafes	2
3df79fb84274780de84a38aa45ccaf8c	-0gRYq5UjMtZbELj0KHxzA	La Colombe Coffee	PA	Bryn Mawr	915 Lancaster Ave, Ste 160	3.5	t	Food	0
85a5c282966bdeac4859f0e43d5be38a	-0iIxySkp97WNlwK66OGWg	Truckee Bagel Company - Midtown	NV	Reno	538 S Virginia St, Ste B	3.5	t	Caterers	1
5f381105a33f5dc960e3e4530ee13ba7	-0jK77zdE3-plqXuwXtilQ	Salerno's III	NJ	Ewing Township	1292 Lower Ferry Rd	4	t	Italian	2
3ae8829e112ecbc86147bb1f34df434c	-0jzoPt3UeXn6FUXVQvyPg	Trillium	ID	Boise	245 S Capitol Blvd	4.5	t	American (New)	2
8c3d500971cce430a7f05b0d4becbbb4	-0kH3RmIVq-OhpuWAuU59w	Rocky Mountain Chocolate Factory	NV	Reno	5100 Mae Anne Ave, Ste 101	3.5	t	Food	0
93a416499224f65274f95bc0c7511d42	-0m4IwD1FIOqkA8dh4mVfQ	Chipotle Mexican Grill	TN	Smyrna	715 Team Blvd	2	t	Mexican	1
a78a64a0798c5cc0508a04150f6ab9d8	-0oBZu6Huzx5x3t9RJx9ow	Downingtown Collision	PA	Downingtown	33 W Lancaster Ave	5	t	Towing	0
e5a7d95e8b64c4347ed5ac3bdcb00614	-0oPt7sSKtJG1ysLwV_E9g	Big Lots	FL	Tampa	7565 W Hillsborough Ave	4	t	Department Stores	0
734fe7a4d5c09fe6c0dff44e986cf913	-0qOecqGXEf_6TwaiX9E5A	Sharmaine's Salon & Day Spa	FL	Clearwater Beach	483 Mandalay Ave, Ste 206	4	t	Waxing	0
f17dcbdbb9c35febb30a094ddc25a43a	-0x-MbRbsi9YoPxB873qcw	Laura Sims Skate House	PA	Philadelphia	210 S Cobbs Creek Pkwy	4	t	Skating Rinks	0
e09ece5963caff08a5543256d948152b	-1-8eimDEnS9fezJNZkQkQ	Wire To Wire	PA	Havertown		4	t	Electricians	0
d8a2270e18e2475424a35cdba8fece86	-18_wKpOm836Z6snHOm9KQ	Laub and Laub Attorneys at Law	NV	Reno	630 Plumb Ln	3.5	t	Professional Services	0
91dedd59fd908e238e38a0eae105eda4	-1B9pP_CrRBJYPICE5WbRA	Spice 28	PA	Philadelphia	1228 Chestnut St	4	t	Asian Fusion	2
c6ba1a9827a5937110cad2a357997105	-1Bvqy9wtFDyUB8GuDqQQw	Francesca's Collections	NV	Reno	5365 Meadowood Mall Cir	4.5	t	Shopping	0
17c8388c1402019421908d0c6c329b1a	-1HV4mcg_qK_crhySfBycQ	SSM Health Cardinal Glennon Children's Hospital	MO	Saint Louis	1465 S Grand Blvd	4	t	Pediatricians	0
4c24dd378eba49ceab0dbdb8d37a3fe7	-1K1J_D9eT2dR6BNvQ2Tnw	Ultra Touch Car Wash	ID	Boise	8160 Overland Rd	2.5	t	Auto Detailing	0
f1a997c8443cba6d824cf2d7095b9c7d	-1MhPXk1FglglUAmuPLIGg	Red Garter Saloon	AZ	Tucson	3143 E Speedway Blvd	4	t	Nightlife	1
3c5109b862a17653b277a2beb61b15e5	-1OSMXiFyvq6VW4Y7UpjvQ	Dose's Pet Vets	NV	Reno	1350 Stardust St, Ste A	4	t	Veterinarians	0
36ce48f32459856f3562fefb241af09c	-1PG6k_iezwJmRZLB7f6og	The Lemon Bar	IN	Zionsville	95 E Pine St	4	t	Food	2
8697b9c9841392e4fa5cf82515e57879	-1PvWminK3Er7fqpTjk19A	La Sicilia Pizza	NJ	West Deptford	1107 Mantua Pike	4	t	Sandwiches	2
7170502f147c73cf94282d3531124255	-1VF4NdEN07IB8nePQbAqQ	Fantastic Sams Cut & Color	FL	South Pasadena	6800 Gulfport Blvd, #221	3.5	t	Beauty & Spas	0
d25aa25b1ee7be1792d1221cf4518f70	-1XSzguS6XLN-V6MVZMg2A	Restaurant Rebirth	LA	New Orleans	857 Fulton St	4.5	t	Cajun/Creole	3
fe04d4371b08f09143a0d78cb1bcaecf	-1dARtemb2Gy7XlftvtNXQ	New Hope Pet Center	PA	New Hope	12 Village Row	4.5	t	Pet Stores	0
9f9fc0058a950d3f67e5e9aaffe66eb4	-1g8Qb6t_mSX_ak1thMmrQ	FreeWalkingTourSB	CA	Santa Barbara		5	t	Tours	0
e12f4851ffde01eb64083bebe778eac8	-1hvq_mL4GSEwKE7z8xYug	Classic Skate Shop	NV	Reno	299 E Plumb Ln, Ste 105	4.5	t	Shopping	0
7b29db7e10eede3d3eb132f7bfd725e3	-1m7-ZxGRVRdKa4tFB4eDg	Smoothie King	MO	St. Louis	4475 Forest Park Ave	3.5	t	Specialty Food	0
6a789c3cfc1b3a24a7d96a9155520f16	-1owBLC2h6DF5n_j77oq3g	Hardee's	TN	Mount Juliet	101 Lineberry Blvd	1.5	t	Breakfast & Brunch	1
929a631fffa31a765e706774b15f1381	-1oygVebK81K8JEPI6H6Lw	Bruegger's Bagels	FL	Tampa	501 E Kennedy Blvd	4	t	Restaurants	1
7251ec40c7e1238cc1ad6715ffc013f3	-1q3O9hvYmrELU39_Thbzw	Riley Bill Painting	FL	Saint Petersburg	7833 9th Ave S	3.5	t	Painters	0
a91daf04c93fb5fbb95a8fafee824ace	-1ueCbvIpUPi8KT95ETTKw	Hyatt Place Reno-Tahoe Airport	NV	Reno	1790 E Plumb Ln	4	t	Hotels	0
b01c34938d157116fd3788570b4f6ec3	-1yftDfgOUlxe_IACM5PFg	The Tubby Olive	PA	Philadelphia	12TH And Arch St	4.5	f	Specialty Food	0
d04e3898969f224967f536aa6abc3d73	-1ygry5D2oOt_vch4rjMuA	New Image Detailing	PA	Clifton Heights	215 S Springfield Rd	4.5	t	Auto Glass Services	0
65b8ccdbae75b5834026cc31a55f0ca5	-1yt2mk60wWuQz9hPVKZCA	Totem Brand	PA	Philadelphia	535 South St	4.5	t	Leather Goods	0
a376030aab0a7870f419c2b85abf2aa7	-1zRvh3yjKAa2eYggRKbuw	CVS Pharmacy	NV	Reno	1695 Robb Dr	2	t	Pharmacy	0
2c24ec0db212e0acc47ddf8dbf44703b	-1ze-oWDnrGAzvAg56QXUA	GraphicInk	CA	Goleta	132 Robin Hill Rd	5	t	Signmaking	0
b29a1c4d45052614be8879e07804e565	-24TYSeA5yK8oH7hfJkZ0g	Planet Fitness	TN	Nashville	5708 Charlotte Pike	2.5	t	Fitness & Instruction	0
0a5529afb95f07ad3aec3d6c4c262f63	-26oP1-VaPjz7Ed-Lvd7uA	Christopher's	MO	Kirkwood	127 E Argonne Dr	5	t	Home & Garden	0
8bbcf380e7f79557339291370189a308	-2BDt9OdGiBONysWCdKgNg	Dunkin'	FL	Temple Terrace	5302 E Busch Blvd	3	t	Restaurants	1
a0e361355030f65249d504744620fd7a	-2C-Ll8cbgNMpEKokXK6Dw	Dr Horton	FL	Tampa	14055 Riveredge Dr, Ste 150	1	t	Home Developers	0
12518bbba7960d2a708fd0f5cb0434f4	-2EjCEt-F3UP5mGf-k-u9Q	Mariposa Salon	LA	New Orleans	1581 Magazine St, Unit 1	4.5	t	Hair Removal	0
e7295755677439e9696bb6afc0ed225f	-2HaAaQODTx0sr2srL553Q	Jet's Pizza	TN	Springfield	2666 Memorial Blvd	3.5	t	Restaurants	3
bcac40e48c5453166e5ab49693b2f733	-2KK9cqa26KZ1xrfOm9A7w	China Dragon	PA	Ivyland	882 Jacksonville Rd	3	f	Restaurants	2
6e3c3b4b0c31a12a94d1cbaf86bc87a1	-2Tm0VU-tcatBp-SCZsuZg	Pundmann Ford	MO	Saint Charles	2727 W Clay St	4	t	Financial Services	0
e95a1d94f20b703794f83f9f38bc4d79	-2UbmgSYMlg88sU7cUWGAQ	Tru Roots Chiropractic	TN	Mount Juliet	11227 Lebanon Rd	3.5	t	Diagnostic Imaging	0
c927dc52e52798348b0472c06bc1d112	-2VYztMXVorktljCdQNPmQ	Mumbai Grill	IN	Greenwood	916 E Main St, Ste 203	4	t	Restaurants	2
7d30fa98bfe57af1493119d73815103e	-2XADB6qHuwPCZm3_01BMg	Nucar Chevrolet	DE	New Castle	174 N Dupont Pkwy	3	t	Tires	0
e4f695c5a13ad92bfbe436e0f59a6fe9	-2YZIUArmrIMVVBi8CT47w	Tandoor Indian Cuisine	FL	Brandon	805 E Brandon Blvd	4.5	t	Indian	2
9685eb0f9f6c3893132de2f62d9e705e	-2ZIgbTr50xq64ODisvKhw	Fonte Brothers/Pioneer Cleaners	FL	Tampa	238 E Davis Blvd	2.5	t	Laundry Services	0
7c530ff777de744686cb6f06b82da8ad	-2aGyAUenQEZWAtNUnMHzg	St. Louis Old Courthouse	MO	Saint Louis	11 N 4th St	4.5	t	Tours	0
d1769a1cae3798b2710d709ba05c0ef6	-2bLM6nIETD4Mk-rhjIYZQ	My Dad's Sweet Corn	IN	Indianapolis	222 E Market	5	t	Farmers Market	0
174360d58e673c6bf111d80a7a9b5634	-2dvQxx3cYXd5XmFdDDsDA	illy Caffè	FL	Tampa	4100 George J Bean Pkwy	2.5	t	Cafes	1
2aa353406812d7465b73aee7dc6b2b20	-2gmbMDzKgYZ_8DOnJtPyw	New China	IL	Collinsville	1099 Belt Line Rd, Unit G	2.5	t	Chinese	1
6601f595a97da5e342781ba368b97a73	-2j8XqQL68DPqYiafH9JXg	Florida Injury & Wellness Center	FL	Wesley Chapel	27454 Cashford Cir, Ste B	5	t	Massage Therapy	0
894a49c0ede06d28c4ab04c5b35d6293	-2jMDMFbmR3JVD-vJUk3Aw	Buds Blooms and Bad Asses	AZ	Tucson	101 W 6th St	5	t	Event Planning & Services	0
f49921f49f7aeb950d960f8a71440142	-2kVXSZJsZCi3edaIU4AkA	Strive Athletic Club	FL	Wesley Chapel	2626 Cypress Ridge Blvd	3.5	t	Active Life	0
80ed0292baa9ae6c1797feb78910a0db	-2ke_JDOpgTZWqirMFjZcw	Nite Owls Saloon & Grill	IN	Beech Grove	3535 S Emerson Ave	3.5	t	Karaoke	1
9367fcde922f7a02f2c7713e4067c979	-2mctVTqFR5-DDCXKvMNPA	Great Clips	IN	Indianapolis	7002 Lake Plaza Dr, Ste 7002C	3	t	Barbers	0
4b2eaf19fed8bfd67312f9a776c3da0e	-2n5fuaYO2TeuMR0Ey6Zmw	Croûte Baking Company	IN	Indianapolis	320 N Meridian St, Ste 101	4.5	f	Food	0
c6c0a10d69e724dd4537396a7edd06db	-2slH9PUjJ9YK16b0hGxWg	Happy Nail and spa	FL	Tampa	17002 Palm Pointe Dr	3.5	t	Beauty & Spas	0
69b0ce9fe1d7ef3d1ca0d0d3e24180c4	-2vEnMoexef2-rWy-FMWvw	Wings and Seafood	IN	Indianapolis	5623 W 38th St	4	t	Chicken Wings	2
cd508c3f6ddcf5364580fbd8c8f5de92	-2vZHP5Ej9FroxJo8qYJXA	Fashionably Ever After	PA	Philadelphia	1701 Packer Ave	3.5	t	Fashion	0
1ef4ceb0849a3764a576cca8a1d05f6f	-2wQyRfXPZ6CGYUo9BxuYg	Truewood by Merrill, Boise	ID	Boise	2600 N Milwaukee St	3.5	t	Health & Medical	0
96b466d24ccb5ce10c964a8169d49a6f	-2xzyHY8uWnLmyQkkfwMuQ	El Quetzal	PA	Philadelphia	8427 Germantown Ave	4	t	Shopping	0
6d060c83d4433fdfbfb47705220e453b	-2zOhGzY7NAd9zb560o8Sw	Kingdom Roofing Systems	IN	Indianapolis	7061 Corporate Cir	2	t	Roofing	0
87c21e68b262355e1590975b2e6919a0	-3-6BB10tIWNKGEF0Es2BA	The 81 Hong Kong Cafe	AZ	Tucson	625 E Wetmore Rd, Ste 109	4	t	Coffee & Tea	2
e469f8aed2302aefb9738ba0e2a31b35	-34c4hcDPIInTROr8Xtxtw	Gelato-Go Tampa	FL	Tampa	1208 E Kennedy Blvd, Ste 115	4.5	t	Ice Cream & Frozen Yogurt	0
9c9c104d233d54e9a96a081206f33922	-361Hc0tlxSYdrH_C3OgzA	Persia House of Kababs	FL	Tampa	1441 E Fletcher Ave, Ste 123	3.5	t	Persian/Iranian	2
bc291bb19c36b67d246b604abd2f5270	-3725FZiIIYdwQtM4MKEIA	Domino's Pizza	PA	Glen Mills	991 Baltimore Pike	1.5	t	Pizza	1
af02df8c6e6a50e968afedceca3e3fdc	-3AooxIkg38UyUdlz5oXdw	Chase Restaurant	CA	Santa Barbara	1012 State St	3	t	Event Planning & Services	2
ce41bf6ff95e4a74b284c383fe2f7f79	-3ArWZfDjfab8qVHf3WVtg	Taste Africa	PA	Philadelphia	6518 Woodland Ave	4	t	Restaurants	1
b035bba0fc1f5390565c0a07df4321ed	-3GD07waps96fB_okEwFqw	Brits Fish & Chips	AB	Edmonton	6940 77 Street NW	3.5	t	Restaurants	2
1f9f4b12a351df04c2d5dc4ad0761aae	-3GcUoawZjkX1Zq7zJhe_A	Spirits Warehouse	NJ	Woodbury	415 S Evergreen Ave	3	t	Food	0
0f8e39d47f258873babf36928dd848e3	-3IOd5YntpkbK6RwT3HYtA	Ice House Steaks & Pizza	PA	Pottstown	1 King St	3.5	t	Burgers	1
5e95ac985fe8962527739a49198616ed	-3JFWNwRzoZyncPHyc6p2Q	Sixt Rent A Car	IN	Indianapolis	3230 E 96th St	2.5	t	Car Rental	0
897dfa596a16447539991bad756c767a	-3LGekWQ5iHMQO1a9_DDbw	Capitol Car Wash	NJ	Lawrenceville	1617 Princeton Ave	2.5	t	Auto Detailing	0
8b09791a84e38768078cf213d37067e4	-3Mc8R5c23FxrxlJn3ivww	Art's Skillet	IN	Indianapolis	8255 Pendleton Pike	4.5	t	Restaurants	1
64b7c45a90337ba9bf9771559a2fd985	-3Xl8nSBSjaPpftsSNyrgg	Taco Bell	TN	Nashville	324 Harding Place	4.5	t	Restaurants	1
6473446cc4cf1b1d8dc19bf78df2657d	-3YTjk_J0pmtcnaqrI-tAA	Tulane Lakeside Hospital	LA	Metairie	4700 S I 10 Service Rd W	2.5	t	Health & Medical	0
7590554276f4f7da5d2b450af9f28be7	-3Z9SadSY-w_ckVGQ0dedQ	Center City Towing	PA	Philadelphia		2.5	t	Automotive	0
3f3f948578d9137ff6cd6d95ce4d0fed	-3dkEoYgH8AlUtBMZvzUfg	Dunkin'	FL	Apollo Beach	6190 N. US Highway 41	2.5	t	Food	0
e947aebf0bb284f2e293252d2bfb36fe	-3e3CP3FFc-rvJj_-_airw	Penn's Landing	PA	Philadelphia	601 N Christopher Columbus Blvd	3.5	t	Arts & Entertainment	0
e6cab710245c57767edf31310cd298ef	-3hzdvAPJKolEru6xywWyg	Octopus Car Wash	AZ	Tucson	3410 N 1st Ave	3.5	t	Automotive	0
526d20425a7cd66e329f87c658c52639	-3k7-21VyAT9dfuvIuzz_w	Buckle	ID	Boise	350 N Milwaukee St, Ste 1089, Boise Towne Center	3.5	t	Shoe Stores	0
517f6cb8174ad81345d554c4263a153a	-3m_nXlyvdKAVNNmVirpGQ	Rana Halal Cuisine	PA	Philadelphia	3513 Lancaster Ave	3.5	t	Halal	2
b3a3830ef5ce1de55159dcc51bbdc7c3	-3trysUGJcygCRYpx8TIpA	McLaren's Irish Pub	DE	Wilmington	3211 Concord Pike	4	t	Pool Halls	0
4994f7cd791119d777b1a45f178dd993	-3vApQP60bigh7FGBZCQng	Rice's Country Ham Store	TN	Mount Juliet	12217 Lebanon Rd	4.5	t	Specialty Food	0
0bdf0f133956141d29fe75c170ddbb5a	-3w58iNJL_sZuT0Ozpz0yQ	Westshore Mazda	FL	Tampa	2602 N Dale Mabry Hwy	2.5	t	Car Dealers	0
ef074968c8924ad6943539cce93258e9	-3xX_IfttKjPJ792BOBJ-Q	L&L Hawaiian Barbecue	NV	Reno	5150 Mae Anne Ave, Ste 204	3	t	Restaurants	1
9ae54b69693171ca9de8b8187cde47e1	-42jRI5dhpbubYReeXPK2A	Tint Visions Window Tinting	FL	Riverview	6520 US 301 S, Unit 119	5	t	Automotive	0
385ec157298b78f791163ebb74eff0a2	-44U8OogWPPQk9NA6NZDqw	Comfort Stay Inn	IN	Indianapolis	7610 Old Trails Rd	1.5	t	Event Planning & Services	0
13c1b96cef73c69902c382e1df4084cf	-46lOITML86TZkk2fErq6A	Walt Whitman Service Area	NJ	Cherry Hill	700 NJ Tpke	2	t	Restaurants	2
cebb77c45ed6876e3dae1982d57eb817	-48kT0VfuM88w2NNOupj_w	Castle Garden Center	PA	Feasterville Trevose	1120 E Bristol Rd	5	t	Shopping	0
0a08286974c25f9ce50fdacf59d10f4e	-49YlJ2GGzgmQ71FX9gGyg	Pineapple Asian Restaurant	NJ	Berlin Township	439 N Route 73	4	t	Restaurants	1
9a2597dd012958e4fb038b738f6e8827	-4BvvVmFUNuUBQEL_3-zwA	Hickory Creek	LA	River Ridge	5819 Hickory Creek Rd	2.5	t	Real Estate	0
acf10b6a5e97c337599485da1d25ad8d	-4E0hSCldRJZLI-1cT38Sw	Smoothie King	TN	Smyrna	599 Sam Ridley Pkwy Ste 105	3	t	Food	2
92a53fd098cc696df7574caf36a79f07	-4G38D90ZA4cmU95nRIjLQ	Sunvertibles	TN	Franklin	4203 Franklin Commons Ct	3	t	Automotive	0
1278f9fee941179c21eb4a84e44d5a59	-4IoP43clvfZPjRlXu2LLA	Whit's Inn	IN	New Whiteland	1020 N US Highway 31	2.5	t	Bars	2
102f60c24db7aeb6d6cb0ccadbfebeb5	-4Iyrz-VY4a8eHpe_aiBaw	Elkins Park Medical Associates	PA	Elkins Park	8250 Old York Rd	3.5	t	Health & Medical	0
64826fe0a88da65fdf4d23f41ab22b5e	-4J6iW94f7qhnwmp4Z9bdg	Sunnyside Up	FL	Hudson	14148 US-19	3	t	Restaurants	1
bf46cabd951b5fbedb96993bb01bc540	-4OUczYnmTscaTNKexqLQw	Strongbuilt Plumbing & Air	AZ	Tucson	5450 N Camino De La Tierra, Ste 4	3.5	t	Heating & Air Conditioning/HVAC	0
cedd998cc61a17d33f0d9c229f65d911	-4UMCvj8E1PYseKhNfdoug	Candy Nation	PA	Pottstown	496 Lower Fricks Lock Rd, Ste 200	4	t	Candy Stores	0
98bed4098ceb0bb31a4a770277334519	-4UxcA0lUfURC-4pNsPRcg	Michelle Romero-Chavez, D.D.S.	AZ	Oro Valley	405 W Cool Dr, Ste 101	4.5	t	General Dentistry	0
fb4165aa8c4a52646d5e548edf51dbd4	-4VQum5gCgEfSZcFycmAHw	Create A Cig	LA	Kenner	3405 Williams Blvd, Ste 1	4	t	Vape Shops	0
c94d6bc950089e9ac3f8a56f851e905e	-4VeLIjYt2nTqekzb9AFGw	Abbottsfield Shoppers Mall	AB	Edmonton	3210 118 Avenue NW	1.5	t	Shopping	0
3c3e4389656c4bddfddd6f00790e861b	-4YFpu0_j69JJ6tXIwVLQw	AT&T Store	NV	Reno	1274 E Plumb Ln, Ste A	3.5	t	Shopping	0
e0095b10d07446fc299dd37b62b81b30	-4bCujgnMeYCu5RSmy0xPQ	Kennett Square Mushroom Festival	PA	Kennett Square	114 W State St	3.5	t	Shopping	0
71523a931fa98f1dc514d095884ddce7	-4gHyiiX6NKNqQ0DO8QhwQ	Sub Zero Nitrogen Ice Cream	FL	Saint Petersburg	2216 66th St N	4.5	t	Juice Bars & Smoothies	0
35670d1aa3f70ef62d407dcca4a853a1	-4mDMBfT6N0d-VIUTKVaLg	Heidelberg Haus	IN	Indianapolis	7625 Pendleton Pike	4.5	t	German	1
2f6f3f3f33952eb33b5fdcc78df8dd2f	-4qgeqxb2hKe3dUUH__j8Q	T&T Supermarket	AB	Edmonton	8882 170th Street	4	t	Ethnic Food	2
d172e1aa6cf65c54177293394aaa4e16	-4qjiD8Rk5yNDHM6H06A2Q	Little Plumber Girl	AB	Edmonton	10411 45th Street NW	5	t	Local Services	0
410324faade347cbbb31027a6ebc03bf	-4wykApCGL78JzWYICOQzw	Hardee's	MO	Bridgeton	10909 Saint Charles Rock Rd	2	f	Restaurants	1
f54a8df132f81216927185c549697ed8	-4x3pVUUsfWmKEilWKsOZQ	Dickey's Barbecue Pit	LA	New Orleans	6005 Jefferson Hwy	2.5	t	Restaurants	2
f39b61abaf61226f18ba7653259a4dfe	-4yNkadymIchAHauib7aog	Naturelle Salon & Spa	MO	Manchester	14278 Manchester Rd	5	t	Makeup Artists	0
410d02ae83b814db43a26c21729fd4d6	-4zs319riVyTXS9TkvGFHQ	Eurosport	ID	Boise	4448 W Chinden Blvd	4.5	t	Automotive	0
400890e2c8c3de8b7b196c7a89b4db9c	-54atFVRfQrMja7avLXSQw	Zoë Sky Salon	PA	Elkins Park	155 Yorktown Plz	4.5	t	Hair Salons	0
1334acbdb672dd44ff4af7a75cacf61f	-5DcSecinHF2snC4eLv8WA	JJ's Wine Bar	TN	Franklin	206 E Main St	4	t	Wine Bars	2
955e9cd171ffbb731f073dce753d8e4a	-5HAZGNFs5-MkwT1iwROkQ	Tim Moye Transmission	FL	Lutz	17414 Hwy 41 N	5	t	Automotive	0
83322b3d8fb405f700c8e6e7f39a3edf	-5JHievRko1tWNED4IdeDQ	Tucson Community Acupuncture	AZ	Tucson	2900 E Broadway Blvd, Ste 170	4.5	t	Traditional Chinese Medicine	0
45f96fe193803f4f0e9a5f089e302825	-5LzSdkohuiRPOLi0GGCJQ	Giovanni & Pileggi	PA	Philadelphia	308 S 12th St	4	t	Beauty & Spas	0
70cc7bf03177e6c0d66b388737933039	-5Rah4ZvWsDu4oilUZxhtw	World Cafe Live	PA	Philadelphia	3025 Walnut St	4	t	Nightlife	2
665f8d4046a5f5e801b9960a62e0d71f	-5SVdM5aY3rjGsQuiFAYjQ	Fritz's Frozen Custard	MO	Florissant	1055 Saint Catherine St	4.5	t	Food	0
d99a12eaa6d5e01fe4abd51e2d174823	-5UQGwUZWUhPi5pJlcwEYA	Ocean World	IN	Indianapolis	1206 W 86th St	4	t	Seafood	2
1744545dd4a6721cd9ef4fa27c920292	-5Xfp4_pojZjGgOevX4iiw	Algie Hailey's Barber Shop	LA	Metairie	603 Metairie Rd	4.5	t	Barbers	0
2cda805bdda187505bd2602b8f65e4fd	-5aEZS_W261Dc8-Hzw5OOA	The Wedding Shoppe	PA	Wayne	503 W Lancaster Ave, Ste 110, Eagle Village Shops	3	t	Shopping	0
5e675fe06dd9e87a22e9d4e2d91e6633	-5bqdX3ceIrFy0tB7aHsYg	Elliott Window Cleaning	ID	Meridian	3597 E Monarch Sky Ln, Ste 240	5	t	Office Cleaning	0
a42edb7d4b57009f23eb93bd2848cfa1	-5fXJjU1oeWnCHW5MPOuxg	Studio Flava	FL	Tampa	6630 Garsh Lp	4	t	Dance Studios	0
eb8986a527db17a8d4df3fdd75768fcc	-5ink0kIoVfuS5Zi_6QBnQ	Liberties Parcel	PA	Philadelphia	800 N 2nd St	5	t	Notaries	0
57a67131b9467cceda130e76e6f3a5f6	-5iuX3tPbwH5LpoWN9QhMQ	TLC Pediatric Dentistry & Orthodontics	FL	Tampa	6532 Gunn Hwy	4.5	t	Orthodontists	0
09f95aa84bd1ca7a75323633e5726243	-5ivHc7R7F_fHxTtxGvlgA	Mt Fuji Teppanyaki	AB	Edmonton	102-9940 137 Avenue	3.5	t	Restaurants	2
8339a5d4f8efef671fd99f9920af4410	-5jHKFePOVSVyrbh13DHnw	Doc's Coin Laundry	FL	Largo	11865 Seminole Blvd	5	t	Dry Cleaning & Laundry	0
498478713825e791876027beb80521cf	-5jh7Rgm_jP2SclLrZG80A	CeCe Boutique - Suburban Station	PA	Philadelphia	16TH St And Jfk	3.5	f	Shopping	0
fe89c7c3afc47127f17843095eafdaf3	-5jrwZnndGs9q3akdkJYJA	Rick Bronson's The Comic Strip	AB	Edmonton	8882 170 Street NW	3.5	t	Comedy Clubs	0
e87f1209d44c142503a87873db32c996	-5lDiH8QCNr-MEc_o5XzLQ	Buckingham Valley Vineyards & Winery	PA	Buckingham	1521 Durham Rd	4	t	Food	0
a6cd43bb5b6024ac955cfd50437aa675	-5psHqEISccHDdHaWF2-6Q	Pholicious	FL	Tampa	8027 Citrus Park Town Center Mall	3	t	Food	1
dc1deff3e8d641fd96342a22437931fe	-5qdNqCsREZCQpy9HU3sRw	Elsa's Alterations	AZ	Tucson	2713 E Vuelta Rio Viejo	5	t	Sewing & Alterations	0
c94fce11b493f659b60f1f7cb0baf9da	-5uzjjKUA-kt81j605d5Jg	Balance Chiropractic Health Center & Spa	PA	Philadelphia	112 S 20th St	4	t	Massage	0
14ed593a3b01ee88df8e737777d5bf78	-63k_0GxwhakB6vY7eNVYg	Idaho Central Arena	ID	Boise	233 S Capitol Blvd	3.5	t	Stadiums & Arenas	0
c59e17ca9196e44c6bac676c585b0a49	-63ytt5vkWof-M9NDGTkng	Crown Fried Chicken	PA	Philadelphia	1039 Spring Garden St	2.5	t	Restaurants	1
2de9c13371fc205e9db2dadb993d2eff	-6AjXJIUlbGSUohUzg9-iA	Liberty Bell Bicycle	PA	Philadelphia	1901 S 13th St	3	t	Sporting Goods	0
d8d8ef4ba93f74d1b8f7238d0653d4a1	-6E_cla4lotruNasIsCkxQ	CVS Pharmacy	NJ	Riverton	700 Broad St	2.5	t	Pharmacy	0
6dcc8638c715c39c94c218109cb094bd	-6JdVK-DHB4_43PEksbg1A	Rick's Reef	FL	St. Pete Beach	6712 Gulf Blvd	4	t	American (Traditional)	2
3ed433de0e248d98d90e8ff83f6e8ad6	-6L7ckMsebhvS_nk4wjhIA	Slice Pizzeria	NJ	Barrington	653 Clements Bridge Rd	4	t	Pizza	1
2e12a994d013d4b272d092650e6e7209	-6MEKOmFu6jckT3pruSxHg	CVS Pharmacy	PA	Philadelphia	3401 Walnut St	2	t	Drugstores	0
7ce58db46030f4a3469b4ff42e19db8f	-6RKk3sSh-PWB8VBfy4KnQ	Watersports West	FL	Largo	12900 Walsingham Rd	5	t	Shopping	0
eb9c0dad113ebe981472492ba322df54	-6UCpypxLrSLS17Jeev3Rw	Waking Girl	NV	Reno	316 California Ave, Ste 544	4.5	t	Graphic Design	0
15f5ba9c77b4f10f1d7ccef280fc6bbe	-6bmqSTgHUAJ2QTAn4tciQ	Clique Salon & Spa	NJ	Burlington	218 High St	3.5	t	Beauty & Spas	0
5082c983d9a02e636a4402f0165b8dda	-6eBL83GDj45MpRmiMN-FQ	National Auto Collision Centers	AZ	Tucson	1931 W Grant Rd	3.5	t	Automotive	0
6ad9e876d0245baed654047355cc273b	-6eomXaFuOSKPsUbk2A3xQ	The Crownery Chinese Restaurant	DE	Hockessin	228 Lantana Dr	3	t	Restaurants	2
093c947d8f83e0bf6d6296e54af68f10	-6jVwUuXC1-dyr2YRCEU6Q	Anis Hyderabad Restaurant	MO	Saint Louis	12637 Olive Blvd	4	t	Halal	2
71662538400383d0556467bf3b91db42	-6jvfSJGprbfBD2QrS9zQw	Mesa Produce	CA	Santa Barbara	2036 Cliff Dr	5	t	Food	0
0e5cbb3d538896a7a93279e29fd3ee76	-6jzxuJfK40kKNh9bZ4lfg	Conte Brothers Automotive	NJ	Cherry Hill	1415 Brace Rd	4.5	t	Car Dealers	0
13a08b56ab374adf9ab31b4148ba91f3	-6kIZWnXPuDC6JiQJ-A1fg	Starbucks	MO	St. Louis	6622 Chippewa St	3.5	t	Coffee & Tea	0
a9471c8cb65c782092a5005f063c0cad	-6kNhGurAbdNQanqbAaoMg	Imo's Pizza	IL	Collinsville	1600 N Keebler Ave	3	t	Pizza	2
459ac38607e023936035164765291ee9	-6mXhSbA_u1ofHiaNnplEQ	Calling All Dogs and Cats	FL	Saint Petersburg		5	t	Pets	0
e8c650c3eb83e4fc231d4f8f30c1c35c	-6nQZ-QCkAyNHdtaxOxDpQ	Bimini Juice Bar & Salad Bar	PA	Philadelphia	807 N 2nd St	4	f	Salad	1
86f28bad8af046256672014f433f64e1	-6nqH2tdNHQdqb8LvILlBw	Sushiyobi	TN	Nashville	1526 Demonbreun St	3.5	f	Sushi Bars	2
4e96387771d60f361be222adc34e98d9	-6osFx4NgFRHJ5NXqpHV6g	Campo Azul	TN	Nolensville	7240 Nolensville Rd	3	t	Mexican	1
a00bb560bded8d5486f63caf493e649b	-6qt8a52bBwMogqwZsooOA	The Boss Carwash	AZ	Tucson	850 W Grant Rd	4.5	t	Auto Detailing	0
00b54948d9357b43e9b4179a208b50f7	-6vtoe3VFedMGouTFnlnDQ	AT&T Store	NJ	Marlton	500 Route 73 S, Ste D-17a	2	t	Local Services	0
1e0593a23c47cdfed494ab2a735160d4	-6xTyv4rDlroQJBoww7y1w	Health Waters of PA	PA	King of Prussia	450 Drew Ct	2	t	Local Services	0
e55bdbb45d2a439d1e421783bffd6b8c	-6xYpkvG91ClVz31JjhJCA	Great Clips	MO	Chesterfield	16 Four Seasons Shopping Ctr	4	t	Hair Salons	0
81c8f8ff586fb218c8a3cef3ed69fbde	-7-VQmEgowG9o8u9qMv_aw	Hendersonville Nutrition	TN	Hendersonville	235 E Main St, Ste 320	5	t	Food	0
8db8a7815b7a9fc09d1d30391e0e15a0	-70_fKY04n-BJbItDIclVg	LOFT	PA	Warrington	1560 Main St	1.5	t	Fashion	0
567109d61f4d2d6fbad78bf272bdf69a	-70gmot_C918Aw_1_l5yeg	Edison Vacuum Company	TN	Nashville	1210 8th Ave S	4	f	Appliances	0
3f0778d172c45697c0ca83522f728d5c	-788YqeAedOZseDJOo7kfQ	Onur Food Market	FL	Tampa	1420 E Fletcher Ave	5	t	Grocery	2
5a0ba4b2d9fbafe8c8c3d84b7a2bc285	-78Va3llKcPbL6SW4is8lw	Mungo's Italian Eatery	IL	Collinsville	100 East Main St	4	t	Seafood	2
3521ce2891825976f1abd54860873e57	-7AGjO0qnOld_GZK9dNNkQ	Buffalo Wild Wings	NJ	Sicklerville	627 Cross Keys Rd	2	t	American (Traditional)	2
6ad32849f61018e81361d19783659f97	-7BCcSWikq0TAyViUFTUIQ	Les Schwab Tire Center	ID	Boise	1850 S Cole Rd	3	t	Automotive	0
2c6e90b1de874f2cb6284def86e30109	-7CqBmK0zxwyjEqa3LBVSw	Dairy Queen Grill & Chill	TN	Nashville	3404 W End Ave	2.5	t	Food	1
9f9002b0edb869d4a35b16d0e5d23141	-7GDqSUaXrpC8Ql7nDBxWA	B2 Bluefin	PA	Bala Cynwyd	401 E City Ave	4	f	Nightlife	4
74c1cfdbcdeb944637ed1957b29aa434	-7GjicSH_rM8JeZGCXGcUg	Double Decker	FL	Tampa	1721 E 7th Ave	3	t	Bars	0
6feceda8bcc8f63ea359e69b120df270	-7KnD-G4ZYi7-Xs4ZJAYWQ	Pizza Plus	NV	Reno	2005 Sierra Highlands Dr	3.5	t	Bars	2
3d4cec01e62f15d7b99a9651b4a821a2	-7KyK-QIAjFicDhpifwbPw	Mr Bar Stool	PA	Philadelphia	167 N 2nd St	4	t	Kitchen & Bath	0
a5b02caa4fddb00158670de3e8f08220	-7MoVXn7R2Rc9jrMVsK7pQ	De Colores Photography	CA	Santa Barbara		5	t	Session Photography	0
2e992fee4149d65e0f8a8ebf18d74a6d	-7QQMtX29fF6Lkf7lW-KDA	Sammy Tom, DDS - Uptown Dental	LA	New Orleans	8131 St Charles Ave	4.5	t	General Dentistry	0
b045eb9d493a670aa5df1157d22a1506	-7Rx5jVeQmlVoAU_oXrzew	McDonald's	NJ	Cherry Hill	24 W Marlton Pike	1	t	Burgers	1
3cafeb4686d7689b325673e08d448aa8	-7SlRxSWoLDB5YaYlcNpSg	Steelway Cellar Doors	PA	King of Prussia	290 E Church Rd	4	t	Home Services	0
52f0550bd1313c415a706ffd481f489e	-7TLTTVEq-huVr_SyCPywg	Labcorp	PA	Warrington	1432 Easton Rd, Ste 1F	4	t	Diagnostic Services	0
c4d2ebd90788e7319b64298f1186e4ec	-7UDKbg_8TL4LVuYR6Ooyw	Subway	FL	Clearwater	2451 Mcmullen Booth Rd, Ste 1	3	t	Sandwiches	1
051c16a8b30d1fad0f9f01e91b5cecc0	-7X-bU-zaD_h6k6FOyve6Q	Rocket Express Car Wash	ID	Meridian	1717 West Island Green Dr	4	t	Automotive	0
2f77fc4bca6df722dae87248a7a1edf9	-7ZTpN4KmfWotnu4rVV-FA	Best Food In Town Chinese Kitchen	NJ	Penns Grove	1 N Virginia Ave, Ste 1B	2.5	t	Chinese	1
7636a6e6468b50e27b63dbe4b6dc0b9e	-7_R1BNUukbvb97OMNmxnA	DoubleTree by Hilton Hotel Collinsville - St. Louis	IL	Collinsville	1000 Eastport Plaza Dr	3.5	t	Event Planning & Services	0
8b7ef9bc1991c8de97cf53816eb1f040	-7_Wl2UGiuA7I5Lh0lzdRg	Enterprise Rent-A-Car	MO	Ballwin	13750 Manchester Rd	4	t	Car Rental	0
1c7d1d6ff91595509719b7557be218a5	-7aDp7JsogemWTKOuZdNTw	Performance Footwear and Wide shoes	AZ	Tucson	5350 E Broadway Blvd, Ste 170	5	t	Shopping	0
26f3c38c6f76cd854cb6c9e5886b2516	-7caEbWfsQkV5UGCYAcPDw	Puff'n Panda Vape and Smoke Shop	FL	Tampa	4950 Northdale Blvd, Ste 102	4	t	Shopping	0
f4085084c13bdbfc6cb0c7d4bee68653	-7flYoBLv8jVcFZx7onsSg	The Highlands Golf And Tennis	MO	St Louis	5163 Clayton Ave	4	t	Golf	0
463708baff99b5db52487113a3d25f29	-7iiapq3BMer7eW-NRXd2w	Mandarin Express	LA	Metairie	3301 Veteran Memorial	2	t	Restaurants	1
fa7858f73b712f03a07da8316f7d54fc	-7kN5J6yiT3sZbsiDHquPA	City Wide Limousine Service	DE	Wilmington	6705 Governor Printz Blvd	5	t	Limos	0
186788053a87a261d2110d2132b7e901	-7pCvqW8TFs9nBEwlwqNcQ	InTown Suites	LA	Metairie	4409 Hearst St	1.5	t	Hotels	0
ddf7430de1144c29d98740a2aafe19ef	-7q6uXNmZzEUrK-r8n_FBQ	Antone's Plumbing	FL	Saint Petersburg	6412 7th Ave N	3.5	t	Water Heater Installation/Repair	0
2a5542ff09d6aba02e611080a227c6bd	-7q7v1jepdduhzJZjpB91A	Above All Aviation	CA	Santa Barbara	1503 Cook Pl	4.5	t	Specialty Schools	0
7bfe3b935b8241157e6ec3cacef1aaa2	-7sP9Iyk6XfXRawkcmwEng	Dan's Paint & Body	AZ	Tucson	3810 E 22nd St	4	t	Towing	0
d2b2987915184d3c285f79486e67acf9	-7wXZWnKe26iwJY_5z_AAw	La Fava Restaurant and Bar	PA	Glen Mills	1102 Baltimore Pike, Ste 101	4	t	Event Planning & Services	3
36ef4aa78339af7026b6ff1cb4b30ea3	-7zjvc_b1pX4TtM1q98aKw	Aqua America	PA	Bryn Mawr	762 W Lancaster Ave	2.5	t	Utilities	0
f88bbef46d7f64aee637df9f8fff0d10	-8-o6HKuTl1ZK0ooK8IyFg	Two Men and a Truck	DE	New Castle	83 Christiana Rd	2	t	Packing Services	0
ca425fab539ac6d8d617eff617d698df	-81BXpO5Fuk-RqCabS7LMw	Big Storm Brewery- Clearwater	FL	Clearwater	12707 49th St N	4	t	Nightlife	2
d46a565aa27fa7d716ce2e03a70db93c	-82x1eWBVWsPhNd1JGQdnA	Metro The Spa	MO	St. Charles	116 First Capitol Dr	4.5	t	Beauty & Spas	0
9a3d10c275cb497f6c526ba3f6b28306	-8562lttAp_PuLWpQXDdhA	Quinn's Pond	ID	Boise	3150 W Pleasonton Ave	4.5	t	Rafting/Kayaking	0
d4534284aef1294db086dc887b115c4f	-85Q5Uf_61afGuBERTY_pg	Anytime Fitness	NV	Reno	202 Silver Lake Rd	4	t	Active Life	0
4c1fb2ca787aef6d351d6407d95aa47a	-85kJMtb9wqNWDT8yLbitw	Starbucks	TN	Franklin	438 Main St, Space 168, Space 168	3.5	t	Food	0
9f0f64e6ee6b193d3c195bb4dff5b094	-86Z04IBKxhEQ17rCOkn8g	Smoothie King	LA	New Orleans	6600 Franklin Ave A-11	2	t	Food	0
d9e1a086bc676fae0a86a4138051d209	-8ADRlWtPByYJac00xbe7w	Berry Farms Animal Hospital & Pet Spa	TN	Franklin	5021 Hughes Crossing, Ste 150	5	t	Pet Boarding	0
44e72df8d9065315e330622d7169d1a6	-8QRV-C80eFO6m058-PK4A	Ashbridge Memorial Park	PA	Bryn Mawr	1301 Montgomery Ave	4.5	t	Active Life	0
c46bd4842e24a501a548ca5b8a7dde16	-8TVh4eZmbVV2N7GQUczjA	Idaho Potato Drop	ID	Boise	700 W Jefferson St	2	t	Arts & Entertainment	0
f977fe52ce90fc72a3a7501307495a49	-8VpP01AKfnt4wpT-8vgnQ	Boccella's Deli	PA	Havertown	37 W Eagle Rd	4.5	t	Delis	1
65ef29f0133a2a41c5e672adbaff7556	-8dM09lp35K28Qn8oaZPdA	Jerry's Automotive Service	FL	Saint Petersburg	1637 5th Ave N	5	t	Automotive	0
64f2e05d2e3338acde197f143b64c771	-8eEiP4nYZAifQH46OGf4A	Indy Irish Fest	IN	Indianapolis	583-599 W New York St	4	t	Festivals	0
c023f748b9835132f3f57ad69e5cd65c	-8f94QxhC2_BNjQ0AS8gPg	Handi Car	AZ	Tucson	1137 N Winstel Blvd	2.5	t	Taxis	0
716b4776b76129803d9f8b84d6803074	-8gGD85_jZvapnmb3EvU3w	Lew's Seafood Takeout Shop	PA	Glenside	2734 Limekiln Pike	3	t	Seafood Markets	2
04327b80eebb32ed403c82b9f7a453cc	-8i0zI-qgc0lSWEYqOk72g	Reimann's Paint & Window Covering	ID	Garden City	9165 W Chinden Blvd, Ste 104	4.5	t	Home Services	0
1fa03900bbb9fbf0b3257d32c0cd5a09	-8iCLoNY2Q52qWdGSZoDmQ	Le’vi Nail & Lash	PA	Lansdale	2333 Welsh Rd, Ste B3	4	t	Nail Salons	0
9c355178df0af8f8da0c815735aa9eed	-8jIGHKz1-Tnv2X85kxbvQ	Chins Wok	MO	Florissant	70 Grandview Plaza Shopping Ctr	3.5	t	Chinese	1
62d2e1d8461390e88d7897d850d31265	-8k9XXq_rfeq47JnRlBD4Q	Vivint Smart Home Security - Edmonton	AB	Edmonton	11203 103 Avenue NW, Unit 109	2.5	f	Home Services	0
172b6072dbb6e94eab92cf1ae4597466	-8lppXgxF5o0_F0cu-dXRA	Giant Food Store	PA	New Hope	6542 Logan Sq	2.5	t	Drugstores	0
cc240edd5e83839cca1c25020779e2ee	-8luB5pJ7d9UOoiF7wikkw	Cafe Du Monde	LA	Kenner	3245 Williams Blvd	4	t	Restaurants	1
fb77d098dd5c7410ee209b6068b01330	-8oIIpYJAXWg-G3glapMmQ	Festiva	IN	Indianapolis	1217 E 16th St	4.5	t	Nightlife	2
5c05c5cab755dc25db32737ffdf3a33b	-8tgRo69d_3WC-s1Rk2DUw	Sport Chek	AB	Edmonton	109 Street NW & Princess Elizabeth Avenue	2.5	t	Shopping	0
58d55260482238991de8d3e948ee0545	-8wGpH3gYkwHKLcpc78CcA	Walgreens	AZ	Tucson	9115 E Tanque Verde Rd	3	t	Photography Stores & Services	0
5dbcd28036a5cca44a77db1125f15030	-8wbH-eTreeURPGDJZu1OQ	Villas By Watermark	IN	Zionsville	7145 Anderson Dr	4	t	Real Estate	0
83149436c3f8e05894b2791da112c12f	-8xqG21DUzav7yIp5lS6jw	Roberto's Italian Restaurant	MO	Florissant	16 Mullanphy Garden Shopping Ctr	4.5	t	Restaurants	2
5c779e1820700466fd8a90c1d3e67bde	-981bIUN3Qt27CVwN46h1Q	JCPenney	FL	Clearwater	27001 US Hwy 19 N	2	t	Eyewear & Opticians	0
f26a7fe3504f6196af559263cdfaff84	-99CauTgdResVER5NvRTfw	Domino's Pizza	IN	Indianapolis	7940 Michigan Rd	1.5	t	Pizza	1
8a2d3a1588080096ddebd34a3bd01b31	-99aS7t1izJrDtgSUyvoxg	McNamara Florist - Geist	IN	Fishers	10106 Brooks School Rd	4	t	Flowers & Gifts	0
b0defd035f047c9b7870d7155b7bc4d4	-9Kxik9BRNkft5rPcVvSsw	Buffalo Wild Wings	IL	O'Fallon	1424 Central Park Cir	2	t	American (Traditional)	2
959ab0de0460104b38c92448d5e9bc9b	-9NmUeTphyS9Lq1o9MACGw	Grand Ole Opry	TN	Nashville	2804 Opryland Dr	4.5	t	Performing Arts	0
e0adf0eb11108bbfb1231436007b5a64	-9Q5Z8H1-Z1ZcO7L4nWwHw	Sassy Salon & Spa	LA	Gretna	2112 Belle Chasse Hwy, Ste 3	4.5	t	Beauty & Spas	0
ddff06060888f7d2750e55a11867b8a9	-9WXuHHFaFx5yGjkO67pDQ	Monsoon Vapors	AZ	Tucson	3936 W Ina Rd, Ste 326	4.5	t	Shopping	0
52d340c7a51a5726b26ef437f628ae12	-9ZAvA6YD603CyyPEJKM-w	3rd eye Tattoo	FL	Largo	13719 Walsingham Rd	4.5	t	Recording & Rehearsal Studios	0
7939b9aedeaef0d84659a2cd106c338c	-9ZNA22YhFlvTdLDYjvNdA	Cathedral-Basilica of St. Louis King of France	LA	New Orleans	615 Pere Antoine Aly	4.5	t	Landmarks & Historical Buildings	0
bb4f3850b24a21fa3baeffdc2df90ece	-9ZRs13H1dM5a6lgv0iRdA	Guys N' Dolls Boot & Shoe Repair	NV	Sparks	1845 Prater Way, Ste M	2.5	t	Shoe Stores	0
f244d294b2c3c1354caf02c1e6f067a5	-9_F6sRmPdlbQ2n6n1whAg	Sun Nails	FL	Odessa	17627 Gunn Hwy	4.5	t	Nail Salons	0
a3b8b5f012e005d44ff470e690b7181a	-9h2RsUE0-KEvfxyHcsWHQ	Master Movers	IN	Indianapolis	2130 Winter Ave	1.5	t	Home Services	0
c3664f2dea52bf688e9f64ca9d528018	-9i8lr1vxnoYrV_cmFkraQ	Cookie Cutters Haircuts for Kids	IN	Greenwood	1001 N SR 135	3	t	Hair Salons	0
3337d9877c50c15c3b7395068af8f69e	-9kg8ne9Nmw_6BbFqurAxA	Pasco Hernando State College Wire Grass Campus	FL	Wesley Chapel	2727 Mansfield Blvd	3	t	Education	0
6aab97b18b61e2247e07e4593943473c	-9kzNOBw2G4Yeq9Ld5OftA	Brilliant Landscaping	AZ	Tucson	S Kolb Rd	1.5	t	Home Services	0
fe2acff09a92d6f1a915040ab02c7568	-9lL4yFBX_7XVqUr8cwytg	C'est La Vie French Bakery	PA	New Hope	20 S Main St	3.5	t	Food	1
822c747ecaa73a0f3881373aaa685c89	-9n0NDe_pP1ZnrWr-lsDXQ	Ralph's Barber Shop	PA	Glenside	100 N Keswick Ave	3.5	t	Beauty & Spas	0
8c07307c8b3fbb356f7ede2611aa7282	-9r8nAzWyRSLxBWt8uQOdA	Hana Kitchen	CA	Isla Vista	6558 Pardall Rd	3	t	Vegan	1
9c30c584aa1f321dcdb333392de8ea9d	-9rRsa_9GTkSYkPdKa7T8A	Hollywood Cafe & Sports Bar	NJ	Woodbury Heights	940 Mantua Pike	2.5	t	Nightlife	2
3966d35e2e5c6b120225554bd87592e8	-9rlT26zg4gTp2WBP3Yu4Q	Fabrizio Salon & Urban Retreat Spa	DE	Wilmington	1604 W 16th St	4	t	Day Spas	0
dbe285fb95e6ae141f96e4eefe2a5335	-9u2TuWejgRDt-u-j1_bOQ	Raymour & Flanigan Furniture and Mattress Outlet	NJ	Marlton	515 Route 73 S	3	t	Shopping	0
2fc3b4fcadb64a33210348fcc7d5adcf	-9yzQQ0d_rcOD2CzdTNO_Q	McDonald's	LA	New Orleans	4240 Louisa St	2	t	Fast Food	1
4c96c60306eadf98c34fb4dcdf4d9a5e	-9zDI4h2dE3hFOpGFHB10Q	Road Crew Coffee & Cycles	MO	St. Louis	3172 Morganford	5	t	Local Services	1
7a2d4a24ea7e6f521a665d452d1e6cca	-A-5spZpPMjujSnG-Oag7w	Taco Bell	IN	Indianapolis	9755 E Washington St	2.5	t	Breakfast & Brunch	1
eaa0b62ea9b8b9b1ba6aef14340948be	-A-_4uZO5f8dRoChKhqobg	pH Craft Cocktail	TN	Nashville	1249 Martin St	4	t	Bars	0
98cae218aed78b6260a201706975702e	-A2OLubXDsMRPNN7LqohPA	Rollin Fatties	LA	New Orleans	1430 Tulane Ave	5	t	Latin American	1
4fb4c15cfd21d4eb0aac9c1848a382fc	-A4SLpg5ow8n0y4ITJ7Gkw	Sunlight Care	NJ	Moorestown	505 S Lenola Rd, Ste 111	3	t	Health & Medical	0
c037a42b388edae37669086b7d7fc45d	-A5MmVqvwTjGjgYzZBbqIw	Hazeldean Bakery	AB	Edmonton	9627 66 Avenue NW	4.5	t	Bakeries	0
60d3b3d53a9d0e4393fbdb3329476f79	-A64OWEh5bDXvzbkN4cFfg	CJ's Off the Square	TN	Franklin	218 3rd Ave N	5	t	Event Planning & Services	0
e93d3473b400656f92359b2c2f419e68	-A7I5CQcKkxH_CUyG3PVQA	On Deck Deli	AZ	Tucson	1303 E University Blvd	2.5	t	Restaurants	1
a541e99f21e3af7d99c27a918630429a	-AAODDlBwYz3Hcc5NpdN2Q	Cami Ferris-Wong, DDS	CA	Santa Barbara	1525 State St, Ste 201	5	t	Dentists	0
627b5fff97089cc4f0ef196bf1d3255d	-ALqLSTzkGDMscHdxA1NgA	Su Casa Fresh Mexican Grill	CA	Santa Barbara	1417 San Andres St	4.5	t	Mexican	1
13fef63706edebd60457a670e0b0ddad	-AMPRbkJZJcyIH_IuEreDg	A Manos Roofing	FL	Tampa	7853 Gunn Hwy, Ste 344	3.5	t	Roofing	0
e8016070d2f5a5c82d5f27a8e98c54b2	-AMeu_LMyFPTsa94IwvS4w	Penske Chevrolet - Indianapolis	IN	Indianapolis	3210 E 96th St	3.5	t	Car Rental	0
7ae81ad7fc81509479de2e57fae82d29	-AOtXkmNAMtx-Y2Kx0CiFA	Weintraub Alan M MD	FL	Tampa	4108 Henderson Blvd	2	t	Doctors	0
353062598e9669d7e9efb0502f46429a	-AQyGGLrejN1uLaJM-a6mQ	Dickey's Barbecue Pit	IN	Indianapolis	8624 Pendleton Pike	3.5	t	Restaurants	1
f9fa679d2c9d5c5b6d586851932c2fcf	-ATiAtTikuGuqvaW2O6tNA	Marathon	PA	Philadelphia	121 S 16th St	3.5	t	Sandwiches	2
68df79debd00610822f81f97c626a2dc	-AWclhh1_2VnqPylPgBU3g	Outback Steakhouse	FL	Tampa	10918 N Dale Mabry Hwy	3	t	Restaurants	2
2710631a21de61fe0301a7ffa237275e	-AYNJCQci8Tn0y0B_z1PAQ	IN Self Storage - Tucson	AZ	Tucson	6260 N Travel Center Dr	3.5	t	Self Storage	0
1d8cb9a2641f9c55096d958f1e1fbe3f	-AanHawaDlzWHQjrqRRWig	Au Bon Pain	PA	Philadelphia	1101 Chestnut St	2.5	t	Bakeries	1
b0998917607121471f2ef848ffe0ab36	-AaxZJ_I4rSFOBJbBz4SlQ	Hansen's Sno-Bliz	LA	New Orleans	4801 Tchoupitoulas St	4.5	t	Ice Cream & Frozen Yogurt	0
5e068c4ccc173b2aca0ccf9017b3209c	-Ac9pMylK3ZdZQ0jtO6bVQ	Interactive Academy	IN	Zionsville	3795 S US Hwy 421	3	t	Middle Schools & High Schools	0
ef6119ad1a7023f2e003a476f947db54	-AcmqwbO-h5kr7ki4r5dqQ	Directv Boise Dealer - Boise Satellite Tv and Internet Service	ID	Boise	1211 15th St	1.5	t	Internet Service Providers	0
2ff733cae2edb7ed622cb9e0d8ec13e3	-AgYybTLhispcYcoIV7E9A	Starlite Majesty	FL	Clearwater Beach	25 Causeway Blvd	3	t	Event Planning & Services	2
b1d19cc0b41c6fd9df57321dee8f5def	-Ah16__ceG91aXtrbkhkxQ	Suspiros Cakes	AZ	Tucson	5327 S 12th Ave	3.5	t	Custom Cakes	0
18938bb8f93402697c4f67ce169ef6a4	-AhpS4MUSdYWg8SwZpV6eA	Tokyo Express	AB	Edmonton	5220 23rd Avenue NW	2.5	t	Fast Food	1
58ce08a140ffb5469fea031d44ce28ae	-AjSXsdPtBhWl0kY1-QsoA	Optilife Chiropractic	FL	Tampa	8377 Gunn Hwy	5	t	Chiropractors	0
3c65dec8f9148454493ee5a7f8f5f979	-AoZTU1l5edf5DRGOQzhdQ	Tierra Linda Designs	AZ	Tucson	6732 E Kenyon Dr	5	t	Florists	0
d4a0935164534dd7424ad0281b089c75	-AwHpMr4p141Uw1ogOO9FA	Ideal Image Nashville	TN	Nashville	96 White Bridge Pike, #102	3.5	t	Health & Medical	0
be7b6b13a501a2a6d8fa0a34be6122e6	-Awb67JgBbySP4mQtOtNsA	Magic Nails	IL	Collinsville	501 Belt Line Rd, Ste M	1.5	t	Beauty & Spas	0
8a8fead9ffd6a76841682a231e9c5d98	-AxGGm4yvhedkmN1glW1Xw	Ming Kitchen	DE	Newark	150 Salem Church Rd	2.5	t	Chinese	2
a4d8ca10011bd19170645bf2dbdcb232	-AyTHdUwHI-u5vAuXhUpPw	Big Red Liquors	IN	Indianapolis	1067 Broad Ripple Ave	4	t	Beer	0
dd32ef52f532e4bab0d2ad18cd40b288	-B5LbC_57Vhu7wB3hcFZTw	Idaho State Museum	ID	Boise	610 N Julia Davis Dr	4.5	t	Arts & Entertainment	0
4d7d23c6129b38ca6c3c0f071cb2dc61	-B6XL-ZWsVHlAQyYcd3eEg	Joe's Crab Shack	FL	Clearwater	2730 Gulf To Bay Blvd	3	t	Nightlife	2
c0521aa88f14c57ef875a48a8fac753d	-B6fyJ8PoAMr_mH5VGaPjA	Percheron	AZ	Tucson	S 12th Avenue And W Irvington Rd	4	t	Restaurants	1
d5e5e492a41086f946bf4d38917cb262	-B7E8MFb47FoGcp25lXgxw	Joe's Grille	IN	Indianapolis	6645 E 82nd St	4	t	American (Traditional)	1
cdb5b88aa6e9243cab69aef750c3c4d4	-B7m-EJ8Moe6pSqMEqAVEA	Firestone Complete Auto Care	FL	Tampa	5505 Hanley Rd	2.5	t	Oil Change Stations	0
9f4eec097079df92821cfcd609e00e77	-BB9Xn-ak_23FxVEWI5Y8w	Best Smoke	FL	Tampa	2120 S Macdill Ave	3.5	t	Tobacco Shops	0
7dde6a8d089a61dbcae5421d6fa5885f	-BDSQ7COGF0tcbWJRkTIZw	Volkswagen Of North Nashville	TN	Nashville	2431 Gallatin Rd N	2.5	t	Auto Detailing	0
ddeeabbd4c83aef0ac3b5d0c49c0de38	-BFrwPGCH-22kRPvFrFk4Q	Jumpin Janet's	ID	Boise	574 S Vista Ave	4	t	Nightlife	2
6ec60679be021ee9e46446612f9e7771	-BH9haqiUB4AHw2pw2u51w	Public Storage	MO	St Louis	1550 N Lindbergh Blvd	4	t	Local Services	0
a8780fe3ee63ac4703e163466ce6212c	-BHSeNtP6CoErp30iGDxPg	NTB - National Tire & Battery	MO	Saint Louis	3144 S Kingshighway Blvd	2	t	Shopping	0
a61c2955b87b4eb5b76772ad3923ad3a	-BKUma4mz8uqH30nfOUiyQ	Supercuts	FL	Wesley Chapel	1924 Bruce B Downs Blvd # 111, Wesley Shoppes At New Tampa	2.5	t	Shopping	0
5b25787e94764a6622bb463bba8327b5	-BLKZfw-FX7602K59OpBgg	Subway	TN	Franklin	1203 Murfreesboro Rd, Ste 501, Alexander Plaza	2.5	f	Salad	1
d7daad6e39a833764c049791a6a5aebc	-BLhAShTxDVYHjmDaAV0Tg	Deans Electrical Service	FL	Tampa	15433 N Florida Ave	4.5	t	Home Services	0
52500ea49c7dd882bbd8feeefe1a91eb	-BPvsLwU9XqGRD275rEpsw	O'michael's Pub & Grill	ID	Boise	2433 N Bogus Basin Rd	3.5	t	Nightlife	2
121d377a46364e6358bb8482872a62f2	-BWNwPx6dtSRXXqFnCgO5Q	Q's Billiards & Eatery	ID	Boise	6570 W Fairview Ave	3.5	t	Pool Halls	1
733e154414b872bcf148beccc72fcc8c	-B_2jHrwV2nWNqdoWtBC8A	RIZE - Indianapolis	IN	Indianapolis	2721 E 86th St, Ste 120	4.5	t	Breakfast & Brunch	2
87a4eaba275cb1c352e0cde35436376a	-Bd4I7Zy12CRq-eGHk_T9w	T J Maxx	FL	Wesley Chapel	6035 Wesley Grove Blvd	3.5	t	Shopping	0
0a35b34c9769203b87ddb09dbb4b5442	-Be75AsLHhBrrDYZwfwSCA	Gutter Gurus	PA	Philadelphia	431 Rhawn St	2	t	Roofing	0
87e73c3d5cafb9a9743f4f578bb25a7b	-BhSR6dAry5-2x3ndjX_9w	Meister's Barber Shop	PA	Philadelphia	1810 E Passyunk Ave	4	t	Beauty & Spas	0
33a2b060500e13775ad4afd7245df1e3	-Bhoyo7LL97tgt9Hze0Saw	Colombian Bakery	PA	Philadelphia	4944 N 5th St	4.5	t	Bakeries	1
c749edfc4e1dae861eedd1bed6fddcc6	-BjiftPB0ZIFL-7OzE7Xgw	Pet Supplies Plus - Clearwater	FL	Clearwater	1500 N Mcmullen Booth Rd	4	t	Pets	0
42958064e2c5ee319be489e15ac9ae7b	-Bl2AA2Ujp1EBp0hEw6sIA	CVS Pharmacy	PA	Philadelphia	1046 Market St	2.5	t	Shopping	0
7416bd37b62bbd8d79f2150bc385358f	-BljPVosg2GY5YH5OrYzPw	Oren's Automotive	CA	Santa Barbara	227 Gray Ave	5	t	Automotive	0
d236385bb7f2747147dcaf5a85f648e4	-Bmj57EnUH2MsXRnJCG95g	Red Truck Gallery	LA	New Orleans	938 Royal St	4	t	Art Galleries	0
7a4d40b4c758fadf5681064a5651f60b	-BrBeANfeI5Ct1Pw1o1lLw	Fabulously Clean House Cleaning	ID	Boise	10480 W Garverdale Ct, Ste 802	5	t	Home Cleaning	0
7002f0dde70a91ed524dd453700326e6	-Bsw0AjWemVa8D_7g7-9Kg	Bbc Asian Bar & Cafe	MO	Saint Louis	243 N Euclid Ave	2.5	t	Bars	2
09af36903a86a63284560e64d4c0fea9	-Bu-aR0R7vtEwoouiLt3jQ	Williams-Sonoma	IN	Indianapolis	8702 Keystone Xing, Ste 145	2.5	t	Food	0
3df65e6538a8afef62fb8bfa8c0af4e5	-BvpRtFulI1rUkXEOXX3Tg	CrossFit Roux	LA	Jefferson	3511 River Rd, D	5	t	Gyms	0
9dcef356c60fb3854e54ccacc5bb0a5d	-BzW8aCGAQp4M5fnNGD0PA	Now Care Urgent Care	FL	Plant City	1009 W Baker St	3	t	Health & Medical	0
ba7c88c6a3c9ea1571299372e6803c75	-C-b1o5k85Er9EH44CjjcA	NOLA Dermatology	LA	New Orleans	6042 Magazine St, Ste B	2.5	t	Dermatologists	0
570e0051bbd301cb474fd271c882f4c3	-C0DXAsxofWlGIcY1y-edQ	Church's Chicken	NJ	Lawnside	210 White Horse Pike	2.5	t	Chicken Wings	2
61a2eb7f55405f8363e526c240f10a73	-C0I0bSrWz2pO_FHhvt4uQ	Harbor Freight Tools	DE	Newark	61 University Plz	3.5	t	Hardware Stores	0
93c4768670ff7f14f59962160f5f2f98	-C3uMHgUbV0LxV0rJ7z6EQ	Baskin Robbins	AZ	Tucson	904 E University Blvd	3	t	Restaurants	1
0dc2d842d5fc7ad7b0970e28e2a9a784	-CC4GaKGzXH8PmjhBfx6Pw	Great Clips	TN	Gallatin	1483 Nashville Pike, Ste 502	2.5	t	Hair Salons	0
a984fe0b27aa54b806f5c64299cc68aa	-CFbp2G4bW67yQd8hOmKNQ	Indy Vapor Shop	IN	Indianapolis	4930 Lafayette Rd, Ste C	4	t	Vape Shops	0
09f00b914e48fc0b1af30471383d272e	-CGp5Ix4u_Mt45nrWvHSaQ	Motions Dance & Fitness Shoppe	PA	Drexel Hill	5050 Fairway Rd, Fl 2	4.5	t	Dance Studios	0
3b392c6920fc7b6688f0477896554501	-CIZAVxbJ9RDWl9Xx9kzOg	Deeper Than Hair	PA	Philadelphia	5613 Walnut St	3	t	Hair Salons	0
e0226622256daed4bbc06c9de307db45	-CR3TrQNQt16sZ0rqzXa1A	DXL	IN	Greenwood	723 US Highway 31 N	2	t	Fashion	0
9808f664a624989573743bff3bd36837	-CRjqZ4GxZ6lIa_qMj7-yw	Spring Chinese Restaurant	PA	Philadelphia	3739 Lancaster Ave	3.5	t	Chinese	1
31d08f657d15e6e751f4fae14fb6205b	-CSlBMC5C7r8n02DLTw6kQ	SoulSpa	NV	Reno	540 W 2nd St, Ste 5	5	t	Eyelash Service	0
60eb305f5025fe905bf267f6e56c0ab5	-CTXNz_zxEqh47huMyk1WA	Bronco Towing	AZ	Tucson	3063 N Alvernon Way	4	t	Roadside Assistance	0
ebd03b7092267cf6335c386b2161f47e	-CUNigRN0KdjCcsPAgHXJg	Mattress Warehouse	PA	Willow Grove	2524 West Moreland Road, Space B1	3	t	Furniture Stores	0
740c03027eb9c4100e2282b9803f3d33	-CUxLDv32dbVQm0ji_6dZA	LV Nails	NV	Reno	1155 4th St, Ste 115	3	t	Beauty & Spas	0
20b262456dba7e12710bf57765979aa6	-CX8deTmT37DgG20_joBEA	MossRehab Elkins Park	PA	Elkins Park	60 Township Line Rd	3	t	Physical Therapy	0
eda72e5e985f7e41698328d4cf26d691	-CZfI8LpceYi08tuzAiXvg	Gulf to Bay Fence	FL	Largo	14042 66th St N	4	t	Handyman	0
e2f5b0fad085d2133761b48648f9847b	-C_5RtXY4iIoztzIYVqMSQ	Greek Gyro Restaurant	TN	Nashville	244 5th Ave N	3.5	t	Middle Eastern	1
e8c79fa708e1d099023f73b6f4e3b5e2	-CaThgbl_rUDbXuizqPsAA	Goldsmiths	NJ	Lambertville	26 N Union St	5	t	Shopping	0
9d6c64008ccbbf336d8c6ffe99af65db	-Cb5aGgM30_NB_wsJ_E3AQ	Paul's Glass & Mirror	LA	Metairie	513 N Causeway Blvd	4	t	Glass & Mirrors	0
0dc059e366004431dced7e366870aa03	-CbBGlrmddJsaruk6LdI6A	La Placita Cafe	AZ	Tucson	2950 N Swan Rd, Ste 131	4	t	Salad	2
f3390e02f6f6389eb500b1bd3d423661	-CdD6FRRWFeeNIYklWIK5g	Desert Curls Studio	NV	Reno	9610 S McCarran Blvd	4.5	t	Beauty & Spas	0
b013e0e45c58e8563c4b5140cb9c7651	-Cf4TdTeHqdk3ZmK9_4p3w	Nobility Nail Salon	PA	Philadelphia	7590 Haverford Ave	3.5	t	Beauty & Spas	0
8512d45d3145e23638672038abc56271	-Cg7YHZruPxmj--xoefNvQ	Bin There Dump That	MO	Brentwood		5	t	Local Services	0
a7c7c77715ba0fdc0102f32f35bc7896	-CiuESq1Pb0_x2TGi74oyg	Villa Pizza	NJ	Burlington	2200 Mt Holly Rd, Ste 12	4	t	Pizza	1
95fff61fdee90781bec8e8314e8b4222	-CmqoK12gnomrCA9EhbTpw	Family Tire Pros Auto Service Centers	IN	Lawrence	5801 N German Church Rd	2.5	t	Automotive	0
c54df54e0e543aaa42d89fce4363b7d0	-CoVlGcw8nOmkp_ASc_DIQ	AMC Broadstreet 7	PA	Philadelphia	1600 N Broad St	2.5	t	Cinema	0
842e4c51988f95bb5c1f8ccf6d08d271	-Cof8kRTgMxEESOqBBTE-A	Hilton Garden Inn Boise Spectrum	ID	Boise	7699 W Spectrum St	4	t	Hotels & Travel	0
694f032046e89375bd0ad1cc0800f775	-CuCli6mf9k4ReagRzbZbg	Pavilion Crossing Dental Care	FL	Riverview	3711 US Hwy 301 S	2	t	Cosmetic Dentists	0
d549e44087f938744d2cb002f6dd840e	-CvjeIt8CMUMBRnikhHCDg	Country Skillet	FL	Clearwater	2839 Roosevelt Blvd	4	t	Sandwiches	1
eb9fd9937509fc4113993c3e59a93bae	-CxtqJCjNkUclBiclhfmbA	Wiethop Greenhouses	MO	Manchester	2463 Barrett Station Rd	4.5	t	Nurseries & Gardening	0
7f49f092bdeae41f35c9800a614a7e4c	-Cz1zBt_t8CwNKppk3rlTQ	Case Selects Wine & Spirits	TN	Franklin	3046 Columbia Ave	3.5	t	Food	0
e3556ca9abfc19ab60f3aebfaba44d0d	-CzWDbhWlGRYGQpzXNsXCQ	Geist Auto Service	IN	McCordsville	9941 N 600th W	3.5	t	Tires	0
f3c68ebc5b5fece3ea83e4bec223ce6c	-D3EniQXfbwk8rZqjWvEaQ	Lorrie's Alterations and More	NJ	Collingswood	816 Eldridge Ave	5	t	Local Services	0
e1a25f73dbb36e98a6198b1114512b89	-D6e48MuV3X_8WovFoOvUQ	JOANN Fabrics and Crafts	PA	North Wales	1200 Welsh Rd	2	t	Art Supplies	0
77be72fe08443c77f6e307074806ce0c	-D7Vo2CuNfBE-vwsOyVCFg	East-West Animal Hospital	FL	chicago	1524 Land O Lakes Blvd, Ste 101	4	t	Pets	0
91cf11dd88af222e43699ee682f22b86	-D8eD37Ahq3SbLBTuGG6Xw	Meijer	IN	Indianapolis	11351 E Washington St	2.5	t	Bakeries	0
07be687f09f7b490d02cdf314c9a27a2	-DGsnMlRrR_tv8avrpQLQw	Sam's Morning Glory Diner	PA	Philadelphia	735 S 10th St	4	t	Breakfast & Brunch	2
1e13763340a0c5e28f095f008c903b12	-DHVZZ0OLrBGVS0UAzkmDw	Cash Canada	AB	Edmonton	9203 34 Avenue NW	2	t	Pawn Shops	0
19d96c1e5494cdc721d7e528bfab7f9e	-DHwIpXvOsJFqYuo585eOg	Red Robin Gourmet Burgers and Brews	IL	Edwardsville	6699 Edwardsville Crossing Dr	3	t	Hot Dogs	2
45631c7aa22e506262d63e9b441a9e94	-DJNo-yFXyFzzE5OHy7nXA	Southern Steer Butcher Clearwater	FL	Clearwater	30214 US Hwy 19 N	4.5	t	Butcher	0
fe32fe7e294c605b5d34616d0f0ec551	-DLx98kCD0kf8wuBeS_RUg	Aritzia	AB	Edmonton	109 KingsWay Garden Mall NW	2.5	t	Fashion	0
640ceaebfafee0a55d022ddd52e7f2f1	-DXNvQLhKwunHzg8OjkwXA	Northeast Auto Service	IN	Indianapolis	5155 E 65th St	4.5	t	Automotive	0
88ddfc2b6e7559ae9005ed4fc039a29c	-DXnU-mJlRAz6K-Kmj2sfA	Davis Island Dog Beach	FL	Tampa	1002 Severn St	4	t	Parks	0
214ea38d888b93046cc670240552d662	-D_3emciINpjvYXsHCf8OA	AKA Rittenhouse Square	PA	Philadelphia	135 S 18th St	4.5	t	Real Estate	0
e652a7fc915f3026e350586a1ae1646b	-D_L4GHXJQvy2wv0RkrupA	Church's Chicken	MO	St. Louis	5720 S Lindbergh Blvd	2.5	t	American (Traditional)	1
f85f2fd8802da46522491b470a9916cc	-DcAq3aOYlMTM0vzOIAMMw	Cedar Hollow Inn Restaurant & Bar	PA	Malvern	2455 Yellow Springs Rd	3.5	t	American (Traditional)	2
7e788da396df7d96d1c1c45eeef6b3a7	-DcaNCi-C2ndtl6UzrWe1g	LC Mount Juliet	TN	Mount Juliet	1125 Westwood Blvd	3	t	Home Services	0
210714230c9751e136cc9759bdb98540	-DffuTBxcKochiDa4QKPwQ	Domino's Pizza	PA	Glenside	538 Mount Carmel Ave	1.5	t	Pizza	1
9143349c4cdccdb6f64aa90877f4a1c8	-Dg2pJigtydnPUUW5XBamQ	Dogs 'n Frys	MO	Florissant	503 Paul Ave	4.5	f	Restaurants	1
2af544808dc0f1b1de6774d86977e094	-DlF6neBa1HKx7aFi3ZxOg	Reinette Cafe & Patisserie	AB	Edmonton	301 Woodvale Road W	4.5	t	Coffee & Tea	1
e6d3e78ab1bfa75fc2811ac348ed78d5	-DnuxdcataKWVrxzGAlj2g	Ice on Whyte	AB	Edmonton	Gateway Boulevard	4	t	Arts & Entertainment	0
a6ac74ab80be4a83f4b7531b7408b5e5	-Drxllb26AyLmrklrto52w	Jefferson Indoor Range	LA	Metairie	6719 Airline Dr, Ste B	4	t	Gun/Rifle Ranges	0
1a8be9ab681af5d3917e86dd8a2989f8	-DsC3cvCBEy_FNJ7U-i9zg	Ruby Tuesday	IN	Indianapolis	9106 Wesleyan Road	2.5	f	Restaurants	2
7d5b77c65e63478f187b1ec76d26856d	-DumQktH8vwlIiye-HD3-w	WHOLE Aveda Salon Spa	FL	Largo	940 Clearwater Largo Rd N, Ste 101	4.5	t	Waxing	0
61dee7ec39c505b7bbc78ee5905ac18d	-E-REn_Rgokr3BkDIoZMgg	Renown Health Urgent Care - Damonte Ranch	NV	Reno	197 Damonte Ranch Pkwy, Ste A-B	3.5	t	Urgent Care	0
92d37dd0e041aa800227ae8fb7f791c5	-E0TZWKHz2y1Z_ZsYqWpag	Sonic Drive-In	TN	Mount Juliet	713 South Mt Juliet Road Providence	1.5	t	Food	1
034e1a1cdd904fa7be052b636dd004c3	-E3vzsWpDT_MuQY591pPSw	Oil Express Fuels	PA	Upper Darby	600 Pontiac Rd	5	t	Home Services	0
e46950ad298d1cd245e1af88421cebd0	-EAUflIYeDktN8f7wHpHOg	The Tailgate	IN	Indianapolis	8028 S Emerson Ave, Ste V	3.5	t	American (New)	2
d6cb6c6c62684c5b033cf496c2015a55	-EEtnHdSUwHEq_oll_BhFw	Manny's On the Bay Plants	FL	Tampa	909 W Hillsborough Ave	4.5	f	Nurseries & Gardening	0
f24cfd97bb4ee3d0ce08796e90df5638	-EHrU_DwtX2Jv4NbAMppTA	Yummy House China Bistro	FL	Tampa	2620 E Hillsborough Ave	4	t	Seafood	2
de9e5a6333fb22f3cafe4b97f1aefe90	-EKgs6Dl5Ft2Y0bEhYPZgg	Royal Palm Massage Therapy & Bodywork	FL	Tampa	3965 S Henderson Blvd, Ste C	5	t	Active Life	0
5b8a5330e519612c1034d914d4772448	-EOYW4CqbTpsXBiC2Ww8gg	Paradigm Roofing Group	ID	Boise	11523 W Fairview Ave	4	f	Home Cleaning	0
d5ec714f42a911bfe8066347f598bc2b	-EOlTGHfMPiB7GehuuayJw	Sam's Club	FL	Tampa	15835 N Dale Mabry Hwy	3	t	Gas Stations	0
12ae62b4f4adb39fbb7f89a4b7b4af22	-EZ84vTWjXnQCeE1-qVuSA	Bojangles	TN	Smyrna	1060-1098 Harold Lee Dr	2.5	t	Restaurants	1
a3b1023d21f2fa79bc5cadb7154ab218	-E_abFaS0XdRE4tQopbjFg	Barkefellers	IN	Indianapolis	8151 Country Village Dr	3.5	t	Pet Services	0
7e766c987100a5673299970a7f7166c5	-EcU2GI1oaV6kYdMUwgt6A	William Heritage Winery	NJ	Haddonfield	127 Kings Hwy E	4.5	t	Wineries	0
5bfcc167c36d99894130b5dcf4933d55	-EfqPXlwRwegck9uNLHadg	Nick's TV Repair	AZ	Tucson	5445 E 22nd St, Ste 117	4.5	t	Electronics Repair	0
57c302e1ab9f400f2c08c705615c3acc	-Ehi8QSA0uDTy3_ZeCADNw	ABS Air Conditioning Company	FL	Clearwater	21933 US Hwy 19 N	1.5	t	Home Services	0
7c74f709d4a882fb94a11c7e43cc8e61	-EiVVg6mJMzzr13_j8PNog	La Oriental Bakery	FL	Tampa	3117 W Columbus Dr, Ste 203	3.5	t	Bakeries	1
f11660123be8c849b9a935facdc35fb6	-Em2RqlmPqWJSwUMekKNHA	Dave Maks - Florida Executive Realty	FL	Tampa	14007 N Dale Mabry Hwy	5	t	Real Estate Agents	0
7abd2023f3870c2a50fd99a2a84a66bb	-EoaB87gPD41BM67j1fGCw	Cheerleaders Gentlemens Club	NJ	Gloucester City	54 Crescent Blvd	2.5	t	Adult Entertainment	0
6b52f52af94d9efa165760efdc21d739	-Et_AB_ZBMj6EoxE_f5veg	Feather Sound Smiles	FL	Clearwater	2325 Ulmerton Rd, Ste 27	4.5	t	General Dentistry	0
9296a217d5fcb2c202a5db085fe64929	-ExvxN1QHx4efMLm6PxJ4A	Clean Juice Carrollwood	FL	Tampa	13138 N Dale Mabry Hwy	4	t	Acai Bowls	2
1a5261efe3d93b6de628eb239a73e796	-EyRrBY1d-EQZrTIXWH4BQ	Spa Guy Dave	NJ	Pennsauken		4.5	t	Home Services	0
84828ffa5f4669d5c3891580d26e7e40	-Eyt2U9zfgp0Kqgj-CjPDg	Miraval Arizona Resort & Spa	AZ	Tucson	5000 E Via Estancia	3.5	t	Hotels	0
0db29a58b1a3f530797c2700f953efdd	-F-u1j8QhY-080G84-HYXQ	Nashville Pet Spa	TN	Mount Juliet	12007 Lebanon Rd	5	t	Pet Services	0
258168092288771c14e813a9e8ef6866	-F04D8Q5oACUCW_zEMkS1A	The Giving Tree Daycare+ Preschool	PA	Philadelphia	232 N 22nd St	4.5	t	Preschools	0
2736b8ac4712085fd798de754762c3d2	-FGYj3d_J454lAopIVRsWw	Carisma Windshield Repair	PA	Malvern	617 Lancaster Ave	4.5	t	Windshield Installation & Repair	0
a081ac3c813153ad874d6d84ab53b2ad	-FHnftV0XucOTUcPpLftog	Experience A Hair Spa	IN	Indianapolis	8610 Madison Ave	4.5	t	Massage	0
611378ab573a2c6ca9fafa42127a5552	-FHupA0HcLv3uCGAgK7khQ	Salon Sanity	LA	Gretna	1700 Belle Chasse Hwy, Ste A110	4.5	t	Cosmetics & Beauty Supply	0
a6991111dbb9c1ca507e611a0d208d95	-FIYPnxsg3kuHXx46zY18w	Denny's	FL	Tampa	5603 E Hillsborough	2	t	Breakfast & Brunch	2
15dc9c3e1206a5c07c6ae92842d336c5	-FIrK_kbVHkjNGHrBNOudw	J&J Exterminating	LA	New Orleans	416 Commerce Point	2.5	t	Pest Control	0
b6d0b01d7774db44ce9776cec7df24c2	-FJOhbe8f9Bzpvnq3qbyFw	Feasterville Awning Company	PA	Warminster	210 Camars Dr	2	t	Local Services	0
1df40235c49cd2985e68ad7f6dfdcae8	-FKVxYp6GWcQjG8t2DC7vw	St Louis Pizza & Wing	MO	Saint Louis	4237 Bayless Ave	2.5	t	Restaurants	2
26ce6701f2e6c7ba8d22d8c2884e69e6	-FM4CxOg4XXmX_Ebky_SiQ	Finch & Fork	CA	Santa Barbara	31 W Carrillo St	4	t	Breakfast & Brunch	2
32a6dd70bac70a097c718e2dd4b8f294	-FPHImCrh555pkxNetpreA	BRU Burger Bar - Keystone	IN	Indianapolis	8711 River Crossing Blvd, Ste 150	4	t	Restaurants	2
2ea057d01f92eb49810f380f6daa03cb	-FQ9DUznwvhX7xH5aERbqw	barre3 New Orleans - Downtown	LA	New Orleans	611 O'Keefe Ave, Ste C3	5	t	Fashion	0
e7a4f4965fb0b173e1e2be1d2b3c56a8	-FRCxjoMJUU3kgm2aAsDwA	Capital Health Regional Medical Center	NJ	Trenton	750 Brunswick Ave	2	t	Health & Medical	0
44cab96a0ab084ad7f4d5fbba2a12875	-FRHYI6doGCjIsXiKHkUqw	Deja Vu Cafe IV	CA	Goleta	966 Embarcadero Del Mar	2.5	t	Restaurants	1
8569c22e93dbc281128eff3520827ec4	-FRoQzVedsAKxJdQgMGqmQ	GameStop	NV	Sparks	171 Disc Dr, Ste 103	3.5	t	Books	0
0c00f68efb50688d169fafa834082a66	-FSNRWP_3twzsH-qliHcZQ	Starbucks	PA	Philadelphia	3400 Lancaster Ave	2.5	f	Coffee & Tea	0
a9da28b2efcd9240bf36cbe0726337c9	-FVjMP72oLEDuiP-8gb2dA	Indigo Massage & Wellness	MO	Saint Louis	1901 Arsenal St	4.5	t	Acupuncture	0
1e59db149912771c23afa69da65ab552	-FXxCFnPPya9o5_8wAVSGQ	Mondo	LA	Kenner	1 Terminal Dr	2.5	t	Restaurants	2
29a2c89b711ac38e2186ea69b463cc40	-FYgaeBm9xNhF4_m8bCC0A	Cravings	MO	Saint Louis	8149 Big Bend Blvd	3.5	t	Event Planning & Services	2
4a82005bfcc3a413fc963951ec045864	-FZYb_CFhjOZIVGj1tRB4w	Embassy Suites by Hilton St. Louis Airport	MO	Bridgeton	11237 Lone Eagle Dr	2.5	t	Hotels & Travel	0
2bf92ecb784dc720b8a92c39a50952ee	-FasKNAqishyfjAarVgJtw	The Hut Bar and Grill	FL	Madeira Beach	195 Boardwalk Pl E	2.5	t	American (Traditional)	2
aa4105015f5a34af6bc1afdfe3861ca3	-FbTCbFUAE61n9bwdfsFIw	Babe's Tavern & Garden	MO	Saint Louis	3215 Ivanhoe Ave Rear	4	t	Pubs	0
4e658fbd682ee4ec6c940b71d2d0f4a5	-FhCAeaH2redSYlr130TpA	Alenco Fence & Lumber	NJ	Medford	167 Route 70	3.5	t	Home Services	0
e95fcf3bc8350f65e0cf4c9b8b339691	-Fj5RVRiaUiMzaPGrfXNuQ	PROSE - Franklin	TN	Franklin	4031 Aspen Grove Dr, Ste 126	4	t	Nail Salons	0
80c3a63e662924cd167479d888b9a47b	-FkOGy1AP9LXuoeqZpp06A	Lap of Love Veterinary Hospice and In-Home Euthanasia	FL	Lutz		5	t	Pets	0
5df9174f05a797694cfa1fbcb8d4b5e0	-FlSjORFdUUo1WMKeh9h5Q	La Reyna De Michoacan Ice Cream	FL	Clearwater	1949 Drew St	4.5	t	Food	0
dc874aac382d831f626011f1d563e58a	-Fm05tmJz_10qOkL6JAsmw	Monroe Carell Jr Children's Hospital at Vanderbilt	TN	Nashville	2200 Children's Way	3.5	t	Health & Medical	0
be2765ef40cb53ae83f0f81b2c44d933	-FplUfMbM6YNKtwppNddxQ	Jilly's Cafe & Steakhouse	MO	High Ridge	1630 Gravois Rd	3	t	Bars	2
1dceb2c5e4c54d788e38987d5e96d6d7	-FrJ1Y-s31IQkqnbajBHaA	Mary Margaret's Olde Irish Tavern	FL	St Petersburg	29 3rd St N	4.5	t	Nightlife	2
16d952c6b87e366c25d14b57dfa8324e	-Fu_WCaPIFgCxeXOkZDCUQ	Janie Beane Florist	FL	Clearwater	4100 E Bay Dr, Ste 40	5	t	Florists	0
2c5adad13e28450e3059b05cad23087f	-G-AmoSpz6wFU85dmglirQ	Carothers Pkwy Veterinary Clinic	TN	Brentwood	1736 Carothers Pkwy, Ste 300	5	t	Veterinarians	0
591b886b5816b2cfd1650f27e1e6aaab	-G-p49zYwol8Sw9GP931VQ	Rita's Italian Ice	PA	Abington	1700 Old York Rd	2	t	Shaved Ice	0
45d2af2fb2f4b245ec555e1e9e91a9cd	-G2E_TAWXZehcQBirPGwZw	Tastings Wine Market & Wine Bar	ID	Boise	2447 S Apple St	3	t	Bars	2
64d2a7394c11d8f1bf051b87e99d8145	-G570D797nD3NUOePceECw	Cascade Stables	LA	New Orleans	700 E Dr	4	t	Horseback Riding	0
9fcbb941fd0397a93bb64c13db9d4a8d	-G5liTW1KYlP3fQ6ihWXag	Delgado Guitars	TN	Nashville	919 Gallatin Ave, Ste 10	5	t	Shopping	0
37ce4bc3a3d3aaf6e228ae73e9285eca	-G7YeROvvC0z5qAnQGmSPQ	Oscar Wash	FL	Odessa	8709 Gunn Hwy	2.5	f	Car Wash	0
08327b89f47050420705dc1bc32b68bc	-GB_KiOOFoGdW09uuarqjQ	Carmel Ice Skadium	IN	Carmel	1040 3rd Ave SW	2.5	t	Sporting Goods	0
a5b69017d6be2350ec9075e2b0433c8a	-GFJfMFzOi1p0QS_1QiIIA	Canseco's Market -  Arabi	LA	Arabi	6735 St Claude Ave	3	t	Grocery	0
611657c6a34213fb64d7869d634f2a0d	-GGnh7IZ5roLO5PdgVnuHQ	Tucson Differential	AZ	Tucson	3121 E Columbia St	3.5	t	Auto Repair	0
e59459874faacc42537ef59c9d38668b	-GI-kwDsTnwdO0E8z9XLOA	Widdis & White	NV	Reno	100 West Liberty St, Ste 790	4	t	Lawyers	0
4e6fb59f360b53f47c8bc876e4144dae	-GJCEanNnPvwW5YggyECow	BluePearl - Tampa	FL	Tampa	3000 Busch Lake Blvd	3.5	t	Veterinarians	0
7bbe7d8f3f0c71b3b3b733b68165695a	-GJN01qCjGgnNBTbZexNpQ	Starbucks	NJ	Deptford	1750 Deptford Center Rd, KI08	3.5	t	Coffee & Tea	0
3d64873ac43f87381e4bf32e7966cd47	-GfCU3f2UqupobhRd0d5og	Guillory's Deli & Tamales	LA	Metairie	3708 Derbigny St	4	t	Restaurants	1
729f014b485abf136a47fa8e2823521b	-Gg-_RZTUItml37klrTXoA	Lavner Summer Camp	PA	Merion Station	513 Montgomery Ave	4	t	Summer Camps	0
9c74b77d025e0d4f193368a2c62bdb7a	-GqJOzN8AxFnkqSuvzmPtQ	Whataburger	TN	Hermitage	5055 Old Hickory Blvd.	5	t	Restaurants	2
4b04ebca4c51359876e40ee96537c06d	-GrNTC-lK9s6aTknOBBVMw	Achieva	FL	Dunedin	1150 Virginia St	3	t	Banks & Credit Unions	0
bf314e74b2afa5464192c99efb6ad157	-GrZLv8ndQI_veTbVEx2dg	Game Galaxy	TN	Goodlettsville	1000 Rivergate Pkwy	4	t	Arts & Entertainment	0
731329cd479fa67afd8fd6de78c2f7b9	-GszoY1yKtr_1g8Lg-IT6w	Debra Epstein, MD FACOG	NJ	Maple Shade	1000 S Lenola Rd, Bldg 2, Ste 103, Center for Womens Wellness	1	t	Doctors	0
973b6ef666de7e50fe3fb1f3fdfe5100	-GvA6iekqOACGodgLYiMKA	Taco Mama - Hillsboro Village	TN	Nashville	1612 21st Ave S	4	t	Restaurants	2
fbe23d8ad16da5507dd11c579fec0454	-Gvzq9_6pulzU5y0HFg7IA	Tap & Bottle	AZ	Tucson	403 N 6th Ave, Ste 135	4.5	t	Shopping	0
15ffe882284c85cf66c7af81ecd19d26	-H-fZonTLitwHFY_PLAIjA	Taffy's Pizza	CA	Santa Barbara	2026 De La Vina St	4	t	Restaurants	2
645695fa1ffd7a758d25d5fb369863bb	-H2P_GjJWy5sFZ5j22HH8w	McNatt's Cleaners	FL	Tampa	3101 W Kennedy Blvd	2	t	Local Services	0
8e441161b48f825b240f404d0a7f3b4e	-H6a4mIT5GbQiiWZz2luOw	Droopy's BBQ	IN	Indianapolis		4.5	t	Southern	1
182cd28bb5a5ef84cd214f8d917c35f8	-H89PQSv6MGXFvWJBCCeAg	Hunter Warfield	FL	Tampa	4620 Woodland Corporate Blvd	1	t	Financial Services	0
3f0b178a01b86cb27c1c84343a2f4144	-HAbh27Q0__3WV7c_WGJwg	ACME Markets	PA	Norristown	2761 W Ridge Pike	3.5	t	Food	0
aa90105cca7cf93b5726211f63a40b91	-HCm7yAyNQKetrT0hq-LlA	The Art Of Consignment	CA	Santa Barbara	617 E Gutierrez St	4.5	t	Home & Garden	0
d86bbc78381fef78132b7eda9a6bac91	-HDeVWww4221hWqQyGaQlA	Desert Jumping Castles	AZ	Tucson	3553 S 12th Ave	2	t	Party Equipment Rentals	0
249090481af682c0bbaadd2252ef8e87	-HHBEjgo257YRvix8an2yg	MDC Mobile Detailing Concepts	AZ	Tucson		5	f	Car Wash	0
45c774d7cd7eee02f52675db8c7aadf6	-HJ6Eqr5r8KW6rHWQvfXXg	Thomas Edison Electric	PA	Southampton	352 Second St Pike, Ste 193	3.5	t	Electricians	0
6a0676e81d5f52e0ae668421487614b0	-HKd0EkR6Sf9dRWnq9YjhA	Natural Springs Pools	FL	Lutz	109 Whitaker Rd	2.5	t	Active Life	0
7b34c460a0936f8280aa9dbb9bd0432b	-HL8513QTgQ50vWjtg2Dyg	New Orleans Daquiries	LA	Gretna	197 Westbank Expy, Ste 1655	5	t	Restaurants	2
91d1c25f5fea0333d756756523b854e5	-HMt-jXxUNBIkO8IUOtE-g	Uncle Andy's Ice Cream Parlor	FL	St Pete Beach	3400 Gulf Blvd	4	t	Ice Cream & Frozen Yogurt	0
6054a3bed4a45650355aaa62cd9df61a	-HPx2qKK5EDSltrtd1s2rg	Denny's	FL	Plant City	2001 S Frontage Rd	2.5	t	Diners	2
ca53d90232fa84031bdca5a3a7c37003	-HQ6zLfWdgkqSxytINJBZA	Ernestina Pelayo De Olivares, MD	AZ	Tucson	5425 N Oracle Rd, Ste 115	4	t	Doctors	0
0a53fe8e5ca2d84918f97ca0206b620e	-HSWvV_IvXtMFzApwjF6YQ	The Perky	PA	Phoenixville	400 Brower Ave	4	t	Barbeque	2
068fea7fe3b487275a18d163a1d77849	-HTra3AbYlsjx1VIlsIJbw	Green Chili	TN	Goodlettsville	707 Rivergate Pkwy, Ste A	4.5	t	Indian	2
1b490866a5c9f965bab5034cb860f8f2	-HWc5-NQLKBIIlBcDMfKCw	Pizza Hut	FL	Tampa	5263 Ehrlich Rd	2.5	t	Pizza	1
dfe82310a1b9c53e42e8290534a90491	-HYaI3Iuew_fFrT4OwrN1g	Junkee Clothing Exchange	NV	Reno	960 S Virgina St	4	t	Used	0
16571ab6316d5f909331e0d96f63d3f9	-Hb0Fipcw777R8cSARnA6Q	Dan's Fan City	FL	Palm Harbor	30115 US Highway 19 N	4	t	Electronics	0
111404b4d8637b17b9b4bea330d943cc	-HbZLx47yHLdp98kSEog2g	Delintz Dryer Vent Cleaning Service	FL	Tampa		4	t	Local Services	0
83e46d04bcb8f0c1b0f8b39e59cb235c	-HbvKXJ7yMsOefB6SHd3KA	Buffalo City Bar & Grille	FL	Saint Petersburg	5631 Park St N	2.5	t	Nightlife	1
2d7ca1074e8528c7ec4823ec2577edcd	-HcABf2Y81fglisWWXPYdQ	Salt Public House	FL	Indian Rocks Beach	1309 Gulf Blvd	4	t	American (New)	2
ddcabadf398cbe944993337fa8934941	-HewctWQ0P3HqKCr76bU-g	Dawson Street Pub	PA	Philadelphia	100 Dawson St	4	t	Nightlife	1
e78d7398f22a70318dc70b325d4049f8	-Hg66dRkB068suCcwLxsYQ	Studio Bloom	AB	Edmonton	10991 124 Street	5	t	Shopping	0
f69453fc0d6a3f552d8c1edb632bff13	-HjH9XFJ8lS5Mq-uTsR4OQ	The Garden Table	IN	Indianapolis	908 E Westfield Blvd	4.5	t	Food	2
e091e1cb5bbe03148103d32c8c422460	-HoCrhW2f7610NWGDemnjw	Brazzo Pizza	PA	Harleysville	700 Main St	3.5	f	Restaurants	2
c13fa3f4b33aa094d8007bf108083ed0	-HqhsXMw-B_BFbxp0vcpKA	Arizona Kawasaki KTM Triumph Tucson	AZ	Tucson	3741 N I-10 EB Frontage Rd, Ste 101	4	t	Motorcycle Dealers	0
949f4e4cc4afae85aaa4340f384668e9	-Hqjs2BeJa4THOTmnO7Xiw	Keith Noonan Salon	LA	Metairie	800 Metairie Rd, Ste O	4.5	t	Beauty & Spas	0
92c06c3f90777428c1179635f769624b	-Hy4ZQeR6wDeVRyT7cWBJQ	Bogota Kitchen & Bar	FL	Palm Harbor	917 11th St	3	t	Cocktail Bars	2
6893e7342e3d97986e2a0887be9628d4	-HzXFJN1wA4q-Tt1g9FvVw	Clearwater Beach Jet Ski Rentals	FL	Clearwater	401 E Shore Dr	4.5	t	Event Planning & Services	0
e8d2ee4dab6fff27a76fe285f168e4d7	-I6kYJze5to1AISg9i30-w	Concordville Inn	PA	Concordville	780 Baltimore Pike	2.5	t	Venues & Event Spaces	2
08b31348b3f724d984d3c0d4619203bf	-I7M6l0h46VdiN09Y1NUZw	Apna Indian Kitchen	CA	Santa Barbara	718 State St	4.5	t	Gluten-Free	2
96c004f86e3acc07b475078514f1a8ae	-ICXSJvzmjq0yKdI3xkBfQ	C & R Glass	PA	West Chester	5 Westtown Rd	2.5	t	Home Services	0
999fc1cc59d9bb74af5e6c7ebd09c3dc	-IHmqXaIj9L6gfJUoyAB3w	Everything But Water	FL	Tampa	2223 N W Shore Blvd	3.5	t	Shopping	0
0a802d5ad5d78a767fee2a50c9c3b99f	-IK7h535SU1xupQw9sB_fg	La Reserve Villas	AZ	Oro Valley	10700 N La Reserve Dr	2.5	t	Apartments	0
24efd1637fdc07299a2e32b7e776fc39	-IOWVdmqsfd02_G-nJACdQ	Dominick's Side Door Pub	PA	North Wales	3335 County Line Rd	4	t	Restaurants	2
67bc578f76637de372f744ea12f741ce	-IQsXtexaUmIfSBkhBZrKQ	Chop Steakhouse & Bar	AB	Edmonton	1011 Ellerslie Road SW	4	t	Bars	3
c7a3746fb8b1041cf1fe0c1d415930d5	-IRJAg0tkspFukxKY87TBA	Blue Mountain Vineyards & Cellars	PA	Philadelphia	36 S 7th St	4.5	f	Wineries	0
ba21461d9ff448a8de05b19f4e21e87c	-IRVgUyGuS6PIlT9L3Nfzw	Smoothie King	LA	Metairie	5803 Airline Dr	1	t	Specialty Food	0
9147942d031beb1240102c1076b63738	-IVVkCDU6E-WOBJvt9FveQ	Sansum Clinic Obstetrics & Gynecology	CA	Santa Barbara	515 W Pueblo St	2.5	t	Obstetricians & Gynecologists	0
00f05d655d79fb1f73c5397740a64a01	-IYP0bmh-Mwkd7t71JSM4A	A & E STAR SERVICES	LA	New Orleans		3	t	Electricians	0
b05c0f11492817a8e8798254bbb76153	-IZjxag2sgJSWWzbV-2JkA	Cecil Creek Farm	NJ	Mickleton	73 Democrat Rd	4	t	Food	0
f0bc78176f2d9c644c892d00c549f561	-IZpkWsJKfq35eJLzaUcvA	U Bar	PA	Philadelphia	1220 Locust St	3.5	t	Gay Bars	0
f82ea7dbd2b3fc5391874a5951b1b685	-I_MttjEEbECi1Zjs12hJA	Periscope Restaurant	FL	Saint Petersburg	6800 Sunshine Skyway Ln S	2.5	t	Hotels	2
410b76d0f911f72b85197a5fa22e30cf	-IabZS0yj6jdb4f4FnKu6w	Crafty's Taproom Warminster	PA	Warminster	355 York Rd	3.5	t	Sandwiches	1
be53de7ed5c8bfcb9c2f08c9f940ba70	-Ic14RyGFVPpLNgccG27Pg	Express Oil Change & Tire Engineers	FL	Riverview	11690 Boyette Rd	4	t	Oil Change Stations	0
326831a935b08e17b65119c2b0db0344	-If0ps0QhOLCYVWQWs9RYg	Maple Street Patisserie	LA	New Orleans	7638 Maple St	3.5	t	Restaurants	1
0471039ba8c252f2d99b3ad200cc97cc	-IgAl279kOikXDC_Me2LSg	Mount Juliet Granite And Tile	TN	Mount Juliet	10945 Lebanon Rd, Ste 5	4	t	Countertop Installation	0
dbc241d2b65759221d504dca1e0d778f	-Ijm5ICZUZffTo3iumczrw	MedExpress Urgent Care	FL	Largo	10500 Ulmerton Rd, Ste 202	2.5	t	Doctors	0
b9083d243aa522c99ef13013ed20f536	-In67MOu9P9aPx3tzGKb2A	River Ridge at Keystone Apartments	IN	Indianapolis	4825 Cameron Ridge Dr	5	t	Apartments	0
0fe75c39f70205699f2d7f8b65be96ff	-InGmp9zoHJztgn7_QeM2w	G&N Appliance Parts	AZ	Tucson	3656 N Oracle Rd	2	t	Hardware Stores	0
179c9769b98051ef044afb2376768bff	-Is2hkDjuguxmahjh8Spjw	KC's Car Wash	PA	Philadelphia	7539 Haverford Ave	3	t	Automotive	0
f0250bdcb470ea05edb3d169f1cd8378	-IvBAqkaQcDt-fj-KhOFpQ	The Tap Room At The Hollander	FL	St. Petersburg	421 4th Ave N	4	t	Nightlife	2
27d8b58fbdae771e2cfaf0193d023911	-Iwzp-1JyrQFUOLEmaDavA	Olive Garden Italian Restaurant	TN	Mt. Juliet	401 S Mount Juliet Rd, Ste 115	3	t	Wine Bars	2
ab67d714146d55efe5c2ae1df2d4173a	-IxZMOReWDCJDD-A2N92_Q	BJ's Wholesale Club	PA	Philadelphia	2300 W. Oregon Ave., Ste A	2	t	Shopping Centers	0
ab261db5350b6036a9e944bbf3d83b58	-IzxhS6VPFVAcqAUBnAZ0Q	Gulf Towers Resort Motel	FL	Indian Rocks Beach	404 Gulf Blvd	1.5	t	Event Planning & Services	0
7cc0192b1418aac7dfdd8dfab544a899	-J-Ue2JzFqYpu2XdTboMzw	The Office	MO	Saint Louis	9612 Saint Charles Rock Rd	2	t	Bars	0
45c61df125e938f7ec0446cddaedbd47	-J0RIXNexJDV-mOAyhUJIQ	Fox Rent A Car	FL	Tampa	5405 Airport Service Rd, Ste C-403	1.5	t	Car Rental	0
d4de1fa65601fceb89575fd4787017d5	-J0tPzkwPnyulSBE_s863Q	Bel Mar Bar And Grill	FL	Tampa	3501 S Manhattan Ave	4.5	t	Sandwiches	2
5fb52cc83c14279be382ff0f397d6225	-J2jdESTpkDW183YbKOPig	Norton's Framing & Fine Art	MO	Saint Louis	2025 S Big Bend Blvd	5	t	Arts & Crafts	0
a524135819d60dc14fc50c83ec431e6d	-J3JwamIZpS1giOMQENTPQ	Geist Self Storage	IN	Indianapolis	11575 Fox Rd	4	t	Local Services	0
4540dd7ce2afb12756830853d4cafab4	-J4eKzocSBTuCROkPoXD8Q	Talon Tattoo Company	ID	Garden City	5157 N Glenwood St	4.5	t	Beauty & Spas	0
3f709d6a9e3617dc1421df5507a54af6	-J5blpzmnpQZpmb85pWAZw	Dairy Queen Grill & Chill	TN	Joelton	7201B Whites Creek Pike	3	t	Burgers	1
4777bf7019a87dbf1c95205fd627c1c5	-J8kOPi0uJ0WWL4G5RsMig	Golden Sails Jewelers	FL	Saint Petersburg	6950 22nd Ave N	4.5	t	Local Services	0
ee41cb9837d993a451cc906aba4bc990	-JIeZE7f926mnRNcdnYk6Q	Borderlands Brewing	AZ	Tucson	119 E Toole Ave	4	t	Breweries	0
7db9b54383f3db01ffaf139d02150758	-JOIA5zAAB03-dlBOoALGQ	Peace Love and Paws	TN	Nashville	1221 Brick Church Pike	5	t	Pets	0
1bb0294dceb1fcfa32f07140d90dbf95	-JOrzSX3mopn9lId-vIVog	Trashy Diva Clothing Boutique	LA	New Orleans	537 Royal St	4	t	Women's Clothing	0
193b3768943f20bf15e50e9ba011d090	-JPtuF_UEDno3F7ecmPTQA	Anthony's Pizza Town	NJ	Bordentown	252 US Hwy130	4	t	Restaurants	1
b039247d58ba37ffdc3135031b3e45c0	-JQ5oIOsKcz6SmnHhxmcDg	Hometown Respiratory	TN	Smyrna	13181 Old Nashville Hwy, Ste 120	1	t	Health & Medical	0
484e7ca8c08b76cd4f7424c710ac79a8	-JQ6tBgz-YUD5HjJXIRKYg	Chez Colette	FL	Belleair Bluffs	796 Indian Rocks Rd N	4.5	t	Restaurants	3
5f043b222b4887548218b73f82a0036a	-JStjL-8mRZq4ov4uI1FaQ	Luberto's Brickoven Pizza	PA	Dublin	169 N Main St	4	t	Restaurants	2
98867b8a671804df78cfdc319f255571	-JTaRyx51NmieK0HboeCdg	Valet Auto Service	AZ	Tucson	2901 N Stone Ave	4.5	t	Auto Repair	0
ffd29f61da536ff1fdf7fe2af5418ec9	-JWVHrc63I-3KXOGxWYWlA	Bank of America Financial Center	FL	Tarpon Springs	910 E Tarpon Ave	1.5	t	Financial Services	0
6e67a6973f196d1aa9c7b4c7eca3f921	-JWoLstXfCRhgIUpiIYcag	The Locklear Lending Team - Movement Mortgage	TN	Brentwood	12 Cadillac Dr, Ste 180	4.5	t	Home Services	0
a8a3b5c49f6af6cedd25890404c37604	-J_HhUwt5pPiHRNf_m7rHw	7-Eleven	NV	Reno	5105 Summit Ridge Ct	3.5	t	Coffee & Tea	0
c1ce346b2ec6a3144ec31d7f3c265c1b	-JcSG0yNk06hpNWagOKj9g	Spanglish Cafe	FL	Tampa	4105 Gunn Hwy	3.5	f	Cuban	1
82956ca59418f44d55a22935002ae156	-JgPJ7mh3HAMwSEi6sHrRg	GetFit Anytime	TN	Nashville	2807 Biloxi Ave	4	t	Beauty & Spas	0
113a414d70d467a32556719e784598b7	-Jk0l5vw1vrTRk93gWZPEw	Dickson Realty - Sparks	NV	Sparks	4870 Vista Blvd	1.5	t	Real Estate Agents	0
4e9b53769f94538a9969adce78a2172a	-JkiE867GwCUuXFETjba2w	Jack's Coffee Shop #2	NV	Reno	605 N Wells Ave	3.5	t	Comfort Food	2
10fbd752f4ea2e4c4b41fcbb126a3e85	-JpnQBGy8daXKvMvtjto2w	The Cuban Sandwich Shop	FL	Tampa	10434 N Florida Ave	2.5	t	Restaurants	1
4627c9caba9d2eb19556218dee0a78a5	-JvB2PUfqNRjJZRgRpvWGg	Downtown Waterfront Electric Shuttle	CA	Santa Barbara	1020 Chapala St	4	t	Public Transportation	0
d3549248259f676d54aa31a86b961ca0	-Jx4CvmKL84niPDlnuMNsw	Tastee Restaurant Deli & Donuts	LA	New Orleans	2549 Esplanade Ave	4	t	Donuts	1
54abace1080956b7b8ae7b4d37e0cf8a	-K0LoSCfh8i5U_y53Krepg	International Plaza and Bay Street	FL	Tampa	2223 N Westshore Blvd	4.5	t	Shopping	3
a2201a8a35217c0e73e121f8c56705a4	-K0zTgGyxo-AeSkcV0IVaA	Spiro's Restaurant	MO	Chesterfield	1054 N Woods Mill Rd	4.5	t	Mediterranean	2
ffd6b667e5ecd5775e3418cb7d41e5c2	-K2Gmr6UXxsBdH7Ep6oDBg	The Woman's Exchange	MO	Saint Louis	8811-A Ladue Rd	3.5	t	Salad	2
e9525c6ed1b82aab88d90e3f9b9c4697	-K3s08plNAq6moEBI7D-Zg	Drybar Ardmore Suburban Square	PA	Ardmore	4 Coulter Ave, Ste 103	2	t	Beauty & Spas	0
592bac8c7ed99640322ece6da6b3b671	-K80PQ45I5AeYWSCcEcy6g	Vivid Salon	PA	Philadelphia	6513 Germantown Ave	4.5	t	Hair Salons	0
3c6886fbefd4a089283214cdc8aa6d80	-KBnl8w0FQGhC0-51Rk8Aw	Lily's Nails & Spa	MO	Arnold	7 Arnold Mall	3	t	Nail Salons	0
d56924c2865041015d756878ba02c4a0	-KGU26T6bW8Hr-XSPWX4ow	Westco Martinizing Dry Cleaning	ID	Boise	991 E Parkcenter Blvd	2	t	Local Services	0
96312ec264c3f85ba7e94a3f7fc561de	-KIa-aYOOLWNZ1_AKWaeBw	Brock Kryton Photography	AB	Edmonton	2626 49th Street NW	3.5	t	Shopping	0
057399d2dba47bacceb242c83c3013d0	-KJuzqptSAbZtTRgcyFduQ	Weber's Front Row	MO	Saint Louis	8169 Big Bend Blvd	3	t	Nightlife	2
550046c196bbd5023c2eb61cc85fa6cb	-KNgMklrxgRX2-T6xXeTZA	Sal's Pizza	TN	Nashville	710 Stewarts Ferry Pike	3.5	t	Italian	2
6ffd4c05982fb9f6aaf089d9aa0a4440	-KOhGcjGacROvaXO81rZvw	Fisherman's Castle	LA	New Orleans	US Hwy 11	4	t	Landmarks & Historical Buildings	0
6cb40b765cb3ae13189604d3dfb5680c	-KWel73upKHxstRCr9JGLw	Smokey Joe's Tavern	PA	Philadelphia	210 S 40th St	3.5	t	Bars	2
1ee7c045f0226d88da79b2c41868f0cf	-KZO4eNu5lwPmRLQSci7Tg	South Jersey Officiants	NJ	Audubon		5	t	Officiants	0
8ed9fe18694ca578a7d64833c8571c3f	-KZwzYMLpSMZw7JOY1h5yA	Dollar Tree	PA	Media	5110 Pennell Rd	4	t	Discount Store	0
e746c7c819e950b0d1d66a85e7c17e40	-K_FDDqmOt6hJLTOPgpnlA	Fazoli's	MO	Saint Charles	1698 Country Club Plaza Dr	2.5	t	Italian	1
b6a4687a3cc15863268d19b46454ab01	-KdeX92-JV2K8GWbAxVj2w	Starbucks	PA	Jenkintown	746 Old York Rd	2.5	t	Restaurants	2
f24ca1a0983441120cac7e9d98033e50	-KgOEg5ptVVJBSvhHXXkBw	Porch & Patio	LA	Kenner	512 Williams Blvd	3	f	Wine Bars	2
729d3b031a095165df993f9971e9e83c	-KgtXG8p6sPSuv2GmOJv8Q	Lizard Juice CBD & Vape - Seminole	FL	Seminole	10525 Park Blvd	3.5	t	Vape Shops	0
3f74b592eaf2c22a61cee63b422b7084	-KhVG1S_44oaj3AjSW_UmA	Kroger	IN	Zionsville	5 Boone Village	2.5	t	Food	0
520af703f6109b0b0afb820c420a7ebf	-Khy_h5lLuhzCts3c318_g	Pizza Chef	FL	Holiday	3438 US Hwy 19	4.5	t	Restaurants	1
beaa282237a2906abc617fe46dcc245d	-Kisb17pdztyIHZvGPSvbg	Forest Park Golf Course	MO	St Louis	6141 Lagoon Dr	3.5	t	Active Life	0
4f975e9866015af48013dd34ec98b842	-KkjxrnO9gNCErXYGcqNaQ	Tire Corral	NJ	Woodbury	340 Lincoln St	4	t	Auto Repair	0
b2560648baac25d603ffa416a7fdbaf8	-KmM4LIlpY-XFG41DJTOSw	Miracle on Fulton Street	LA	New Orleans	Fulton St	4	t	Arts & Entertainment	0
c017aacf0325550159c08e69314087ae	-KnkzbzgnvmiXSIDGXd9fQ	Wallace Cleaning Company	CA	Santa Barbara	224 Anacapa St, Ste D	4.5	t	Home Services	0
ad4fc5974b6bebeccb1147c88822ba97	-KoHVH7Iorlv1ql0PZgmmg	Pep Boys	AZ	Tucson	4275 W Ina Rd	2.5	t	Automotive	0
d1a40867e1515fb79208280192184bb1	-KrA9kWA0HNhh0OSaGA8xw	Heidenreich Greenhouses	IN	Indianapolis	502 National Ave	4.5	t	Shopping	0
cfee92309aa82968e064fb29d13fc74d	-KugJyLmuTECAE121jsCkg	Charlie's Pizza	DE	Claymont	2703 Philadelphia Pike, Ste C	4.5	t	Restaurants	1
de04ea0dc1cb28ecf8fdb4929beb8856	-KyQ_Bu21JNphNtxz-Jj-g	Palais De Jade	NV	Reno	960 W Moana Ln	3.5	t	Restaurants	2
b7b7569219c02b32d17c77b61eb50aa7	-L3E_h6OUJ7kRW2EDMFESQ	Dairy Queen Grill & Chill	AB	Edmonton	1223 Windermere Way SW	2	t	Food	2
9695dd3f579f7d42e979fbecb2b37219	-L5iVTpNRykes5nN86khFg	Timeless Beauty Day Spa Salon Bridal	LA	Metairie	3422 Cleary Ave, Ste D	4	t	Hair Salons	0
a661eb5f416a0ecaac0307989ee44d7f	-L6QwGtnjdW2VKnYHuu7lA	Mangrove Bay Golf Course	FL	Saint Petersburg	875 62nd Ave NE	3	t	Active Life	0
1c5dbc3bd724d3c0e2820edd17f304ac	-L70iK2xSuBo1zsS9NP_Wg	Philly's Famous Italian Ices	PA	Philadelphia	1950 E Lehigh Ave	4.5	t	Pretzels	0
5b6b19d0466f7dc42eb9ada47bed5937	-LA43tgCUKqAX4ws4cIz6g	Sweet Charlie's	FL	Tampa	8436 W Hillsborough Ave	4.5	f	Food	1
618881bab25a866d90e52955f826ed85	-LGBQWPNa247AwbcpjzNKA	Carshop - Glen Mills	PA	Glen Mills	1021 Baltimore Pike	3.5	t	Car Buyers	0
47ff4115be639a47ef010775fdccd536	-LI-pZMk96s4VqGwIU1dNg	Chipotle Mexican Grill	PA	Warminster	25 W Street Rd	1.5	t	Fast Food	1
d9e1ea7055830b7873e9095de542cbcf	-LMoWiT_tnscUgj81T-sBg	Sunshine Nail & Spa	PA	Hatboro	409 W County Line Rd, Ste 2	4.5	t	Beauty & Spas	0
1a666042ee584fd5dbf4ceaa62be4c76	-LTXhftxEuXhyNWoIrbkdQ	Phantom Screens Boise	ID	Boise	3915 S Globe Theatre Ave	5	t	Home Services	0
43a810c3f6c59a5b6b91f92537154cd6	-LV84NpVQaSpnckb7DDO0Q	The Junior League of Philadelphia	PA	Ardmore	27 W Lancaster Ave	3	t	Thrift Stores	0
2257b85e67eda556022255534e3762e4	-La6DOoGC7k_2FcIde-LTw	Mavis Discount Tire	PA	Royersford	348 N Lewis Rd	2.5	t	Auto Repair	0
0d6c690e102ce170b1f52db6d5c58773	-LaT5KJ91Gok4yhgWZoAsw	Bee Nails & Spa	NJ	Blackwood	201 Egg Harbor Rd	4	t	Day Spas	0
95edabd51b6f2684f4785301533c959c	-Lc_gmHMHF52p36MfiB8xw	Polished Nail Salon	NJ	Woodbury	463 S Evergreen Ave	3.5	t	Waxing	0
742fb845fff7c2a893a323b1e6385313	-Lfib0jjHweCly1-FLM_og	Sidelines Grill	TN	Ashland City	232 Hutton Pl, Ste 101	3	t	American (New)	2
9c698fe0cc55d0a0d185907c7f9b8b1c	-LgWuUKKPhwp0wr6qJ0DAA	Campbell House Museum	MO	Saint Louis	1508 Locust St	4.5	t	Hotels & Travel	0
6aa31443d92623c93a95c0296593f29e	-LiECrK7Cunuy0RAaKVmhQ	VIP Collision Center	NV	Reno	100 Gentry Way, Ste D2	4.5	t	Body Shops	0
5bcb50e61ff13f4b56a7cbfcea6b30c7	-LmyoKvQ3WPptdXTtVtwmw	The Renaissance Company	PA	Philadelphia	30 S 54th St	4	t	Home Services	0
39a663f679bb10eeabbe807d8576b3a6	-Lnbw5b66ThauhOQte2Cmg	Walgreens	IN	Indianapolis	3545 W 86th St	2.5	t	Food	0
aadfaf157738bf09e6dce6ca6d258f00	-LoYGjfeHbGklgmiJU9EMQ	The Other Wedding DJ	PA	Philadelphia		5	t	Event Planning & Services	0
d27db5e38151b6a35b97332cae38b525	-LoqS47uKarX-tn5PXgWYQ	Midori Organic Salon	FL	Largo	1033 W Bay Dr, Ste A-B	3.5	t	Hair Extensions	0
0abb064aa6f619737425ccdddddcc1b9	-M21d-vRVRaTyVywy8x-Ag	west elm	MO	Saint Louis	1155 Saint Louis Galleria, Ste 1474	3.5	t	Furniture Stores	0
845e105694bb946bbf1f2e6074b77654	-M4bstf1eZI1cltbABQO5g	Grow Property Management	PA	Philadelphia	1165 S 9th St, Fl 1	4.5	t	Property Management	0
60180d941dbf4be0213b2a9111e8f5f1	-M7S_j79LiunqsLs1siEmQ	Epic Yoga	TN	Brentwood	782 Old Hickory Blvd, Ste 205	4.5	t	Active Life	0
46086f06bc05af678e3d89868c04f55f	-M7aI9P2XG79_E0c3sN7gQ	Thomas Hammer Coffee Roasters	ID	Boise	298 N 8th St	4	f	Coffee & Tea	0
9fcc767011ff51fc876d79f4df287359	-M7wzxpUsdSkQd9PDGsJWA	Tyler's Donuts	CA	Carpinteria	1002 Casitas Pass Rd	4	t	Restaurants	1
35477c9607941c47b105dd9eece51cd2	-M9uwwh6jHbzjHOm2N5fHg	The Legend Restaurant and Bakery	DE	New Castle	201 N Dupont Hwy	4	t	American (Traditional)	2
ad0290ea11c7f4be1db1c5a6cbf55bb0	-MHTa4ClIg83KKZpFARsSw	Richmond Heights Community Center	MO	Richmond Heights	8001 Dale Ave	4	t	Active Life	0
9d4e707554d0d03c2f5dc012a5692db8	-MRIqsJEm2v5DJtcMtekCQ	LabCorp	FL	Saint Petersburg	501 Dr Martin Luther King Junior St S, Ste B	3	f	Health & Medical	0
8603c6e0d699e52c81da071eef728791	-MRgqfCoHgUNdvszLRgDcw	Syberg's O'Fallon	IL	O'Fallon	1310 Central Park Dr	3	t	Nightlife	2
1b214d3721e2f375ea2200acaf5124d4	-Mhf-oRV5HcckZ2wjR9ZaA	Jack's Pizza	IN	Greenwood	707 S Madison Ave, Ste D	3.5	t	Chicken Wings	2
af7fa10198ad66412a719aaff46c9cd6	-MkbxKBjGEqFIkckdkyMtg	Reckley Eye Care	IN	Indianapolis	5611 S Meridian St	4	t	Optometrists	0
4d7efe86187093d01bce65a8cee6bafe	-MmwY7-8q6AtTgVm5v77UQ	Studio Tran Photography	LA	Metairie		4	t	Event Photography	0
3a578f0a97f32b00b68fc092b3a1a0b9	-MnKKFnVjphA-yUzIMv0ew	Mazfresco Market	TN	Nashville	3953 Nolensville Pk	4.5	t	Food	0
137ac2f4c5452fe6621f2c63caaaf22c	-Mo06YDZmfDbPHfZ8auGPA	Señor Tequila Mexican Grill-  Wesley Chapel	FL	Wesley Chapel	1640 Bruce B Downs Blvd	3	t	Restaurants	2
e00d949dc5f1fd575dd47585bec8df40	-MqloFCBP89OWko_A6i1_A	J D McGillicuddys	PA	Upper Darby	8919 W Chester Pike	4	t	Nightlife	1
e58c7bbd5389a905c3df0fb787c24a2e	-MstwHw3Oe1IJt3wg9F5tA	Len The Plumber	PA	Boothwyn	7 Chelsea Pkwy, Ste 709	1.5	t	Plumbing	0
9a7d33f4fbdf24c05443c3f1a8440b8c	-N-fTC5nrer-EyfO8knytA	Arborman Tree Care	ID	Boise		3	t	Tree Services	0
c5a3da906f8138fc2ee6b964f5984c4d	-N1WjsJUama2LpA668ctbA	Town Food Market	PA	Philadelphia	428 S 13th St	3.5	t	Food	0
2a2a0281c0a18e57a919a47d3be54e59	-N4g2zaKpILmyiUO9qi8IQ	Ice Cold Air Discount Auto Repair	FL	Tampa	7901 W Hillsborough Ave	2.5	t	Home Services	0
b0ed22dabe23cb4be20fdf6810b1f663	-N9ysCcO-ekOMlwidbn0FA	Panda Express	PA	Trevose	3570 Horizon Blvd	2.5	t	Fast Food	1
35dd463214d671f28c2e353a5ab377c4	-NBNpfXO_WlUJFprqDtcSg	Kung Fu Necktie	PA	Philadelphia	1250 N Front St	3.5	t	Dive Bars	0
ab21bce31b856248dfa39f727fb85cc3	-NEnqpPWCwiK3P_KkTFgeA	Wellness Center of East Jefferson General Hospital	LA	Metairie	3726 Houma Blvd	3.5	t	Health & Medical	0
9dd82f13461cc704c32215eb86aed312	-NFHQ0ePNYu6SrwekdhcBw	Otto’s Taproom	PA	Philadelphia	1216 N 29th St	4.5	t	Bars	0
1f10369dddc8f4988d2884014409f5f9	-NF_wBObzf5IdLzWyea7XA	St Louis Carousel	MO	Chesterfield	15185 Olive Blvd	3.5	t	Carousels	0
337f5905a66c4c43aece1298a5b3ad88	-NG3pA9LEXCxt0Fjd_aYYA	Linda's Vegetarian Village Restaurant	PA	Philadelphia	6381 Germantown Ave	4.5	t	Vegetarian	1
32f31c49eb65e93ca228ed88cfe6ce24	-NQgfwpVyvDlA7pmmeNwrg	Superior Auto Care	PA	Philadelphia	900 S 2nd St	4.5	t	Automotive	0
af8fe0cbe2cb9bba79205ee4e20aa586	-NR67PJ5DXIMhyHmWe95bw	Jordan Brian Studios	NJ	Mount Laurel		4.5	t	Photographers	0
69256dc8228e8aea2483d1710333474a	-NSoqWG0CJ6peD2Zg3hBdA	Chandler Salon	CA	Santa Barbara	401 Chapala St, Ste 104	5	t	Beauty & Spas	0
6f9eafeeb3e086c74d5749dd4ad93eaf	-NXRuUsazxXZZ_OHwmtYtw	Uptown Bar & Lounge	CA	Santa Barbara	3126 State St	4	t	Lounges	2
3c7bc36469eb30b877748cadffa42fc9	-NZAlu3TfzLLR_VUe6U3kQ	Sonic Drive-In	FL	Pinellas Park	7725 49th St N	2.5	t	Restaurants	1
4558258371e163b130c3d9539399de56	-NehG9emqaFZTgCaZ77kkg	Beauty Plus Nails & Spa	NJ	Mount Laurel	3747 Church Rd	4.5	t	Hair Removal	0
e5746845338b65c147926b94a2b23fa6	-Nf2K8OmZ3OaApWamQHrbw	Chicago Style Gyros	TN	Nashville	2804 Gallatin Pike	4	t	Mediterranean	1
06e84721a6e36cbf6224621cc27d0956	-NfDXOlIoQtzA_V2Xhh4QQ	Van Cleve	PA	Paoli	1604 E Lancaster Ave	4	t	Jewelry	0
5bdeaccfb523df1b71c7556bec986be8	-NfrBXk-siDPF_m-l1fr2A	Massage With Michelle	NJ	Marlton	111 Church Rd	5	t	Beauty & Spas	0
7fc82b03b0a2a2f60ce31595a6b0e9e3	-NnWSFZALy10kUXWTOf0ng	Amanda Rea - Guild Mortgage	NV	Reno	5370 Kietzke Ln, Ste 103	5	t	Real Estate	0
f7169f6f167e9829df22e77059ec7eb9	-NuWarXhdx2-InrnN7QSVQ	Gilbert Ray Campground	AZ	Tucson	N Kinney Rd - W Mccain Lp	4.5	t	Hotels & Travel	0
d5c8a16cd0f8fb1943865640436bf7ed	-NvYIxTY2R3vzzSmvRKVLQ	Balance Coffee and Tea	IL	Belleville	732 S Illinois St	5	t	Coffee & Tea	0
c32b9f0ba6399af2525fcda3285c672e	-O4VkRsc7V8iNaf0tjIzbQ	8 Dimensions Chiropractic & Acupuncture Center	NV	Reno	6180 Mae Anne Ave, Ste 1	5	t	Health & Medical	0
436a8cf8cac739fe859b75327e0d900e	-O4W0hM64AiDgObhX8xjbg	Von's - Carstar	AZ	Tucson	2851 N 1st Ave	4.5	t	Body Shops	0
a0774f93772af73eaab0131d7add2cf3	-O4XZLqMJy9FmX-nVkl1-A	TMS of South Tampa	FL	Tampa	508 S Habana Ave	4	t	Doctors	0
30413ccb561a274540d7601ca043b41b	-O5C68uEPWMj0Jn5tvgVaQ	Walmart Supercenter	ID	Boise	7319 W State St	2.5	t	Discount Store	0
1b5be29558cacfeeffda463a269a4585	-ODKTf6sVBn3i-M08NDHlQ	HCA Florida South Tampa Hospital	FL	Tampa	2901 Swann Ave	3	t	Hospitals	0
5a71536f7623f5eb243b5111b0d08001	-OIUunijjcq_ZzyyQhPPFQ	Zorba's Taverna	PA	Philadelphia	2230 Fairmount Ave	4.5	t	Restaurants	2
a760491e73ebbae24dbb950c72bacc62	-OJT4RJ0OPZ8fgCmKH851Q	SSJ performance	FL	Tampa	4225 N Hubert Ave	3.5	t	Auto Repair	0
134075cc0c0889d29a96d626fe76e308	-OK57EcNq9qIaljdIDopHA	Sierra Eye Associates	NV	Reno	950 Ryland St	3	t	Shopping	0
71230327feade4d8cf97e89a11934291	-OKB11ypR4C8wWlonBFIGw	Atlantis Casino Resort Spa	NV	Reno	3800 S Virginia St	3.5	t	Casinos	0
269a243a923f2bde8f48ecf44c71362a	-ONBja1I0ePL7-yxCefYSg	Nails And Spa Supercenter	FL	Tampa	3912 S Dale Mabry Hwy	2.5	t	Waxing	0
d97d6ae0ae34ce4eedeb95b97b463b2a	-OTO2bE_XwaDETT6GBehRg	Nex Level Fitness	PA	Chalfont	500 Horizon Dr, Ste 505	4.5	t	Gyms	0
70ee62a9be0dcccb3c9e77f67614e64c	-OWsJkkKmcMA8ecGLSUg7w	Ramen 4 Real	NV	Reno	400 W 5th St, Ste 105	4	t	Japanese	2
879e4d6b8b4dbb971b818ee1c86b539e	-OX0MJDPRHV0RCRvwYnvBQ	NI HAO TEA	AZ	Tucson	4726 E Broadway Blvd	4.5	t	Tea Rooms	2
2d0918e25adbc09cda207ddb816363ed	-OZ5D_XbaqkXcmZaLx0Dcg	Juel Salon	TN	Franklin	320 Liberty Pike, Ste 130	4	t	Hair Stylists	0
2a8298949685f435ec98bed9f4567c67	-OZlNh1DNnApy6z8cYFLRg	Strothkamp's Paint Center - Benjamin Moore Dealer	MO	Ballwin	14664 Manchester Rd	5	t	Paint Stores	0
66cf9e1d3a329f6201f7e5d5613bde8e	-O_IkEBfG-63san1Pwg2Tg	Golden Dynasty Chinese Takeout	NJ	Sicklerville	1709 Sicklerville Rd	4.5	t	Chinese	1
30119b99ef0f0438dc3e9469e04a5789	-Oc3gtgcrsApbBPCUoA4rg	Bagel Barrel	PA	Doylestown	60 W State St	3.5	t	Bagels	1
3b7402b6261b78fd69c042dd9a9dd9bb	-OdMe4WXmGGIPEoSTM8C9Q	Five Guys	FL	Riverview	6022 Winthrop Town Centre Ave	3.5	f	Burgers	1
297fc3fbf3795817d91e36343494bf83	-OffMC_1lTuedMvULJJ7Bg	Massage Envy - Clearwater	FL	Clearwater	2516 N Mcmullen Booth Rd, Ste B Mm 37036	3.5	t	Massage Therapy	0
ec16d366a582304169b793e1ae2379ea	-Ojne5eWCFPHS19OM78bQg	Park & Bark Mobile Grooming	AZ	Tucson		3	t	Pets	0
8feca44b8de7697a3c3f0abbef9b5495	-Om8XgP9GZ4UUFbgTRI4YQ	Martha	PA	Philadelphia	2113 E York St	4	t	Bars	2
d95e40dfead6b6db41ea2d19a93f72dc	-OmKadmtgMAOwjmtTaaATQ	The Nook	ID	Boise	206 N 9th St	4	t	Bars	0
355782ed4260757c9c692a7355a69a3e	-Oo0GyUx-1il_j6AYmFYRg	Robert K Rees Memorial Park	FL	New Port Richey	4835 Green Key Rd	3.5	t	Parks	0
0ba86dbec29939935f1e8055928ed91b	-Or-MxCq4VYBAn2NiSbCHQ	BEK Moving	MO	St Louis	4004 Butler Hill Rd, Ste C	4.5	t	Movers	0
5714293424b5d2dce8a4fa8e53fb8bcb	-Or44IdY51Ukd618kikmtA	Federal Donuts	PA	Philadelphia	701 N Seventh St	4	t	Restaurants	1
a6ead6ac5ac6ccf25dc0c4c0f166f5ce	-OvV-g7pAx7dhVlPU4D4Tg	Fulton Paper & Party Supplies	DE	Wilmington	1006 W 27th St	3.5	t	Cards & Stationery	0
7d8c8246ffe63a41bd9b63febb8e5472	-OwQecRCT2YZu_T6tMUZMA	Intensity Fit Club	CA	Tampa	14138 Monterey Pines Dr	5	t	Active Life	0
415dc269a38b13a0742bd1d5795b435b	-OxEfm9dsum2ooTUyR2uHA	Sierra Express Hand Car Wash & Express Detailing	NV	Reno	2331 Kietzke Ln	2	t	Automotive	0
8daba5b4655547c53ba37a2e7a7997e8	-Oyqj-TMk459HQuDzTzZ2w	Dejavu Nails	IN	Indianapolis	1345 W 86th St, Indianapolis	3	t	Nail Salons	0
c09a949b5dc59ac11db57e6b0080a754	-OywDzU38aCQOYWzp-uKfQ	Northeast Pediatrics	FL	Saint Petersburg	431 Southwest Blvd N	4	t	Urgent Care	0
d57d10b0ba344531363cc2ecc90f65a5	-Oz_bKGHBo0TYlemllQvoQ	Wildlife Control	FL	St. Petersburg		5	t	Wildlife Control	0
cdbb47f1cb213561c73f0abd2b070dbd	-OzaMU-YDpo2OTFTVk_cSw	Stitch Wiz	AZ	Tucson	8572 E Broadway Blvd	4	t	Sewing & Alterations	0
2e72d885a7e7db2f5eb64b01da7bd174	-OzvKV3hZzpANLUzpA8E3g	CVS Pharmacy	PA	Yardley	101 N Oxford Valley Rd	1.5	t	Food	0
9bb4061eed6acc6e7bfd5e17eb8c325e	-P-B3kK1o7q8GeTZp1IWIw	Ann Taylor	NJ	Marlton	500 Route 73 S	1	t	Fashion	0
4ab80b7e72be3ad2715eb353d12d631f	-P-pHBN0NA3cE3jjvA2jbg	Palace of Asia PA	PA	Fort Washington	285 Commerce Dr	4	t	Indian	2
99109b89a3a86dcfc6be0384e1acbe7e	-P008_MriBRX7JjdMLAK7w	VIP Nails Studio	FL	Riverview	11343 Big Bend Rd	4	t	Beauty & Spas	0
147e13d6e8066e9d5972e3e372b5e5f5	-P1KJVrfiVncC3xka4GDoQ	LA Fitness	PA	Collegeville	400 Front St, Ste 3	2.5	t	Yoga	0
a8c74ce5db6b54c6c440780c94ebbc53	-P4wyB0ncCDoKNpPM3OEkg	Supercuts	FL	Tampa	19406 N Bruce B Downs Blvd, Shoppes At Pebble Creek	2.5	t	Hair Salons	0
d1e3f9008209e4371b51c14f8017fdab	-P6TzxVyvvsLJs4O3E6DcA	Gauchos Argentinian Steakhouse	IL	Fairview Heights	823 Lincoln Hwy, Ste 105	4.5	t	Restaurants	2
553b6c7e8a65678193dabddb18aa9ec9	-P7CxFXqAyZ7_ep4r4W-Zg	Cracker Barrel Old Country Store	TN	Nashville	4323 Sidco Dr	2.5	t	Event Planning & Services	2
bfc5db736259692c454e3e6a71dfb207	-PAlQKDKFnvBhE8rBX4Dqw	Tony's Auto Glass	AZ	Tucson	3732 N Oracle Rd	3.5	t	Auto Glass Services	0
12752c1a85d32c55600c839e542fe8ef	-PIFRwZ5hF6ZlGjqvmHvUQ	USPS	FL	St. Petersburg	1201 Gandy Blvd N	2	t	Post Offices	0
9bed414e5578f310ab028b5855213d3a	-PJOzGHCCQdv6NjguqZgDg	Kathy Nails and Spa	PA	Huntingdon Valley	2813B Philmont Ave	4.5	t	Hair Removal	0
c7a957e974956da55d59da0f78e17dd7	-PKjA_-bWOD0zj2SPH3ZLA	ALDI	MO	Maplewood	7725 Manchester Rd	4.5	t	Grocery	0
42e2f730a4edaf644d9cd1567d1ebf6d	-PMXnNJ1D67NkAupRHNkpQ	Domino's Pizza	PA	Philadelphia	6391 Oxford Ave, Ste B	1.5	t	Restaurants	1
d33331ca7bb11398076bfa56dd4e314a	-POEuzYyX-v20OGsa7DJ2Q	NBJ Group	TN	Nashville	2125 Abbott Martin Rd	4	t	Painters	0
080a173ec2c59dcc3296e3f6a06effea	-PQlbIJ0ShH_aRVgzvBWgw	Murray’s	PA	Bala Cynwyd	285 Montgomery Ave	3	t	Delis	2
a989b40c4accf6abdf621e1b19df45ac	-PSnlsTBF0eEsjyJTemvuQ	Batteries Plus Bulbs	AZ	Tucson	4433 N First Ave	3.5	t	IT Services & Computer Repair	0
3960ae3939dc27673f9b82bd72da1b3b	-PTWFicakClBDK-zyQ5hjA	First Watch	DE	Newark	74 Geoffrey Dr	4	t	Cafes	2
8ea70cc9ea360ad87daadd0657d374cf	-PU5on8H21jZOqSXCmxLJQ	Scott Kia Of Springfield	PA	Springfield	321 Baltimore Pike	2.5	t	Auto Repair	0
3dd8717c2e8c4e0b4ed156bd0fd8af30	-PWMFYv5BtxukEY8DMlIRg	The UPS Store	AZ	Tucson	3661 N Campbell Ave	2	t	Local Services	0
9658c9e700512166eabc9ae3703153cc	-PcEFNuOL3t41WkWVJzneQ	Sierra Matchmakers	NV	Reno	2995 Skyline Blvd, Ste 205	2	t	Matchmakers	0
1eaa9a6d88daea6b2154d64353606ff7	-PdKnENBZrbP81cqrB5zrg	Naturo Health Solutions	MO	St. Charles	1600 Heritage Lndg, Ste 207A	4	t	Beauty & Spas	0
b133febcfdccfbcc812ea557b52eca83	-Pd_tj2g-SGmOeVy718PPA	Pizza Hut	MO	Arnold	1926 Richardson Rd	2	t	Restaurants	1
9123f2ccead9f49b9f48a8594cb51726	-PkchovDBosOtZx4XLatVw	Naceville Hotel	PA	Sellersville	2038 Ridge Rd	3.5	t	Restaurants	2
554195882e0ba9ab50b649073aeb368d	-PmTpU2fJwW12jIuj5HXyg	Costco	IN	Indianapolis	6110 E 86th St	4	t	Automotive	0
4127f0984bf827cca1d5c7ec243fd468	-PptRLobhcoUHSYCkzSwRg	Caliber Collision	MO	Shrewsbury	7300 Watson Rd	5	t	Auto Repair	0
7cd99b8481643658043996e29c5315d6	-Pq_I1Dqc7W0xf3A6SJTpQ	Zoes Kitchen	PA	North Wales	255 Montgomery Mall	3.5	t	Salad	2
a1a5c1f0673c3ceaac380b06d4de862d	-PqeUUIN8Qgqhv5KMiRfHA	Hue Fusion Food Market	PA	Philadelphia	1601 Cecil B Moore St	4.5	t	Sandwiches	1
d960258efaffab7fcbe14c53222cc0f0	-PsLkk0dDWw9vWEs4be9Jw	Serenity Nail Bar	PA	Conshohocken	1642 Butler Pike	3	t	Nail Salons	0
e44df338b0e20a6fcf19e01feebbf7a0	-PvUiRhg9Nuy0l_dJX-IfA	Liscios Italian Bakery	NJ	Sewell	373 Egg Harbor Rd	4	t	Food	1
b4197c75e08f3b569cb60b0219bca8a7	-Py1Ry6hbmMznYq2ZNB5-Q	Treasure Valley Pediatric Dentistry PC	ID	Boise	1564 S Timesquare Ln	2.5	t	Oral Surgeons	0
56af53b08ac8846b4f52000c350b312c	-Q2dCZhctZpmS03jFQKhtg	Spectrum	FL	Brandon	872 Brandon Town Center Mall	1	t	Shopping	0
ef50acc644b52868f9c66960400c2722	-Q32uZ1kdfhd9-KgTATx-A	Camion chino	TN	Nashville	3900 Charlotte Ave	5	t	Food	1
8124ad05435460656aa3e98a84aa456a	-Q5TQJ33mXMfzVOSfd2lFg	La Creme Frozen Yogurt	ID	Meridian	3319 N Eagle Rd, Ste 115	4	t	Food	0
e9e8b8c24266c203de9d953e507928ff	-Q907y-mgLRlUN5Nb5Xygw	Hughes Federal Credit Union	AZ	Tucson	7970 N Thornydale Rd	2	t	Banks & Credit Unions	0
f9ef025c31246b4088c31815499095c2	-Q99xmgUqlJ38jdUNOiYLw	The End Zone	ID	Boise	1010 Broadway Ave	3.5	t	Sports Bars	0
837c78fa5b3392529c8a7945f98d201f	-Q9gvLmYlv68lT9Z2kH09g	Sweat Fitness	PA	Philadelphia	1 S Broad St	2.5	t	Active Life	0
7fe54846021e68856ffb61e1334a251b	-Q9l-6rQpExmerxk3BMahA	Manhattan Bagel	PA	Chalfont	5 E Butler Ave	3	t	Bagels	2
19929935be896842422985547a0c0a79	-QG6KSRQKTQ80--wqrnLTg	Starbucks	PA	Philadelphia	901 Market St.	4	t	Food	0
615da17609f92e1aac07c498555b8514	-QI8Qi8XWH3D8y8ethnajA	Philadelphia International Airport - PHL	PA	Philadelphia	8500 Essington Ave	2.5	t	Professional Services	0
25c52eb98ef1621f0d80327106e653e3	-QLhXn53zVn50_lborIWSQ	AKKA Karate USA - Thornydale	AZ	Tucson	9725 N Thornydale Rd, Ste 107	5	t	Education	0
8d398f059ce88042c54bd5ac46c8f1a8	-QNKvx_ImN5fNW0N76fDNg	PODS Moving & Storage	MO	Earth City	3601 Rider Trail S	1.5	t	Home Services	0
2e79b3647886a178e99a0a4a4584a8ac	-QUKuwoGTJRg-mOfHpM1hA	Santa Barbara Center for Oral & Maxillofacial Surgery	CA	Santa Barbara	9 E Pedregosa	5	t	Surgeons	0
2e03b2eb4e9519cf789f44dcfd584302	-QW-w0sgpjn9d6kADhk-cA	Jesusita Trail	CA	Santa Barbara	San Roque Rd	4.5	t	Active Life	0
f6615caf64fc525b3ca8d32650c1bb07	-QbKo-L0oRtGDX8usj75Dw	DL Lowry Salon	IN	Indianapolis	727 East 86th St	3.5	t	Beauty & Spas	0
7a684fada239cf61c8c2fbdb0e5f96bb	-QbbFXdiWQb2vKaDIky4Pw	Tim Hortons	AB	Sherwood Park	340-222 Baseline Road	2.5	t	Breakfast & Brunch	1
02edeee0f7674b3285376a40f612c824	-QiXa-Cuoug5TSTImGCYGA	Villa Russo Pizzeria	NJ	Clementon	1164 Chews Landing Rd	3.5	t	Food	1
d2ff33476815b098cba3b4fd3ae3465c	-QmdKVHCKxbyZJ5JgKFQNw	Georgetti's Pasta & Sauce Market	NJ	Cinnaminson	1095 Cinnaminson Ave	4.5	t	Wedding Planning	2
0d7dd74d07eb6143ff704583478f332e	-QpOMNkeWrohNUejOt1inQ	AutoCenters Nissan	IL	Wood River	1825 E Edwardsville Rd	2.5	t	Car Dealers	0
4733777c2a997332dd5b98431d6c2c6b	-QpRF-N2_Pga52VgNMipNA	The Forge Irish Pub	FL	Brandon	109 W Bloomingdale Ave	3.5	t	Bars	2
ca9d4d6d770f8580c1273140955a6531	-QqxJ3oIczVKt1inXYlR1g	Hotel Villa Convento	LA	New Orleans	616 Ursulines Ave	4	t	Hotels & Travel	0
67115d7d367e8447e308e92e21726082	-Qt0Xdu3O9PxQDw4toiViA	Bayshore Plumbing	FL	Tampa	4302 10th Ave, unit  103	3.5	t	Home Services	0
7e6fc772cd5702ab50bc80b469c74607	-Qtin7kMlBB-UAOIvUIP9A	Studio Nails	AB	Edmonton	115 - 5055 101 Avenue NW	4	t	Hair Removal	0
deba7491d2a186c4ac9790300da651ee	-QvV4HrMXMA8fJxCWJOFBA	China House	LA	New Orleans	7040 Bullard Ave	4	t	Restaurants	1
ee68c36a182e8ef15de922cc33d105da	-QwHN9KoluPcA0YFllwFYQ	Spike's Trophies	PA	Philadelphia	2701 Grant Ave	3.5	t	Printing Services	0
142b7721d3a195a9903a42ef6af64e9b	-QzPPYAiDEw1eK8wQGMeQg	Leslie's	FL	Palm Harbor	32546 US Hwy 19 N	3.5	t	Shopping	0
25dbc43081f3b05b30ea0600bd1a197f	-R-bYaQ2FTGbAWlDSA9UEw	GoodThreads Boutique by Goodwill	AZ	Tucson	7366 N Oracle Rd, Ste 190	3.5	t	Shopping	0
3e4257fd557b10e2b6f8e1697aeb8e4f	-R2w_cB1_nA9ZrgvP2PkUw	Dunkin'	NJ	Marlton	36 W Route 70	3	t	Donuts	0
f22c909ea479bc8a9228a19463ecf9ea	-R3PWE4ycIc-xElcPqqetw	Supercuts	PA	Philadelphia	528 S 2Nd St, Abbotts Square	3	t	Beauty & Spas	0
51446f89bd4e3f8d74685732955934f3	-R3kduqdMdxs1EBL-fumIA	Homewood Suites by Hilton Philadelphia-Valley Forge	PA	Audubon	681 Shannondell Blvd	3.5	t	Event Planning & Services	0
1c052ea211678e54fed0fbb7a62163ba	-R9t30RvsG-Rtiq63yuEmg	Crescent No Lawyers Bar-Grill	ID	Boise	5500 W Franklin Rd	2.5	f	American (Traditional)	2
ecb1065cde47115b0e60b8caaecabbb9	-RB6uWNiV-Ili1mu_tapgQ	American Homes 4 Rent	FL	Tampa	10117 Princess Palm Ave, Ste 106	2	t	Real Estate	0
624fd6356f798ca108d38a399d1ad77d	-RCy49doG-2XARGzr9Do5Q	LongHorn Steakhouse	TN	Nashville	1175 Murfreesboro Pike	3.5	t	American (Traditional)	2
e1da6e76df3c322db8f570d9bf1c4907	-RDTRIggqum2p_K3sJkTrQ	HouseMaster Home Inspections	FL	Plant City	2702 Clubhouse Dr	2	t	Home Inspectors	0
0af2d8b39c379f440001e02b996e3c83	-REf-5TNcddHiFo6KYBaaw	Castlebury Dental - Meridian & Eagle Dentist	ID	Eagle	3209 W Bavaria St	4.5	t	Periodontists	0
198f24f53849c2011bf6a0210904dc3b	-RIsIJJw3cx98ba8BiWI6Q	LongHorn Steakhouse	TN	Mount Juliet	355 Pleasant Grove Rd	3.5	t	Restaurants	2
1247f72d69a8f0405c8ccfac5e4d7fab	-RLJlk68dmL--ff0lsP0JQ	Dunkin'	NJ	Maple Shade	2891 Route 73 S	3	t	Food	1
e884692b5a700481553f9179c573b34e	-ROSzYrwrVEJjz_2-v2wKQ	The Fudge Factory	FL	Tarpon Springs	808 Dodecanese Blvd	3.5	t	Food	0
d572a2a0198d628bf2253c1073cee294	-RTt80DuWTB_ZdPS0lZmsw	River Glen Country Club	IN	Fishers	12010 Clubhouse Dr	4	t	Country Clubs	0
4863d99a19843070dc83eacbeb911b26	-RUdfNAuUs-G8m5urhnvvA	Cross Creek Auto Service	FL	Tampa	10024 Cross Creek Blvd	3	t	Auto Repair	0
0326ed1125d7871d211f2493dbf499b0	-RWaEQ6EiaDs5rB_jFWzpQ	My First Image	AZ	Tucson	1661 N Swan Rd, Ste 214	4.5	t	Diagnostic Imaging	0
2ec2aca07ffcd55c08a883c0bf205c9f	-RYDQAw8adM5I5Xr2GuPbQ	Medi-Weightloss Brandon	FL	Brandon	203 W Bloomingdale Ave	4.5	t	Health & Medical	0
4ed1a62de43ddc0bf320c1fd09967a81	-R_Iq2rBvO9oTcZN5Ex6XQ	Gayles Restaurant	FL	St Pete Beach	455 75th Ave	3	t	Breakfast & Brunch	1
2707d5db4e2087f1ee7743dd162275c9	-RcCv4oCeDb49qnBGZgjgg	Rockville Climbing Center	NJ	Trenton	200 Whitehead Rd	4.5	t	Amateur Sports Teams	0
c63adb8ac52b6d4f671eb3dea25e85dc	-RckAAIJ-_KH0AzqrekYuw	M2O Burgers & Salads	PA	Philadelphia	701 S 5th St	4	t	Juice Bars & Smoothies	1
bead3ab120aaaf6ee3b9644f4b4892cf	-RkGrQUxlwgaR5By4p2tAQ	Dunkin'	NJ	Mount Holly	802 B Woodlane Rd	2	t	Food	1
8f692e6660faf7a06dc14ae384fed4dc	-Rmxzme0KxjvRG45p4gqlA	Chickenuevo	AZ	Tucson	2570 E Valencia Rd	3.5	t	Restaurants	1
25e3415835b35644929db178537740a0	-Rn6U-ySYo_Lx9vCgDSooA	Taqueria Mexico Lindo	PA	Norristown	500 W Main St	4.5	t	Restaurants	1
0dda34dee49d9806cf76927b31eec66d	-RnQYU9nSpzof1yGDiTR2w	Apna Bazar	PA	Norristown	2812 Audubon Village Dr	2.5	t	Food	0
c9b21b62d9684dca781b0a1a57fd4735	-Rxzg3Iekz9NBXLTehOSEw	Coast to Coast Moving & Storage	FL	Tampa	5035 Uceta Rd	3	t	Movers	0
ed8d120260d327448db68ff1a3a60b5a	-S-0OXSHaCddkPBi5oknOg	SERVPRO of Boise	ID	Meridian	2882 N Eagle Road	4	t	Damage Restoration	0
d623d6aaaf1810bc2d70ae7849b5af39	-S-ZUeDZW6_2If773VrNOw	Sherwin-Williams Commercial Paint Store	NV	Reno	1375 Airmotive Way	3.5	t	Home Services	0
9d952ea4515fc428e4e0a690565a8e0e	-S9sA-xW1nz7IOxXx0vHQQ	KT's SmokeHouse Saloon	MO	Saint Louis	4574 Telegraph Rd	2.5	t	Food	0
1b8e47595b5d3cda8d81dcd24fc8232e	-SEU6rdhRihUxmPYQIPoeA	Joe's Pizza and Pasta	IL	Columbia	117 N Main St	4.5	t	Restaurants	2
d7709347298d1ba1e6bfc221d1777d44	-SGvS9V0Yc5Ler2HrgtYJw	Lindy's Steak House	ID	Boise	12249 W Chinden Blvd	3	t	Restaurants	2
a64599d55f12ed9ae71c0e8b06e883d1	-SHVMQDi7A_095sDzARNnw	Playa Bowls	PA	Newtown	2913 S Eagle Rd	4	t	Restaurants	2
2a45f3698229c775b338c1de862d03eb	-SHyhef2yNmj9mlnC_htGg	The UPS Store	AZ	Tucson	9420 E Golf Links Rd, Ste 108	2.5	t	Printing Services	0
176f37bd9bad953c6a4a97c77897afc1	-SLTT98aGW7KoEjMxWlcKg	Millenium Park	MO	Creve Coeur	2 Barnes W Dr	4.5	t	Active Life	0
75e3031e24f10e0bfe0b53ca6c568983	-SLwUeAPPU7L98uDOceWxg	LA Tires and Wheels	AZ	Tucson	1266 E Benson Hwy	2	t	Tires	0
53f7c469b3fdedaeb9ae4b1cd163e88a	-SM8Zc1_Yn3BdK2CCbAxdA	Expert Alterations and Tuxedo	MO	St Louis	3545 Ritz Ctr	4.5	t	Sewing & Alterations	0
d4899d4415b262916c73348afc6a8d20	-SP57kb0YH5OVygMepc-mg	Mailsource	PA	Springfield	491 Baltimore Pike	4.5	t	Local Services	0
e25cd475c4b71eba982fb42e8a3fb2c7	-SQ7N9P7LjZ0Th0GmXNDNw	Gyros & Seafood Express	FL	Saint Petersburg	1760 Dr Martin Luther King Jr St S	3	t	Restaurants	1
97bbd4024b2d57f0e7f7887c153238d1	-SQjHJMSDQFKjSo_La5srQ	The Garden Shed Florist	FL	Clearwater	2526 N McMullen Booth Rd	3.5	t	Florists	0
4f95ebd011b9f872e00afac242f15002	-SQnHz6BmXHUlFWzBvH3bA	Handy Bakery	AB	Edmonton	8660 118 Avenue NW	4	t	Bakeries	0
1944eaa91ada682f142bb58b46990e50	-SQv9Kit89XgEik-Rd_5yg	Wawa	PA	Cheltenham	8250 Limekiln Pike	2.5	t	Gastropubs	1
7043def43a63ae05aebfe470225c8090	-SS3ep20HKhuOhzDkkt9aA	Tinker's Burgers	CA	Summerland	2275 Ortega Hill Rd, Ste C	4	t	Burgers	2
430ef1b125025b1e9b8c9b1e012871c8	-SWVDAXw1i-VyuUY-XD6FA	Head & Heart Photography by Kiel Rucker	CA	Santa Barbara	2430 De La Vina St	5	t	Photographers	0
dcb448f9fa122baf9beff6b66747a08a	-SXjqvZFgKTodqQ7ek30oQ	Mike's Train Shop	LA	Kenner	2000 20th St	2.5	t	Toy Stores	0
4a53777f5955b8b6dcb517c2b333301f	-SbCPB1xeis3Cyrx743Waw	Ella Day Spa	FL	Pinellas Park	5630 Park Blvd N, Ste D	4.5	t	Home Health Care	0
494cb62d1bd8f72f958338753d2d4add	-Sdreg0S1yDmfRCyjWZTWQ	Moku-Bowls	PA	New Hope	32 S Main St	4.5	f	Poke	0
3d7262118c8dfd4a5223028ff03e1847	-Sg19pdSO1BmQTNdqkMPWQ	Dunn Heating & Cooling	MO	Saint Louis	638 Lemay Ferry Rd	3	t	Home Services	0
0ce0ac0884505da40b45d4e732521bf6	-Sg5iry-bQHohFjbowjwUA	New You Spa	PA	Bensalem	5811 Bensalem Blvd	4.5	t	Day Spas	0
f5aef6c4e095f9345b7d322b75c33d0c	-SgBPXjleGQqruChlFE03w	Bruster's Real Ice Cream	PA	Aston	3630 Concord Rd	4.5	t	Desserts	0
2ef94dfb1365fb888f71f681a503d43e	-SgaUYY_hxJqPIo_VXsMPA	The Goal Line Pub	PA	West Chester	700 Lawrence Dr	3.5	t	Stadiums & Arenas	0
7b10ef0d2d4984de7f14a7d1c4e68668	-ShzgoeH2nvGG_TlNfMz2w	Morelia Mexican Restaurant & Bar	DE	Newark	4617 Ogletown Stanton Rd	3.5	t	Restaurants	2
7d83c7a561005e02416e887303ae4612	-SoQAx-REDcD31RNpRhbFg	Hina's Eyebrow Threading, Facials & Waxing	PA	Warminster	295 E St Rd	5	t	Beauty & Spas	0
1c1a1605844999279c283ca854cb4d4d	-Sp511jqTCpn3d6NwVz69g	Foon Ying Chinese Restaurant	IN	Indianapolis	3770 N Shadeland Ave	4	t	Restaurants	1
20ff03169862b27cfd1c4bf9cff8f153	-Ssuh_iWh-VEcqRLAK-grQ	LC Rings	FL	Tampa	1511 N Westshore Blvd, Ste 1125, Tower Place (regions Bank Building)	5	t	Jewelry	0
1a6b4f0c72175da432cb0ef13b7a267c	-SyZFk1jVIsyZbJ3QvbEmA	America's Best Contacts & Eyeglasses	PA	Downingtown	1080 E Lancaster Ave	2.5	t	Shopping	0
4efd450e9a99b6b71f09b1a5b9a9f11e	-SycURFqf-UfHrMMGCLR7A	Fiat Of Maple Shade	NJ	Maple Shade	587 Rte 38 W	2	t	Automotive	0
f3526dff1d0d50d6b1503e2ce2b2804b	-T-TuWy5Kv72WEwwN-i2lg	Evesham Veterinary Clinic	NJ	Marlton	800 Rte 73 S	4	t	Doctors	0
e45a9e0020bd59f237250eb76be152c8	-T46yskrFsLdzc3FYFS_4w	Fairfield Inn & Suites	MO	St. Louis	4318 Butler Hill Rd	4.5	t	Event Planning & Services	0
2784b52501a883d25ed66534bd6848f7	-T5SfUI_QqgBrkq4D8Jn7w	Keg & Kitchen	NJ	Westmont	90 Haddon Ave	3.5	t	Event Planning & Services	2
22f3baddfc32092a737720187ebb7b76	-T8KkU584VcM-zIB1iRKaQ	Flowers By Jena Paige	PA	Exton	703 Old Valley Rd	4.5	t	Flowers & Gifts	0
66e749282c06cad03b9ab0e831520af2	-THauPUGjEYdwUAne95wWg	Z Wei Restaurant	PA	Exton	163 W Lincoln Hwy	3.5	t	Sushi Bars	2
847e2423137ffbb3a0c56b61ba147018	-TItgaP5oOYLDb8q5ILxeQ	Perino's Home & Garden Center	LA	Metairie	3100 Veterans Memorial Blvd	4	t	Shopping	0
c38109e975f73ca7ff6b013fb70e8926	-TOH0kmSwfAbPckNx0BBgw	Edwards Dashboard Diner	IN	Indianapolis	2126 S Sherman Dr	3.5	t	Restaurants	1
a23adbc6e66e9cd93d42b2ec9232c078	-TRXiliBZ2O2_BKyKQ32HA	Gyro Shack	ID	Boise	5602 W State St	4	t	Sandwiches	1
7cc1530b2177d13bc487feb6efa5c4d9	-TSPsir3LSLO9vVBkvkqUw	The Coffee Bean & Tea Leaf	CA	Carpinteria	4991 Carpinteria Ave	3.5	f	Coffee & Tea	0
d48987ad9c00b4d4399a137624ec2b9f	-TXzt6mq9ZgAeMpBr19qPQ	Mr. Appliance of Mid America	IL	Fairview Heights	815 Lincoln Hwy, Ste 101	4	t	Local Services	0
4b21ab31a744d9f94517708a48d5068f	-TZgzh-CIUQuPCSopuvXgA	OfficeMax	PA	Philadelphia	7231 Roosevelt Blvd	2.5	t	Office Equipment	0
d2df5492c5ee7c4c6f728b309e9a7884	-T_lkOvaK39R-Ufg6VUyxg	Magpie	PA	Philadelphia	1622 South St	4.5	f	Desserts	2
bcf27d353075416f27048f1182537e4f	-TboXPMTf45s24FPyD8OAA	Dunkin'	PA	King of Prussia	132 W. Dekalb Pike	2	t	Donuts	0
75603c0b8002f13005d39e6121b638f3	-TcixRtn5X3s9UUcs0lYvA	Planet Fitness	IN	Indianapolis	2740 Madison Ave	4	t	Active Life	0
57c282284de7bd3836e99998dc1f9d18	-TdNv5o5J2JjTmIuAbIWzw	East Falls Family Dentistry	PA	Philadelphia	3722-3724 Midvale Ave	3.5	t	General Dentistry	0
c8bcd2a418ecfc8282116b9bcb62a24e	-Thb5brv1ARwIa0j5HHBeA	Holiday Inn Express & Suites Indianapolis North - Carmel	IN	Carmel	9797 N Michigan Rd	3.5	t	Event Planning & Services	0
3516fd170a9dc0a6cc7b3ad0c967148b	-TjT3y-Glfnbt6LbKETAYg	Benchmark Eatery	CA	Santa Barbara	1201 State St	4	t	American (Traditional)	2
f10a738478a5298b01e63142080a574e	-Tnsc_b8dsWuAq1wQugKZA	Mi Tenampa	IN	Indianapolis	11915 Pendleton Pike, Ste L	4	t	Restaurants	2
a5c7761568abc5f2e4158da81469b8a2	-Tskf8WK17rb3ZfeFuRSWA	Palace Café	LA	New Orleans	605 Canal St	4	t	Seafood	2
d16d69e38f2615a289596b45c8f2224e	-TvOej9t6jCE7S7BmMZAqg	Elite Donuts	FL	Sun City Center	3824 Sun City Center Blvd	4	t	Food	1
802a6a5f6ac6930b44931509cd0c6f4d	-TzFN6nWvbVRARY2B11Epg	Mimi's Cafe	AZ	Tucson	4420 N Oracle Rd	3.5	f	American (Traditional)	2
d0a75b6838fb26f94246d89b96b46279	-U-pHjIXOpx9__tmzOrqLg	Super Suppers	TN	Franklin	1031 Riverside Dr, Ste M	5	t	Fast Food	2
6999dbcdc597287590bd23fca3bd40be	-U-yRyAgo2JuKNS108XZOA	Pine Hill Pizza And Grill	NJ	Pine Hill	1193 Turnerville Rd	4	t	Restaurants	1
f368952da7ed8df6d76c7eda3645ed80	-U1GtVyd_kUo9a2P6pYFsQ	L&H Bridal	PA	Philadelphia	9355 Old Bustleton Ave	3.5	t	Formal Wear	0
94e4aaa9c876dfb31fb2b2fea5d4e68f	-U1xpWbkKmTQ3YCElPSW6A	Niki's Gyromania	FL	Spring Hill	12578 Spring Hill Dr	4	t	Food	1
8d377616e393c5ae04b46a3ed6d4f530	-U6SPnTxLtAGiWefAPOccQ	Alliance Credit Union	MO	Fenton	1280 South Highway Dr	2	t	Financial Services	0
04125fed58c7e921594ffa08ce0cbcd6	-U6zkKlNw3HiNbuzR-x3jA	Lord Chaz Tours	LA	French Quarter		4.5	t	Hotels & Travel	0
97c02318b50e2ff8c6c30073dc40398c	-U9TReQXc8qt5Xqv401xZA	McBrien Contracting	PA	Wyndmoor	816 Pleasant Ave	5	t	Roofing	0
f9f797ea5ee6eb961e895a067ec97ffe	-UEeCTgxud4OGWshX4x-jw	Drip Affogato Bar	LA	New Orleans	703 Carondelet St	4.5	t	Coffee & Tea	0
46914446250436fe22a5c890d61d9e79	-UEuWmF0ZKLQIBqiG8lUgw	Speedway Veterinary Hospital	AZ	Tucson	3736 E Speedway Blvd	4.5	t	Pets	0
542d5ea4e03359caf9501103f3fda83e	-UJ7ZTb3zfmqZogmy3fnGg	Bellini	PA	Philadelphia	220 S 16th St	3	t	Wine Bars	2
bbc222e648671ccf0e8da5d8fde26fac	-ULw4StPb3g2JYWGoBd33Q	Hull's HVAC	PA	Jenkintown	223 Ray St	2	t	Appliances & Repair	0
f33bc8d79900cc9384bd9c45386e3abf	-UPGZt_y8IB2FZ1KNqdFaw	Cupcakeology	PA	Collingdale	1101 Macdade Blvd	4.5	f	Desserts	0
085dd3b01c7898a350ec004665c773ea	-UPrwz4Ac25g9-drMmrTuQ	Petco	IN	Carmel	2160 East 116th St	3.5	t	Pet Sitting	0
d8f336746a21150086b6cbacf44e9bcc	-UPvmVCG5WQfLIA-p7KI2A	Popeyes Louisiana Kitchen	NJ	Mount Holly	1851 Burlington Mount Holly Rd	1.5	t	Restaurants	1
7fe2f52816f2b1fe4591b879bbfcfda6	-URZo3UM0sh3Vk-jUKvzYQ	Airhart	NV	Spanish Springs		3.5	f	Home Services	0
c91d5703bd2d3b03ff06c330ea9556ca	-UYMLGjgQ9kCTU24sVynYQ	Abington Smile Center	PA	Abington	1501 Old York Rd	3	t	Health & Medical	0
83f4a741079530dd01102539446c5750	-UcTo6lcikO1IPmh4t2ObA	Sakura	NJ	Merchantville	47 S Centre St	4.5	t	Steakhouses	2
0ffa59b1d556310d0b3f01dc1bd80d84	-Uk40qVPcybapBVXIKHQHw	Pediatric Dentistry of Brandon	FL	Brandon	107 W Robertson St	4.5	t	Pediatric Dentists	0
62ca275091b909bfc3befc1ae682b0b3	-Um8zHmAF3T20C7aKCjndg	Nail Holics Spa	FL	Riverview	6427 US Hwy 301 S	3.5	t	Skin Care	0
962820531d582f0835b165853df9c53f	-UnqbhdN3Kdj0Z1q8dPMXg	Main Line Health Center In Newtown Square	PA	Newtown Square	3855 West Chester Pike	3	t	Health & Medical	0
6120b76a9732d430bed4e9a5dc92db3b	-UrD7tfnXNmI4eH9Ft6XZw	Aikido of Reno	NV	Reno	135 S Wells Ave	5	t	Fitness & Instruction	0
3ebf2deabf1d9e9cf2a34bc8a5d9387d	-Uu4DGZTZPsfffQC2fpsAA	Dragon II Chinese Restaurant	PA	Drexel Hill	4806 Drexelbrook Dr	4	t	Chinese	1
14e25693b8de13fd9948b07790a7c432	-Uxhjv9aZ-qE-2VDGXo4Iw	Lavender And Lace	NJ	Mantua	130 Bridgeton Pike	4	t	Flowers & Gifts	2
e2d2b759923c012316bd392ae217b7c2	-Uzw3Hvy1KBNxak9vWsYyQ	Riverwinds Restaurant	NJ	West Deptford	1075 Riverwinds Dr	3	t	Seafood	3
d9cd550163885cefdfbdd2614a9c1cf7	-V1Cyer_UWiUFyAkdz1ISA	Empire Today	TN	Nashville		1.5	t	Carpet Installation	0
39be562ca27703d0ee009ac82e6dc719	-V4mOW2jGViwiqkavT_2Uw	Squeaky Kleen Car Wash	FL	Tampa	14542 Bruce B Downs Blvd	1	t	Car Wash	0
4d20265116fc0d091eb22eca39719ddf	-V60XTbkUWtimOw5qTzozw	Domino's Pizza	FL	St Petersburg	6511 4th St N	2.5	t	Restaurants	1
7efb18d89946a8ff3c686bb7b8d0c882	-V8WjHXv-BG2btzP8BBXXg	Lumber Liquidators - Cherry Hill	NJ	Cherry Hill	1205 Warren Ave	2	t	Home Services	0
89ee28ba16e3c029e130d78cd5592272	-VBV5IFRw2cggnsVhEkVkw	CVS Pharmacy	PA	Souderton	700 PA-113	2	t	Shopping	0
f618d4286945a0786b85a7b2fcd520fe	-VBhLd8DAz2VyDF3YBMH4g	Heritage Hardwood Floors	FL	Saint Petersburg	4450 60th Ave N	4	t	Flooring	0
3b2c9c5d60f473ea82ea78d153902003	-VEGatH4Ea3anbCS4wjgIQ	Jade Harbor	PA	Philadelphia	6863 Bustleton Ave	3.5	t	Dim Sum	2
8f7ac386c73b20e67a69e1808d0be5c2	-VEUjwiofZim3ETgbtuVWg	Cornerstone Health and Family Practice	AZ	Tucson	2828 N Stone Ave	3	t	Health & Medical	0
4c0b663654f3dda283deb224c686b8b4	-VGUpTEsCUE9gJk50gbU6w	JetBlue	PA	Philadelphia	8500 Essington Ave	3.5	t	Airports	0
267f65f3cb26fd8bf07a39d7acd07263	-VHgGQzPP5UWg46cmqztYA	Gentle Dental Reno South	NV	Reno	800 S Meadows Pkwy, Ste 100	3	t	Health & Medical	0
a0529db83eaa1f21e9886ee9ef90be35	-VHqHLVWOLb1BsP9H-h7Ig	The Alley	AB	Edmonton	6183 Currents Drive NW	4	t	Food	0
8567d72572e7c4779aec4645154cb110	-VSwgI_ntmabex4-wH92BA	Long Hollow Golf Course	TN	Gallatin	1080 Long Hollow Pike	3	t	Golf	0
b8a846656223611b061e08ff8401fcbd	-VTHdEpkP_0Q7pMC5uemcQ	Empire Pizza	NJ	Bordentown	170 Rte 130	4	t	Restaurants	1
f48e497d34d6e283e08119e36fef4b18	-VTvQDLzXrlntLdo-uLqwg	Dewey's Liquor	FL	Tampa	5303 E Busch Blvd	4.5	t	Beer	2
60bcfec183971561faa0fcdd3eceb2d8	-VUlZr3uwQ5evudKjNIHrQ	Universal Auto Repair	NJ	Cherry Hill	800 State Highway 70 NW	4.5	t	Auto Repair	0
83531f54807b749c0e0030d166f66dca	-VXcrZIhuVElGIgJ03Hj9Q	Inn Between	IL	Granite City	5200 Maryville Rd	4.5	t	Mexican	1
9b89eb930264c4ebaa7192f8bedd0c3c	-VbgAouMu1xb2VVU-kPdcA	Sage Clinic	PA	Newtown Square	3605 Winding Way	5	t	Health & Medical	0
5d7d338c79fd1965d364567f2bec1017	-VbtijUhH4xVP7cZbEo6-Q	Ted's Montana Grill - Christiana	DE	Newark	3194 Fashion Center Blvd	3.5	t	Nightlife	2
d93d6cdd15775ccea264eda773e9a613	-Vds9RW_0o3TfgWd0wnjGQ	Sherwood Honda	AB	Sherwood Park	30 Automall Road	2	t	Tires	0
b38f111c052d55fc57eb33df000b0ca0	-VfLXThgY1Qz3ODVwFuEzw	Sweet Dreams Desserts	FL	Tampa		1.5	t	Desserts	0
13c36662ca4538e56697e23fbe6cba1b	-ViL2mk4dnHziYKjBNdSGw	Shoreline Island Resort	FL	Madeira Beach	14200 Gulf Blvd	4	t	Event Planning & Services	0
85ea3a50670f0fef03aef8179369dcc3	-VieIN-zsINi1ToNY5CHvg	Five Star Moving	NV	Reno		4.5	t	Movers	0
9cfc6de4df52a12a9f5f75523ae80ab7	-VlBFlHwX-Pt6Xyzs9roGw	Superior Seafood & Oyster Bar	LA	New Orleans	4338 St Charles Ave	4	t	Brasseries	2
0a5bb02ec93aed873f49c02dfbfd3fb0	-VwJsTvH8dJJGjpfe_jJIA	Pitman Yacht Services	FL	Tarpon Springs	1058 Island Ave	2.5	t	Boat Repair	0
a67be5ee1ba695629d8f5e3d15da2a17	-VxMtgvETrk7a7_WQu4gXA	Hooters	TN	Hermitage	4119 Lebanon Pike	2	t	Sports Bars	2
d4275136ce092c5b487c4437bc91cb58	-W0tnXYJ4WuxLjzmbwlVAQ	Tavolo V	MO	Saint Louis	6118 Delmar Blvd	4	f	Mediterranean	2
4ca0901502a7249418d4181a003aee4b	-WAOPYXWLomXvcX5Jtbz0A	Tito's Mexican Restaurant - Nolensville	TN	Nashville	3 Burkitt Commons Ave, Ste 315	4.5	t	Event Planning & Services	2
65b7c7344c4c59266100391a26bd0de4	-WDgTVpOnos_74mgs-nKeg	Creative Dinettes & Bar Stools Furniture Store	NJ	Deptford	1329 Hurffville Rd	5	t	Kitchen & Bath	0
d877ee937d6d79affde0f7bf75a047d5	-WFaU3i9zztFMO7WoPAPcw	Dayton Andrews Dodge Chrysler Jeep Ram	FL	Saint Petersburg	2301 34th St N	2	t	Car Rental	0
f261ce05d8f53fbb350e0a92ae5f8858	-WLCdaCEA4JaGAFTK3_shg	Crossfit Hyde Park	FL	Tampa	1335 W Gray St	5	t	Interval Training Gyms	0
ce1cb2e21f1acee4da204e4d9c9af57b	-WQjN0W4CD5sw2DywN11NQ	Einstein Bros. Bagels	FL	Tampa	619 S Dale Mabry Hwy	2.5	t	Food	1
cb49c2aa2d535c185a1a13825c06d9b2	-WR3C5x_Kr4IpPDTXtYA0A	Furnace Family	AB	Edmonton	1-10351 61 Ave NW	4.5	t	Water Heater Installation/Repair	0
2fc2d510d4202cae8de5da6239eef64e	-WUHfRZ7a5NQA4TyGExggQ	Family Holland Dental	PA	Holland	295 Buck Rd, Ste 109	4	t	General Dentistry	0
db6b0efffd5a70dbe9d8a21a923f6557	-WXmyccE1YUqO3mA3Uu1Xw	VP Square	MO	St. Louis	3611 Juniata St	4.5	f	Food	2
14eae877a196007f9cd8e06b2aad587d	-WY6gUBgI5aFsvzqhJgLlg	Medi-Weightloss Tampa	FL	Tampa	3202 W Kennedy Blvd, Unit 2	3.5	t	Health & Medical	0
4ded846a40a422dde74c3049f208e372	-W_4VTx9XzrTHQ3G7vwmWA	Sri Ganesha Hindu Temple	TN	Nashville	521 Old Hickory Blvd	4	t	Hindu Temples	0
ea42dae334732d8ee17d8f65332951ef	-W_xAFTRKKOg5PvulS0G8A	Nashville Home Inspection	TN	Nashville	1905 Boscobel St	5	t	Home Services	0
e79392cfb12a5003da66aa17d13d32b7	-WbAIZ0knpIlkbOWUNMPmw	Floris Spa & Nail	PA	Horsham	100 Welsh Rd	2.5	t	Nail Salons	0
d845d7d14d8c20fbe569bc972544a2b7	-Wd211SSx5bvoPI_Wm7wew	Kollin's Service Station	LA	New Orleans	4724 Magazine St	4.5	f	Tires	0
0b030f09de55a8fffb9e479c8dea1cef	-Wd5KqFszREg0XdXfSv5tg	Starbucks	TN	Nashville	1 Terminal Dr	2.5	t	Restaurants	2
ca506686bcd481435c0ce3e4eb2795b3	-WdP27iHuFCUlgcRgFN2Gg	Snappy Tint	LA	New Orleans		5	t	Shades & Blinds	0
17c1854382a12f2e45f1076fa2cd3b6f	-WfGgYMcJKttsCu7WDrBrg	Mikie's Pub	IN	Indianapolis	5135 S Emerson Ave	3.5	t	Coffee & Tea	1
7ab3a441d8a4d8c31675e32d8b8c3df6	-WgD54ji0_MgHWgf9WBXrQ	Ali Baba	LA	New Orleans	732 Saint Peter St	4	f	Middle Eastern	1
24e7fab77e4dfa7c4e7da032ecf531e4	-WjTNKDYRyagBFCpHmkqVA	La Hacienda Mexicana	FL	Tampa	5537 Sheldon Rd	4	t	Restaurants	1
713e8e87c79aa4bcee55061d4aecfc01	-Wje8TlpL3mogkJ8vp0JQA	Classic Design	CA	Santa Barbara	129 N Milpas St	4.5	t	Body Shops	0
e9b92006bdc3a49aed762754c05d7172	-WmHJUyWyOQr8DkWx8dtKQ	East Nashville Doulas	TN	Nashville	1010 Elvira Ave	5	t	Doulas	0
e87035268b5d76c469412f328e95341a	-Wv0KRW7vv77bjOKLrxpXg	Dunkin'	FL	Lithia	16645 Fishhawk Blvd	2.5	t	Donuts	0
83ed131bd2d990ce1add107eca22087a	-WvUB8bDBNXuvTU9i-ijCA	New Orleans Original Daiquiris	LA	Metairie	210 Veterans Blvd, Ste C	4	t	Bars	0
a2774816652525637ac016b090a2c784	-Wvkgm0KtEXaCGlSc-Zalg	Fiore's Restaurant	FL	Ruskin	3808 Sun City Center Blvd	3	t	Breakfast & Brunch	1
318dfbd97a412ecf697efa6dbabd5060	-WwQB3rYr_d_1guOcnsGFg	Avis Car Rental	AZ	Tucson	3924 W Ina Rd	2	t	Hotels & Travel	0
66f4e974d65416896dd018b02bbc2576	-WyB2NOCgroAXIsRjmcw8w	Loyalty Lawn Care	MO	Saint Charles	2070 Exchange Dr	4	t	Pest Control	0
3dfa14bb5c1e7bb6c19257772c99f844	-Wyh5nrgFXVlkkbb1xC1yg	McCoy's Auto Service Center	PA	Philadelphia	2323 Ridge Ave	2	t	Transmission Repair	0
13b19d834385835401cda435175a3891	-X6ITNozAhXT4uVBjdCBUA	Absolute Smile	PA	Philadelphia	6737 Harbison Ave	3.5	t	Cosmetic Dentists	0
8e542d73359de68a90cd434e91987d43	-X6sw58z7yoFq0UuF9EoNw	Studio 108 Yoga & Holistic Healing	FL	Tampa	11059 Countryway Blvd	5	t	Fitness & Instruction	0
43727af63d6ca02d25515a3c38ce2ca7	-XClcHTlMjH-PBqV2l_KXA	Pennsylvania Dental Group	PA	Philadelphia	1740 South St, Ste 504	4.5	t	Dentists	0
37ea0b8f4ca7b4913aa1e47167e2eaf1	-XFGOFiHD8AE3ihfErB-uQ	Wellington Apartments	PA	Philadelphia	135 S 19th St	4	t	Real Estate	0
4cb336940e4566318de056f0b22da1d7	-XHypp9GLYacmEmfCThciw	Elan Financial Services	MO	Saint Louis	9321 Olive Blvd	1	t	Financial Services	0
7396a4776a5f2719917785e0e3aff21c	-XLUV0Pj45wQnV6UERlXUA	NALS Apartment Homes	CA	Santa Barbara	920 Garden St, Ste A	1.5	t	Apartments	0
790c6b3ef6c85b39fa823bc689d00143	-XMVIb4yTanDDGt4HcRQpQ	Flynn M James, DDS	AZ	Tucson	12470 N Rancho Vistoso Blvd, Ste 100	4.5	t	General Dentistry	0
756856a75b1e55eb53def07185d01246	-XPVzTyV25KTLUxLyQ6hOg	Ron's Shoe Repair	IN	Indianapolis	8512 Westfield Rd	4	t	Shoe Repair	0
61ff3e5e4ab0200768675c664c3f08e6	-XT0u3W54Agfj66iaRCufg	Air Time Air Conditioning and Heating	FL	Valrico	110 N Mulrennan Rd	2	t	Heating & Air Conditioning/HVAC	0
8e538ee54e3da70303495a92d6276aaf	-XYyt68hOYRrZm6SkyY3FQ	Society Of Beauty	IN	Carmel	12545 Old Meridian, Ste 100	4	t	Skin Care	0
212b1f8b0dea06bff2564c37edb6f270	-XcUlpWp-9JvJCKtzfufhw	CarSmart	TN	Hendersonville	1023 W Main St	3.5	t	Automotive	0
6267304519c5e2910bb717cc19c23fd7	-Xey06RuVLCqClXwirk2yQ	Taco Bell	FL	Seffner	706 Martin Luther King Jr. Blvd.  W	1.5	t	Fast Food	1
e9cfd17b8b44de7d09fe0fd0feb90046	-XjAOOYVnUIHUxxjNcpUmQ	Yellowstone Clothing Inc	CA	Santa Barbara	527 State St	3.5	f	Shopping	0
b6a9e97207b36abc27ebea816417764a	-XkhUfDWlsD_EQaPhh0IBg	Buckingham Pediatrics	PA	Buckingham	4870 Old York Rd	2.5	t	Doctors	0
c0d0c07415d3c279896772c4c9864942	-XnKdSHmeGifb4y2DcFXew	Public Greens	IN	Indianapolis	8702 Keystone Crossing	4	f	Restaurants	2
58fc304a984d168b0fcaac3b2ddc6dc1	-XrnSXHLYkHYofo4tjBSIw	Ashley HomeStore	AB	Edmonton	13932 137th Avenue NW	2	t	Home Decor	0
19fe41264682939ee5c1e90780648511	-Xuj49w-yxbvTXHfoXbnsA	Luxe Nail	AZ	Tucson	4830 S Calle Santa Cruz, Ste 120	3.5	t	Beauty & Spas	0
10da45e57371f3aac37b92781efab2eb	-XxLBDwnc3Fs6-4QxllbsA	Angler 360 Bait Tackle and Apparel	FL	Dunedin	290 Causeway Blvd	5	t	Boating	0
78e83fccf8f70702ee5142c65fdc6618	-Xzvm1LxWyO7QZu9Q0UcSw	Subway	NV	Reno	3270 Kietzke Ln	2.5	t	Breakfast & Brunch	1
52cc3e1e3bb45bf3076047ec563d9869	-Y0d5ckFTrjvzxZCQoxhhQ	Trattoria Pasquale	FL	Tampa	4334 S Manhattan Ave	4	f	Italian	2
1aeaed45ba291d697fb97ab8fea8591a	-Y3htUtPT7AMBgjx9R9PhQ	Gertrude Hawk Chocolates	PA	Springfield	1250 Baltimore Pike	3.5	f	Food	0
d7aa13e701f7e357bb058136827a6566	-YC81xKbSenKaCrtFZpRfQ	Circle K	AZ	Tucson	5365 N La Cholla Blvd	3	t	Automotive	0
e36080ab014d91841e1687f79ad8d53f	-YDYk83kO5ek-h4Fdu-Ugg	Courthouse Café & Catering	NJ	Trenton	192 S Broad St	3.5	t	Restaurants	1
129da5212185273d1d5b48e57e79125c	-YDlZ4hCDx2TkpOrSTsXhg	Brock Animal Hospital	FL	Pinellas Park	10660 66th St N	4	t	Pet Services	0
72e0a2abd540cb917456baf91c2a7bed	-YINXyvMrVXreC5iF9zCfw	At Home	IL	O'Fallon	1287 Central Park Dr	3.5	t	Home & Garden	0
203ac2ef4d63aaa888516d2e30fcad85	-YTipfQ0Yj0iF7m921rhmQ	Foose Grill	PA	Philadelphia	5143 Baltimore Ave	4.5	t	American (Traditional)	1
76da96f38a0bd882ea6e0374304fd7bf	-YWXj09yYXCFv7An8GeIiw	Cuticle Corner	PA	King of Prussia	180 Town Center Rd	4	t	Waxing	0
1d3a20d5f6b95a89ab760f39e000149e	-YZ1R9bhOjJaqrsfH0GZGQ	A Cut Above Family Hair Care	AZ	Tucson	3960 N Oracle Rd	4.5	t	Hair Salons	0
6b8089e98938621eb3f888c8a32180bb	-Y_Iy2E-yAYyUuddwvW0rQ	FedEx Ship Center	MO	Maplewood	3025 S Hanley Rd	2	t	Local Services	0
