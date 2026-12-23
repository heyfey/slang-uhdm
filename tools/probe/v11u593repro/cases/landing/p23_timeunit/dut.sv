program p(input logic i, output logic o);
timeunit 1ns;
timeprecision 1ps;
assign o = i;
endprogram
module top;
logic a, b;
p u(a, b);
endmodule
