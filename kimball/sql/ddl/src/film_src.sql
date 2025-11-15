create extension postgres_fdw; -- устанавливаем -> появилось в списке расширений | есть документация


-- создаем сервер
create server film_pg
	foreign data wrapper postgres_fdw 
	options (
		-- адрес базы к которой подключаемся
		--host 'ee844c62b6df',
		dbname 'dvdrental'
		--port '5432'
	);

-- создаем пользователя под которым будем подключаться к основной базе данных
-- происходит мэппирование - для пользователя п1 из бд1 используй пользователя п2 из бд2
-- если пользователь postgres обращается к film_pg, то использовать следующие данные
create user mapping for 
	postgres server film_pg
	options (
		user 'postgres', -- можно указать другие значения
		password 'postgres'
	);

-- создаем схему, которая будет показывать что у нас в бд источнике - виртуальная схема
create schema film_src authorization postgres; -- обращаемся под пользователем postgres, который в мэпирование

-- копируем кастомные типы данных из бд источника в схему паблик
CREATE TYPE public."mpaa_rating" AS ENUM (
	'G',
	'PG',
	'PG-13',
	'R',
	'NC-17');

CREATE DOMAIN public."year" AS integer
	CHECK (VALUE >= 1901 AND VALUE <= 2155);

-- привязываем бд источник: схема public к схеме film_src
import foreign schema public from server film_pg into film_src;
