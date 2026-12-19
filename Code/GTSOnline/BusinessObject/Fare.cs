// *******************************************************************************
// Module       : Fare.cs
// Created By   : Raza us Samad (raza)
// Created On   : Nov 16, 2011
// Description  : Fare Business Object
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// raza     Nov 23, 2011        GetTotal method
// *******************************************************************************

using System.Runtime.Serialization;

namespace GTSOnline.BusinessObject
{
    [DataContract]
    public class Fare
    {
        private decimal _adultFare;
        private decimal _taxesAndFees;
        private decimal _childFare;
        private decimal _infantFare;

        [DataMember]
        public decimal AdultFare
        {
            get { return _adultFare; }
            set { _adultFare = value; }
        }

        [DataMember]
        public decimal ChildFare
        {
            get { return _childFare; }
            set { _childFare = value; }
        }

        [DataMember]
        public decimal InfantFare
        {
            get { return _infantFare; }
            set { _infantFare = value; }
        }

        [DataMember]
        public decimal TaxesAndFees
        {
            get { return _taxesAndFees; }
            set { _taxesAndFees = value; }
        }

        public decimal GetTotal(int totalAdult, int totalChild, int totalInfant)
        {
            decimal perAdult = _adultFare + _taxesAndFees;
            decimal perChild = _childFare + _taxesAndFees;
            decimal perInfant = _infantFare + _taxesAndFees;

            return ((perAdult * totalAdult) + (perChild * totalChild) + (perInfant * totalInfant));
        }
    }
}