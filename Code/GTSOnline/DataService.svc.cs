﻿// *******************************************************************************
// Module       : DataService.svc.cs
// Created By   : Raza us Samad (raza)
// Created On   : 10-Nov-2011
// Description  : This class implements WCF Service Interface
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// raza     Nov 11, 2011        Membership
// raza     Nov 14, 2011        Booking/Ticketing
// raza     Nov 15, 2011        DataServices
// raza     Nov 15, 2011        Use microsoft lib without DataManager
//                              GetTotal Method
// *******************************************************************************

using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.ServiceModel;
using System.ServiceModel.Activation;
using System.Web.UI.WebControls;

using GTSOnline.BusinessObject;
using Microsoft.Practices.EnterpriseLibrary.Data.Sql;

namespace GTSOnline
{
    [AspNetCompatibilityRequirements(RequirementsMode = AspNetCompatibilityRequirementsMode.Allowed)]
    [ServiceBehavior(InstanceContextMode = InstanceContextMode.PerSession)]
    public class DataService : IDataService
    {
        #region Constant
        // Membership Account
        private const string SpValidLogin = "usp_ValidLogin";
        private const string SpGetMemberDataTable = "usp_Get_Member";
        private const string SpGetMemberDataView = "usp_Get_MemberDataView";
        private const string SpSetLastLogin = "usp_SetLastLogin";
        private const string SpSaveMember = "usp_Save_Member";
        // Booking/Ticketing
        private const string SpInsBookingTicket = "usp_Ins_BookingTicket";
        private const string SpGetBooking = "usp_Get_Booking";
        private const string SpGetTicketList = "usp_Get_TicketList";
        private const string SpCancelTicket = "usp_Cancel_Ticket";
        private const string SpCancelBooking = "usp_Cancel_Booking";
        private const string SpGetFare = "usp_Get_Fare";
        // GlobalServices
        private const string SpGetEnumerationValues = "usp_Get_Enumeration";
        private const string SpGetEnumerationValueById = "usp_Get_LocationById";
        // Table Column Fields
        private const string ColEnumerationValueId = "pkEnumerationValueid";
        private const string ColEnumerationValue = "EnumerationValue";
        private const string ColLoginId = "LoginId";
        private const string ColPassword = "Password";
        private const string ColMemberFullName = "MemberFullName";
        private const string ColDateOfBirth = "DateOfBirth";
        private const string ColCreatedDate = "CreatedDate";
        private const string ColLastLogin = "LastLogin";
        private const string ColGender = "Gender";
        private const string ColMaritalStatus = "MaritalStatus";
        private const string ColContact = "Contact";
        private const string ColAdultFare = "AdultFare";
        private const string ColChildFare = "ChildFare";
        private const string ColInfantFare = "InfantFare";
        private const string ColTaxesAndFees = "TaxesAndFees";
        private const string ColEmail = "Email";
        private const string ColPkMemberId = "pkMemberId";
        private const string ColIsDefault = "IsDefault";
        #endregion

        #region Member Variable
        // DataService Specific
        private static string connectionString = ConfigurationManager.ConnectionStrings["ItimGTSConnection"].ConnectionString;
        private static SqlDatabase _database;
        #endregion

        #region Constructor
        public DataService()
        {
            _database = new SqlDatabase(connectionString);
        }
        #endregion

        #region Method
        public bool SaveMember(Member member)
        {
            int result = -1;

            try
            {
                result = _database.ExecuteNonQuery(SpSaveMember, member.PkMemberId, member.LoginId, member.Password,
                            member.MemberFullName, member.Email, member.Gender, member.MaritalStatus, member.Contact,
                            member.DateOfBirth);
            }
            catch (SqlException exp)
            {
                throw exp;
            }
            catch (Exception exp)
            {
                throw exp;
            }

            return result > 0;
        }

        public bool IsValidLogin(string loginId, string password)
        {
            object result;

            try
            {
                result = _database.ExecuteScalar(SpValidLogin, loginId, password);
            }
            catch (SqlException exp)
            {
                throw exp;
            }
            catch (Exception exp)
            {
                throw exp;
            }

            return result != null;
        }

        public bool SetLastLogin(string loginId)
        {
            int result = -1;

            try
            {
                result = _database.ExecuteNonQuery(SpSetLastLogin, loginId);
            }
            catch (SqlException exp)
            {
                throw exp;
            }
            catch (Exception exp)
            {
                throw exp;
            }

            return result > 0;
        }

        public Member GetMemberData(string loginId)
        {
            Member member = new Member();
            IDataReader reader = _database.ExecuteReader(SpGetMemberDataView, loginId);

            while (reader.Read())
            {
                member.LoginId = reader.GetValue(reader.GetOrdinal(ColLoginId)).ToString();
                member.Password = reader.GetValue(reader.GetOrdinal(ColPassword)).ToString();
                member.MemberFullName = reader.GetValue(reader.GetOrdinal(ColMemberFullName)).ToString();
                member.Gender = reader.GetValue(reader.GetOrdinal(ColGender)).ToString();
                member.DateOfBirth = DateTime.Parse(reader.GetValue(reader.GetOrdinal(ColDateOfBirth)).ToString());
                member.MaritalStatus = reader.GetValue(reader.GetOrdinal(ColMaritalStatus)).ToString();
                member.Contact = reader.GetValue(reader.GetOrdinal(ColContact)).ToString();
                member.CreatedDate = DateTime.Parse(reader.GetValue(reader.GetOrdinal(ColCreatedDate)).ToString());
                member.LastLogin = DateTime.Parse(reader.GetValue(reader.GetOrdinal(ColLastLogin)).ToString());
                member.Email = reader.GetValue(reader.GetOrdinal(ColEmail)).ToString();
            }

            return member;
        }

