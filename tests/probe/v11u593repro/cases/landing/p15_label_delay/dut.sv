program p(input logic i, output logic o);
assign #2 o = i;
endprogram : p
module top;
logic a, b;
p u(a, b);
endmodule
