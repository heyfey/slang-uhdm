program p(input logic i, output logic o);
assign o = i;
endprogram
program q(input logic i, output logic o);
assign o = ~i;
endprogram
module top;
logic a, b, c;
p u1(a, b);
q u2(b, c);
endmodule
