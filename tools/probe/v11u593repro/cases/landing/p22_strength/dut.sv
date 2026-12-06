program p(input logic i, output wire o);
assign (strong1, weak0) o = i;
endprogram
module top;
logic a;
wire b;
p u(a, b);
endmodule
