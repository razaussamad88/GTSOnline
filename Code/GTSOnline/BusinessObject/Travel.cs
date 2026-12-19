// *******************************************************************************
// Module       : Travel.cs
// Created By   : Raza us Samad (raza)
// Created On   : 24-Oct-2011
// Description  : Travel Business Object
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// 
// *******************************************************************************

using System.Runtime.Serialization;
using System;

namespace GTSOnline.BusinessObject
{
    [DataContract]
    public class Travel
    {
        private string _toLocation;
        private string _fromLocation;
        private DateTime _travelDate;

        [DataMember]
        public DateTime TravelDate
        {
            get { return _travelDate; }
            set { _travelDate = value; }
        }

        [DataMember]
        public string ToLocation
        {
            get { return _toLocation; }
            set { _toLocation = value; }
        }

        [DataMember]
        public string FromLocation
        {
            get { return _fromLocation; }
            set { _fromLocation = value; }
        }

        public Travel(string toLocation, string fromLocation, DateTime travelDate)
        {
            _toLocation = toLocation;
            _fromLocation = fromLocation;
            _travelDate = travelDate;
        }
    }
}