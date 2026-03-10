<style>
    

    .emp-profile {
        padding: 3%;
        margin-top: 3%;
        margin-bottom: 3%;
        border-radius: 0.5rem;
        background: #fff;
    }

    .profile-img {
        text-align: center;
    }

    .profile-img img {
        width: 70%;
        height: 100%;
    }

    .profile-img .file {
        position: relative;
        overflow: hidden;
        margin-top: -20%;
        width: 70%;
        border: none;
        border-radius: 0;
        font-size: 15px;
        background: #212529b8;
    }

    .profile-img .file input {
        position: absolute;
        opacity: 0;
        right: 0;
        top: 0;
    }

    .profile-head h5 {
        color: #333;
    }

    .profile-head h6 {
        color: #0062cc;
    }

    .profile-edit-btn {
        border: none;
        border-radius: 1.5rem;
        width: 70%;
        padding: 2%;
        font-weight: 600;
        color: #6c757d;
        cursor: pointer;
    }

    .profile-edit-btn:hover {
        color: #ce7852;
    }

    .proile-rating {
        font-size: 12px;
        color: #818182;
        margin-top: 5%;
    }

    .proile-rating span {
        color: #495057;
        font-size: 15px;
        font-weight: 600;
    }

    .profile-head .nav-tabs {
        margin-bottom: 5%;
    }

    .profile-head .nav-tabs .nav-link {
        font-weight: 600;
        border: none;
        border-bottom: 2px solid #ce7852;
    }

    .profile-head .nav-tabs .nav-link.active {
        border: none;
    }

    .profile-work {
        padding: 14%;
        margin-top: -15%;
    }

    .profile-work p {
        font-size: 12px;
        color: #818182;
        font-weight: 600;
        margin-top: 10%;
    }

    .profile-work a {
        text-decoration: none;
        color: #495057;
        font-weight: 600;
        font-size: 14px;
    }

    .profile-work ul {
        list-style: none;
    }

    .profile-tab label {
        font-weight: 600;
    }

    .profile-tab p {
        font-weight: 600;
        color: #0062cc;
    }

    #home-tab:hover {
        color: #ce7852;
    }
</style>
<?php
require "component/public/bradcaumpuser.php";
?>
<div class="container emp-profile">
    <form method="post">
        
        <div class="row">
            <div class="col-md-4">
                <ul class="list-group">
                    <li class="list-group-item text-muted" style="font-family: sans-serif" style="font-family: sans-serif;font-weight: 600">Hoạt động <i class="fas fa-flag"></i></li>
                    <li class="list-group-item text-right"><span class="pull-left"><strong style="font-family: sans-serif;font-weight: 600">Đơn hàng <i class="fas fa-dolly-flatbed"></i></strong></span><?php echo getOrderByIdUser($_SESSION['idUser'])->num_rows; ?></li>
                    <li class="list-group-item text-right"><span class="pull-left"><strong style="font-family: sans-serif;font-weight: 600">Yêu thích <i class="fas fa-heart"></i></strong></span> 13</li>
                </ul>
            </div>
            <div class="col-md-8" id='something'>

                <!-- <div class="tab-pane fade" id="profile" role="tabpanel">
                        <div class="row">
                            <div class="col-md-6">
                                <label>Experience</label>
                            </div>
                            <div class="col-md-6">
                                <p style="font-family: sans-serif;color:#ce7852">Expert</p>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <label>Hourly Rate</label>
                            </div>
                            <div class="col-md-6">
                                <p style="font-family: sans-serif;color:#ce7852">10$/hr</p>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <label>Total Projects</label>
                            </div>
                            <div class="col-md-6">
                                <p style="font-family: sans-serif;color:#ce7852">230</p>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <label>English Level</label>
                            </div>
                            <div class="col-md-6">
                                <p style="font-family: sans-serif;color:#ce7852">Expert</p>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <label>Availability</label>
                            </div>
                            <div class="col-md-6">
                                <p style="font-family: sans-serif;color:#ce7852">6 months</p>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-12">
                                <label>Your Bio</label><br />
                                <p style="font-family: sans-serif;color:#ce7852">Your detail description</p>
                            </div>
                        </div>
                    </div> -->
            </div>
        </div>
</div>
</form>
</div>