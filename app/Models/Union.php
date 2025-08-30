<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Union extends Model
{
    use HasFactory;
    protected $table = 'unions'; // "Union" is a reserved word in PHP
    protected $fillable = ['upazila_id', 'name'];

    // A union belongs to an upazila
    public function upazila()
    {
        return $this->belongsTo(Upazila::class);
    }  
}
