// *******************************************************************************
// Module       : IDataService.cs
// Created By   : Raza us Samad (raza)
// Created On   : 10-Nov-2011
// Description  : 
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// raza         14-Nov          Implement Booking/Ticketing
// *******************************************************************************

using System;
using System.Collections.Generic;
using System.Data;
using System.ServiceModel;
using System.Web.UI.WebControls;

using GTSOnline.BusinessObject;

namespace GTSOnline
{
    [ServiceContract(Namespace = "ServiceContractGTSOnline", SessionMode = SessionMode.Required)]
    public interface IDataService
    {
        #region Membership Account
        [OperationContract(IsInitiating = true)]
        bool IsValidLogin(string loginId, string password);

        [OperationContract(IsInitiating = true)]
        bool SaveMember(Member member);

        [OperationContract]
        bool SetLastLogin(string loginId);

        [OperationContract(IsTerminating = true, IsOneWay = true)]
        void EndSession();

        [OperationContract]
        Member GetMemberData(string loginId);

        [OperationContract]
        List<string> GetMemberByLogin(string loginId);

        [OperationContract]
        DataTable GetMemberTable(string loginId);

        [OperationContract]
        DataTable GetMemberView(string loginId);
        #endregion

        #region Booking/Ticketing
        [OperationContract]
        bool MakeTicket(string xmlBooking, string xmlTicketing);

        [OperationContract]
        DataTable GetBooking(string loginId);

        [OperationContract]
        DataTable GetTicketList(string bookingCode);

        [OperationContract]
        bool CancelTicket(string tickerNumber);

        [OperationContract]
        bool CancelBooking(string bookingCode);

        [OperationContract]
        Fare GetFare(int locationA, int locationB);

        [OperationContract]
        decimal GetTotal(Fare fare, int totalAdult, int totalChild, int totalInfant);
        #endregion

        #region GlobalServices
        [OperationContract(IsInitiating = true)]
        List<ListItem> GetEnumerationValues(string enumerationName);
        [OperationContract(IsInitiating = true)]
        string GetEnumerationValueById(int enumerationId);
        #endregion
    }
}