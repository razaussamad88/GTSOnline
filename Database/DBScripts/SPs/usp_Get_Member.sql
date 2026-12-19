-- Drop stored procedure if it already exists
If Exists (Select *
           From   INFORMATION_SCHEMA.ROUTINES
           Where  SPECIFIC_SCHEMA = 'dbo'
           And	  SPECIFIC_NAME = 'usp_Get_Member')
	
	Drop Procedure dbo.usp_Get_Member
Go
Set ANSI_NULLS On
Go
Set QUOTED_IDENTIFIER On
Go
/***************************************************************
Module      : usp_Get_Member
Created By  : Raza us Samad (raza)
Created On  : 24-oct-2011
Description : get Member info against LoginId
****************************************************************
Who            Date           Description
****************************************************************

***************************************************************/ 
-- Procedure Block
CREATE PROCEDURE [dbo].[usp_Get_Member]
		@rvcLoginId varchar(20)
AS
BEGIN
	Select	[LoginId], [Password], [DateOfBirth], [CreatedDate], [LastLogin], [enmGender] as Gender, [enmMaritalStatus] as MaritalStatus,
			[Contact], [MemberFullName], [Email], [pkMemberId]
	From	Member
	Where	[LoginId] = @rvcLoginId
END