        public DataTable GetMemberView(string loginId)
        {
            return _database.ExecuteDataSet(SpGetMemberDataView, loginId).Tables[0];
        }

        public DataTable GetMemberTable(string loginId)
        {
            return _database.ExecuteDataSet(SpGetMemberDataTable, loginId).Tables[0];
        }

        public List<string> GetMemberByLogin(string loginId)
        {
            List<string> list = new List<string>();
            IDataReader reader = _database.ExecuteReader(SpGetMemberDataView, loginId);

            while (reader.Read())
            {
                list.Add(reader.GetValue(reader.GetOrdinal(ColLoginId)).ToString());
                list.Add(reader.GetValue(reader.GetOrdinal(ColPassword)).ToString());
                list.Add(reader.GetValue(reader.GetOrdinal(ColMemberFullName)).ToString());
                list.Add(reader.GetValue(reader.GetOrdinal(ColGender)).ToString());
                list.Add(reader.GetValue(reader.GetOrdinal(ColDateOfBirth)).ToString());
                list.Add(reader.GetValue(reader.GetOrdinal(ColMaritalStatus)).ToString());
                list.Add(reader.GetValue(reader.GetOrdinal(ColContact)).ToString());
                list.Add(reader.GetValue(reader.GetOrdinal(ColCreatedDate)).ToString());
                list.Add(reader.GetValue(reader.GetOrdinal(ColLastLogin)).ToString());
                list.Add(reader.GetValue(reader.GetOrdinal(ColEmail)).ToString());
                list.Add(reader.GetValue(reader.GetOrdinal(ColPkMemberId)).ToString());
            }

            return list;
        }

        public void EndSession()
        {

        }
        // end

        // Booking/Ticketing
        public bool MakeTicket(string xmlBooking, string xmlTicketing)
        {
            int result = -1;

            try
            {
                result = _database.ExecuteNonQuery(SpInsBookingTicket, xmlBooking, xmlTicketing);
            }
            catch (SqlException exp)
            {
                throw exp;
            }
            catch (Exception exp)
            {
                throw exp;
            }

            return result > 0;
        }

        public DataTable GetBooking(string loginId)
        {
            return _database.ExecuteDataSet(SpGetBooking, loginId).Tables[0];
        }

        public DataTable GetTicketList(string bookingCode)
        {
            return _database.ExecuteDataSet(SpGetTicketList, bookingCode).Tables[0];
        }

        public bool CancelTicket(string tickerNumber)
        {
            int result = -1;

            try
            {
                result = _database.ExecuteNonQuery(SpCancelTicket, tickerNumber);
            }
            catch (SqlException exp)
            {
                throw exp;
            }
            catch (Exception exp)
            {
                throw exp;
            }

            return result > 0;
        }

        public bool CancelBooking(string bookingCode)
        {
            int result = -1;

            try
            {
                result = _database.ExecuteNonQuery(SpCancelBooking, bookingCode);
            }
            catch (SqlException exp)
            {
                throw exp;
            }
            catch (Exception exp)
            {
                throw exp;
            }

            return result > 0;
        }

        public Fare GetFare(int locationA, int locationB)
        {
            Fare fare = new Fare();
            IDataReader reader = _database.ExecuteReader(SpGetFare, locationA, locationB);

            while (reader.Read())
            {
                fare.AdultFare = Decimal.Parse(reader.GetValue(reader.GetOrdinal(ColAdultFare)).ToString());
                fare.ChildFare = Decimal.Parse(reader.GetValue(reader.GetOrdinal(ColChildFare)).ToString());
                fare.InfantFare = Decimal.Parse(reader.GetValue(reader.GetOrdinal(ColInfantFare)).ToString());
                fare.TaxesAndFees = Decimal.Parse(reader.GetValue(reader.GetOrdinal(ColTaxesAndFees)).ToString());
            }

            return fare;
        }

        public decimal GetTotal(Fare fare, int totalAdult, int totalChild, int totalInfant)
        {
            return fare.GetTotal(totalAdult, totalChild, totalInfant);
        }
        // end

        // GlobalServices
        public List<ListItem> GetEnumerationValues(string enumerationName)
        {
            List<ListItem> items = new List<ListItem>();
            IDataReader reader = _database.ExecuteReader(SpGetEnumerationValues, enumerationName);

            while (reader.Read())
            {
                // set Default Value to -1
                if (reader.GetBoolean(reader.GetOrdinal(ColIsDefault)))
                {
                    items.Add(new ListItem(reader.GetValue(reader.GetOrdinal(ColEnumerationValue)).ToString(), "-1"));
                }
                else
                {
                    items.Add(new ListItem(reader.GetValue(reader.GetOrdinal(ColEnumerationValue)).ToString(),
                                            reader.GetValue(reader.GetOrdinal(ColEnumerationValueId)).ToString()));
                }
            }

            return items;
        }

        public string GetEnumerationValueById(int enumerationId)
        {
            return _database.ExecuteScalar(SpGetEnumerationValueById, enumerationId).ToString();
        }
        // end
        #endregion
    }
}