<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Bangladesh Locations</title>
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@3.3.2/dist/tailwind.min.css" rel="stylesheet">
    <link href="https://cdn.tailwindcss.com" rel="stylesheet">


</head>
<body class="p-10">
    <div class="max-w-md mx-auto bg-white p-6 rounded shadow">
        <h2 class="text-xl font-bold mb-4">Select Location</h2>

        <div class="mb-4">
            <label class="block mb-1">Division</label>
            <select id="division" class="w-full border rounded p-2">
                <option value="">Select Division</option>
                @foreach($divisions as $division)
                    <option value="{{ $division->id }}">{{ $division->name }}</option>
                @endforeach
            </select>
        </div>

        <div class="mb-4">
            <label class="block mb-1">District</label>
            <select id="district" class="w-full border rounded p-2">
                <option value="">Select District</option>
            </select>
        </div>

        <div class="mb-4">
            <label class="block mb-1">Upazila</label>
            <select id="upazila" class="w-full border rounded p-2">
                <option value="">Select Upazila</option>
            </select>
        </div>

        <div class="mb-4">
            <label class="block mb-1">Union</label>
            <select id="union" class="w-full border rounded p-2">
                <option value="">Select Union</option>
            </select>
        </div>
    </div>
    <script src="https://cdn.tailwindcss.com"></script>


    <script>
        $(document).ready(function() {
            // Division → District
            $('#division').change(function() {
                var division_id = $(this).val();
                $('#district').html('<option value="">Select District</option>');
                $('#upazila').html('<option value="">Select Upazila</option>');
                $('#union').html('<option value="">Select Union</option>');
                if(division_id) {
                    $.get('/get-districts/' + division_id, function(data) {
                        $.each(data, function(key, district){
                            $('#district').append('<option value="'+ district.id +'">'+ district.name +'</option>');
                        });
                    });
                }
            });

            // District → Upazila
            $('#district').change(function() {
                var district_id = $(this).val();
                $('#upazila').html('<option value="">Select Upazila</option>');
                $('#union').html('<option value="">Select Union</option>');
                if(district_id) {
                    $.get('/get-upazilas/' + district_id, function(data) {
                        $.each(data, function(key, upazila){
                            $('#upazila').append('<option value="'+ upazila.id +'">'+ upazila.name +'</option>');
                        });
                    });
                }
            });

            // Upazila → Union
            $('#upazila').change(function() {
                var upazila_id = $(this).val();
                $('#union').html('<option value="">Select Union</option>');
                if(upazila_id) {
                    $.get('/get-unions/' + upazila_id, function(data) {
                        $.each(data, function(key, union){
                            $('#union').append('<option value="'+ union.id +'">'+ union.name +'</option>');
                        });
                    });
                }
            });
        });
    </script>
</body>
</html>
