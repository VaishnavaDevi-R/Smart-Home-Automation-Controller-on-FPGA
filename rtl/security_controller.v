module security_controller(

    input wire security_mode,
    input wire door_open,

    output wire alarm

);

assign alarm = security_mode & door_open;

endmodule