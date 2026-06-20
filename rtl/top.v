module top(

    input wire clk,
    input wire rst,

    input wire motion_sensor,
    input wire light_sensor,
    input wire temp_high,
    input wire door_sensor,

    input wire security_mode,

    input wire [2:0] scene_select,

    output wire light_pwm,
    output wire fan_pwm,
    output wire alarm,
    output wire energy_save

);

wire motion_detected;
wire dark_room;
wire high_temperature;
wire door_open;

wire [7:0] scene_light;
wire [7:0] scene_fan;

wire [7:0] light_level;
wire [7:0] fan_speed;

wire motion_timeout;

sensor_interface sensor_unit(
    .motion_sensor(motion_sensor),
    .light_sensor(light_sensor),
    .temp_high(temp_high),
    .door_sensor(door_sensor),

    .motion_detected(motion_detected),
    .dark_room(dark_room),
    .high_temperature(high_temperature),
    .door_open(door_open)
);

scene_controller scene_unit(
    .scene_select(scene_select),
    .scene_light(scene_light),
    .scene_fan(scene_fan)
);

timer #(
    .COUNT_MAX(50)
)
energy_timer(
    .clk(clk),
    .rst(rst),
    .enable(~motion_detected),
    .timeout(motion_timeout)
);

security_controller security_unit(
    .security_mode(security_mode),
    .door_open(door_open),
    .alarm(alarm)
);

smart_home_controller controller(
    .clk(clk),
    .rst(rst),

    .motion_detected(motion_detected),
    .dark_room(dark_room),
    .high_temperature(high_temperature),

    .timeout(motion_timeout),

    .scene_light(scene_light),
    .scene_fan(scene_fan),

    .light_level(light_level),
    .fan_speed(fan_speed),
    .energy_save(energy_save)
);

pwm_generator light_pwm_unit(
    .clk(clk),
    .rst(rst),
    .duty_cycle(light_level),
    .pwm_out(light_pwm)
);

pwm_generator fan_pwm_unit(
    .clk(clk),
    .rst(rst),
    .duty_cycle(fan_speed),
    .pwm_out(fan_pwm)
);

endmodule