module sensor_interface(

    input wire motion_sensor,
    input wire light_sensor,
    input wire temp_high,
    input wire door_sensor,

    output wire motion_detected,
    output wire dark_room,
    output wire high_temperature,
    output wire door_open

);

assign motion_detected = motion_sensor;
assign dark_room = ~light_sensor;
assign high_temperature = temp_high;
assign door_open = door_sensor;

endmodule