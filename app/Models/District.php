<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class District extends Model
{
    use HasFactory;
    protected $fillable = ['division_id', 'name'];

    // A district belongs to a division
    public function division()
    {
        return $this->belongsTo(Division::class);
    }

    // A district has many upazilas
    public function upazilas()
    {
        return $this->hasMany(Upazila::class);
    }
}
