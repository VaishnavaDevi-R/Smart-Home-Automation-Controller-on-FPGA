`timescale 1ns/1ps

module smart_home_tb;

reg clk;
reg rst;

reg motion_sensor;
reg light_sensor;
reg temp_high;
reg door_sensor;

reg security_mode;

reg [2:0] scene_select;

wire light_pwm;
wire fan_pwm;
wire alarm;
wire energy_save;

top DUT(

    .clk(clk),
    .rst(rst),

    .motion_sensor(motion_sensor),
    .light_sensor(light_sensor),
    .temp_high(temp_high),
    .door_sensor(door_sensor),

    .security_mode(security_mode),

    .scene_select(scene_select),

    .light_pwm(light_pwm),
    .fan_pwm(fan_pwm),
    .alarm(alarm),
    .energy_save(energy_save)

);

always #5 clk = ~clk;

initial begin

    $dumpfile("smart_home.vcd");
    $dumpvars(0, smart_home_tb);

    clk = 0;
    rst = 1;

    motion_sensor = 0;
    light_sensor = 1;
    temp_high = 0;
    door_sensor = 0;

    security_mode = 0;
    scene_select = 0;

    #20 rst = 0;

    // Auto Light
    #20;
    motion_sensor = 1;
    light_sensor = 0;

    // Auto Fan
    #100;
    temp_high = 1;

    // Security Alarm
    #100;
    security_mode = 1;
    door_sensor = 1;

    // Scene HOME
    #100;
    security_mode = 0;
    door_sensor = 0;
    scene_select = 3'd1;

    // Scene NIGHT
    #100;
    scene_select = 3'd2;

    // Scene PARTY
    #100;
    scene_select = 3'd3;

    // Energy Saving
    #100;
    motion_sensor = 0;
    temp_high = 0;
    scene_select = 0;

    #1000;

    $finish;

end

initial begin

    $monitor(
    "TIME=%0t Motion=%b Temp=%b Door=%b Alarm=%b Energy=%b Scene=%d",
    $time,
    motion_sensor,
    temp_high,
    door_sensor,
    alarm,
    energy_save,
    scene_select
    );

end

endmodule