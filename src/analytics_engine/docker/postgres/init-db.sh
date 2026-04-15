#!/bin/bash
set -e


psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL


   -- Tạo schema để chứa dữ liệu thô (lớp Bronze)
   CREATE SCHEMA IF NOT EXISTS bronze;


   -- Tạo schema để chứa dữ liệu đã được làm sạch (lớp Silver)
   CREATE SCHEMA IF NOT EXISTS silver;


   -- Tạo schema để chứa các bảng đã được mô hình hóa cho phân tích (lớp Gold)
   CREATE SCHEMA IF NOT EXISTS gold;


EOSQL

