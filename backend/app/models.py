# Skeleton SQLAlchemy models (to be expanded)
from sqlalchemy import Column, Integer, BigInteger, String, Boolean, DateTime, Text, ForeignKey
from sqlalchemy.orm import relationship
from .database import Base

class Org(Base):
    __tablename__ = "orgs"
    id = Column(BigInteger, primary_key=True)
    code = Column(String, unique=True, nullable=False)
    name = Column(String, nullable=False)

class User(Base):
    __tablename__ = "users"
    id = Column(BigInteger, primary_key=True)
    org_id = Column(BigInteger, ForeignKey("orgs.id"), nullable=False)
    name = Column(String, nullable=False)
    department = Column(String)
    phone_mobile = Column(String)
    phone_desk = Column(String)
    email = Column(String)
    status = Column(String, nullable=False)  # PENDING/ACTIVE/REJECTED
    password_hash = Column(Text, nullable=False)

class Vehicle(Base):
    __tablename__ = "vehicles"
    id = Column(BigInteger, primary_key=True)
    org_id = Column(BigInteger, ForeignKey("orgs.id"), nullable=False)
    plate4 = Column(String, nullable=False)
    nickname = Column(String)
    type = Column(String)
    notes = Column(Text)
    is_active = Column(Boolean, default=True)

class Recurrence(Base):
    __tablename__ = "recurrences"
    id = Column(BigInteger, primary_key=True)
    org_id = Column(BigInteger, ForeignKey("orgs.id"), nullable=False)
    pattern = Column(Text, nullable=False)
    # ends_at handled in SQL migration

class Booking(Base):
    __tablename__ = "bookings"
    id = Column(BigInteger, primary_key=True)
    org_id = Column(BigInteger, ForeignKey("orgs.id"), nullable=False)
    vehicle_id = Column(BigInteger, ForeignKey("vehicles.id"), nullable=False)
    requester_id = Column(BigInteger, ForeignKey("users.id"), nullable=False)
    start_at = Column(DateTime, nullable=False)
    end_at = Column(DateTime, nullable=False)
    purpose = Column(Text)
    status = Column(String, nullable=False)  # REQUESTED/APPROVED/REJECTED/CANCELLED
    recurrence_id = Column(BigInteger, ForeignKey("recurrences.id"), nullable=True)
