import { MikroORM, PostgreSqlDriver } from '@mikro-orm/postgresql';
import { DB_STRING } from '$env/static/private';
import {
	Address,
	Cart,
	ItemCart,
	Order,
	OrderItem,
	Product,
	User
} from '$lib/server/models/models';
import { building } from '$app/environment';

export const orm = building
	? undefined
	: await MikroORM.init({
			entities: [Address, Cart, ItemCart, Order, OrderItem, Product, User],
			clientUrl: DB_STRING,
			allowGlobalContext: true,
			forceEntityConstructor: true,
			driver: PostgreSqlDriver
		});

// stfu. complains are prohibited
export const em = (orm as MikroORM)?.em;
