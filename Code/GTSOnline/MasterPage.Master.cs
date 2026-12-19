using UI = System.Web.UI;

namespace GTSOnline
{
    public partial class MasterPage : UI.MasterPage
    {
        protected void smMaster_AsyncPostBackError(object sender, UI.AsyncPostBackErrorEventArgs e)
        {
            smMaster.AsyncPostBackErrorMessage = e.Exception.Message;
            GenericMethod.LogException(this.Page, e.Exception.Message, e.Exception.StackTrace);
        }
    }
}