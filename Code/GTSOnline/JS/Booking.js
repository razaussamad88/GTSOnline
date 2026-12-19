function RefreshList(roRefreshingObj, riItemCount, rbIncludeZero) {
    ClearCombo(roRefreshingObj);
    var i = 1;

    if (rbIncludeZero == true)
        i = 0;

    while (i <= riItemCount) {
        var oOption = document.createElement("option");
        oOption.setAttribute("value", i);
        oOption.innerHTML = i++;
        roRefreshingObj.options.add(oOption);
    }

    oAdult.options[oAdult.selectedIndex].value = 0;
}

function ClearCombo(roRefreshingObj) {
    var length = roRefreshingObj.options.length;
    var index = 0;
    for (var i = 0; i <= length; i++) {
        roRefreshingObj.options.remove(index);
    }
}