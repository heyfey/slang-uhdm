program p(input logic i, output logic o);
wire w;
assign w = i;
assign o = w;
endprogram
module top;
logic a, b;
p u(a, b);
endmodule
