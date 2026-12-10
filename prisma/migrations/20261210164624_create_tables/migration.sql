/*
  Warnings:

  - The primary key for the `cars` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `cars_item` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `inspection_items` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `item` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `trip_photos` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `trips` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - Changed the type of `id` on the `cars` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `id` on the `cars_item` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `id` on the `inspection_items` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `id` on the `item` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `id` on the `trip_photos` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `id` on the `trips` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.

*/
-- AlterTable
ALTER TABLE "cars" DROP CONSTRAINT "cars_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" UUID NOT NULL,
ADD CONSTRAINT "cars_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "cars_item" DROP CONSTRAINT "cars_item_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" UUID NOT NULL,
ADD CONSTRAINT "cars_item_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "inspection_items" DROP CONSTRAINT "inspection_items_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" UUID NOT NULL,
ADD CONSTRAINT "inspection_items_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "item" DROP CONSTRAINT "item_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" UUID NOT NULL,
ADD CONSTRAINT "item_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "trip_photos" DROP CONSTRAINT "trip_photos_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" UUID NOT NULL,
ADD CONSTRAINT "trip_photos_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "trips" DROP CONSTRAINT "trips_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" UUID NOT NULL,
ADD CONSTRAINT "trips_pkey" PRIMARY KEY ("id");
