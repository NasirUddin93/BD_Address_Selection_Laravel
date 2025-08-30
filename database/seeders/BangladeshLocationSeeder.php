<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Division;
use App\Models\District;
use App\Models\Upazila;
use App\Models\Union;   

class BangladeshLocationSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
   public function run(): void
    {
        $locations = [
            'Dhaka' => [
                'Dhaka' => ['Dhamrai', 'Keraniganj', 'Savar'],
                'Gazipur' => ['Tongi', 'Kaliakair', 'Kapasia'],
                'Narsingdi' => ['Palash', 'Monohardi', 'Raipura'],
            ],
            'Chattogram' => [
                'Chattogram' => ['Patiya', 'Rangunia', 'Fatikchhari'],
                'Cox\'s Bazar' => ['Chakaria', 'Maheshkhali', 'Ukhia'],
                'Comilla' => ['Muradnagar', 'Debidwar', 'Homna'],
            ],
            'Khulna' => [
                'Khulna' => ['Sonadanga', 'Khalishpur', 'Rupsha'],
                'Jessore' => ['Abhaynagar', 'Chaugachha', 'Jhikargachha'],
            ],
            'Rajshahi' => [
                'Rajshahi' => ['Paba', 'Godagari', 'Bagha'],
                'Natore' => ['Baraigram', 'Bagatipara', 'Natore Sadar'],
            ],
            'Barishal' => [
                'Barishal' => ['Bakerganj', 'Banaripara', 'Babuganj'],
            ],
            'Sylhet' => [
                'Sylhet' => ['Beanibazar', 'Golapganj', 'Sylhet Sadar'],
            ],
            'Rangpur' => [
                'Rangpur' => ['Rangpur Sadar', 'Kaunia', 'Gangachhara'],
            ],
            'Mymensingh' => [
                'Mymensingh' => ['Mymensingh Sadar', 'Bhaluka', 'Trishal'],
            ],
        ];

        foreach ($locations as $divisionName => $districts) {
            $division = Division::create(['name' => $divisionName]);

            foreach ($districts as $districtName => $upazilas) {
                $district = $division->districts()->create(['name' => $districtName]);

                foreach ($upazilas as $upazilaName) {
                    $upazila = $district->upazilas()->create(['name' => $upazilaName]);

                    // Sample 3 unions per upazila
                    $upazila->unions()->createMany([
                        ['name' => $upazilaName . ' Union 1'],
                        ['name' => $upazilaName . ' Union 2'],
                        ['name' => $upazilaName . ' Union 3'],
                    ]);
                }
            }
        }
    }


}
