program p(input logic i, output logic o);
assign o = i;
endprogram
module top;
logic i, o;
p u(.*);
endmodule
