<?php

namespace App\Http\Controllers\Api\V1\Auth;

use App\CentralLogics\Helpers;
use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class CustomerAuthController extends Controller
{
    public function login(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'email' => 'required|email',
            'password' => 'required|min:6'
        ]);

        if ($validator->fails()) {
            return response()->json(['errors' => Helpers::error_processor($validator)], 403);
        }

        $credentials = [
            'email' => $request->email,
            'password' => $request->password
        ];

        if (auth()->attempt($credentials)) {
            $user = auth()->user();
            $token = $user->createToken('RestaurantCustomerAuth')->accessToken;

            if (!$user->status) {
                return response()->json([
                    'errors' => [['code' => 'auth-003', 'message' => trans('messages.your_account_is_blocked')]]
                ], 403);
            }

            return response()->json(['token' => $token], 200);
        } else {
            return response()->json([
                'errors' => [['code' => 'auth-001', 'message' => 'Unauthorized.']]
            ], 401);
        }
    }

    public function register(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'f_name' => 'required',
            'email' => 'required|email|unique:users',
            'password' => 'required|min:6',
        ], [
            'f_name.required' => 'The first name field is required.',
        ]);

        if ($validator->fails()) {
            return response()->json(['errors' => "Failed Validation"], 403);
        }

        $user = User::create([
            'f_name' => $request->f_name,
            'email' => $request->email,
            'password' => bcrypt($request->password),
        ]);

        $token = $user->createToken('RestaurantCustomerAuth')->accessToken;

        return response()->json(['token' => $token], 200);
    }
}
