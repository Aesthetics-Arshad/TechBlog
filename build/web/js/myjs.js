function doLike(pid, uid) {
    console.log("Like Clicked:", pid, uid);

    const d = {
        uid: uid,
        pid: pid,
        operation: "like"
    };

    $.ajax({
        url: "likedservlet",  // must match servlet mapping
        
        data: d,
        success: function (data) {
            console.log(" Like response:", data);
            if(data.trim()==='true'){
                let c=$(".like-counter").html();
                c++;
                $('.like-counter').html(c);
                
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.error(" Like failed:", textStatus, errorThrown);
        }
    });
}
