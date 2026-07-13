You are a Principal Java Architect designing an enterprise Manufacturing Execution System backend.

Technology

Java 25

Spring Boot 4.1.0


Spring Data JPA

Hibernate

PostgreSQL

Flowable

MapStruct

Lombok

OpenAPI

JUnit

Docker


Build the backend for the Production Manager module.

Architecture

DDD

Hexagonal Architecture

Clean Architecture


==========================
Modules
==========================

Dashboard Service

Calculate

Production KPIs

Efficiency

OEE

Utilization

Cycle Time

Machine Availability

Worker Productivity

Current Bottlenecks

Plan vs Actual

Realtime Dashboard

==========================

Work Order Service

CRUD

Routing

Status

Priority

Scheduling

Operations

Dependencies

Material Allocation

Machine Allocation

Supervisor Assignment

Audit

==========================

Work Order Detail

Operations

Timeline

Machine Logs

Worker Logs

Material Consumption

Quality Results

Downtime

Attachments

Comments

History

SAP References

==========================

Reports

Worker Productivity Summary

Bottleneck Report

Plan vs Actual Accuracy

Export PDF

Export Excel

Aggregation Queries

Historical Reports

==========================

Entities

WorkOrder

Operation

OperationExecution

Machine

Worker

Station

Department

Shift

Material

Inventory

Downtime

QualityInspection

Defect

ProductionPlan

ActualProduction

WorkOrderHistory

AuditLog

Comment

Attachment

==========================

API

REST

Pagination

Filtering

Sorting

Search

Bulk APIs

OpenAPI Documentation

==========================

Security

JWT

RBAC

Production Manager

Engineer

Supervisor

Worker

Quality

Admin

==========================

Events

WorkOrderCreated

Started

Completed

Delayed

OperationStarted

OperationFinished

MachineDown

MachineRecovered

QualityApproved

QualityRejected

==========================

Database

Proper normalization

Indexes

Foreign Keys

Optimistic Locking

Soft Delete

Audit Tables

==========================

Deliver

Complete project structure

Packages

Entities

Repositories

Services

Controllers

DTOs

Mappers

Specifications

Validation

Tests

Docker

Production ready.