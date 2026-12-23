program automatic p(input logic i, output logic o);
assign o = i;
endprogram
module top;
logic a, b;
p u(a, b);
endmodule
