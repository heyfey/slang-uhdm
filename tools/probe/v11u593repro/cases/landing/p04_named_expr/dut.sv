program p(input logic i, output logic o);
assign o = i;
endprogram
module top;
logic a, b, c;
p u(.o(c), .i(a & b));
endmodule
