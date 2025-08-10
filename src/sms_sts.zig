// Based on https://github.com/JafarAbdi/feetech_ros2_driver/blob/9e3fcd2715f63c5b559f0ffbc64e61fa6f410767/feetech_driver/include/feetech_driver/SMS_STS.h

//-------EPROM(read only)--------
pub const FIRMWARE_VER_L: u8 = 0;
pub const FIRMWARE_VER_H: u8 = 1;
pub const MODEL_L: u8 = 3;
pub const MODEL_H: u8 = 4;

//-------EPROM(read/write)--------
pub const ID: u8 = 5;
pub const BAUD_RATE: u8 = 6;
pub const RETURN_DELAY: u8 = 7;
pub const RESPONSE_STATUS_LEVEL: u8 = 8;
pub const MIN_ANGLE_LIMIT_L: u8 = 9;
pub const MIN_ANGLE_LIMIT_H: u8 = 10;
pub const MAX_ANGLE_LIMIT_L: u8 = 11;
pub const MAX_ANGLE_LIMIT_H: u8 = 12;
pub const MAX_TEMPERATURE_LIMIT: u8 = 13;
pub const MAX_INPUT_VOLT: u8 = 14;
pub const MIN_INPUT_VOLT: u8 = 15;
pub const MAX_TORQUE_L: u8 = 16;
pub const MAX_TORQUE_H: u8 = 17;
pub const PHASE: u8 = 18;
pub const UNLOADING_CONDITION: u8 = 19;
pub const LED_ALARM_CONDITION: u8 = 20;
pub const P_COEF: u8 = 21;
pub const D_COEF: u8 = 22;
pub const I_COEF: u8 = 23;
pub const MINIMUM_STARTUP_FORCE_L: u8 = 24;
pub const MINIMUM_STARTUP_FORCE_H: u8 = 25;
pub const CW_DEAD: u8 = 26; // CW: Clockwise
pub const CCW_DEAD: u8 = 27; // CCW: CounterClockwise
pub const PROTECTION_CURRENT_L: u8 = 28;
pub const PROTECTION_CURRENT_H: u8 = 29;
pub const ANGULAR_RESOLUTION: u8 = 30;
pub const OFS_L: u8 = 31; // Position Correction
pub const OFS_H: u8 = 32;
pub const MODE: u8 = 33;
pub const PROTECTIVE_TORQUE: u8 = 34;
pub const PROTECTION_TIME: u8 = 35;
pub const OVERLOAD_TORQUE: u8 = 36;
pub const SPEED_CLOSED_LOOP_P_COEF: u8 = 37;
pub const OVER_CURRENT_PROTECTION_TIME: u8 = 38;
pub const VELOCITY_CLOSED_LOOP_I_COEF: u8 = 39;

//-------SRAM(read/write)--------
pub const TORQUE_ENABLE: u8 = 40;
pub const ACC: u8 = 41;
pub const GOAL_POSITION_L: u8 = 42;
pub const GOAL_POSITION_H: u8 = 43;
pub const GOAL_TIME_L: u8 = 44;
pub const GOAL_TIME_H: u8 = 45;
pub const GOAL_SPEED_L: u8 = 46;
pub const GOAL_SPEED_H: u8 = 47;
pub const TORQUE_LIMIT_L: u8 = 48;
pub const TORQUE_LIMIT_H: u8 = 49;
pub const LOCK: u8 = 55;

//-------SRAM(read only)--------
pub const PRESENT_POSITION_L: u8 = 56;
pub const PRESENT_POSITION_H: u8 = 57;
pub const PRESENT_SPEED_L: u8 = 58;
pub const PRESENT_SPEED_H: u8 = 59;
pub const PRESENT_LOAD_L: u8 = 60;
pub const PRESENT_LOAD_H: u8 = 61;
pub const PRESENT_VOLTAGE: u8 = 62;
pub const PRESENT_TEMPERATURE: u8 = 63;
pub const MOVING: u8 = 66;
pub const PRESENT_CURRENT_L: u8 = 69;
pub const PRESENT_CURRENT_H: u8 = 70;
