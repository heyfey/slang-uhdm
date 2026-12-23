program p(input logic [3:0] i);
logic [3:0] m [2];
assign m[0] = 4'h1;
assign m[1] = i;
endprogram
module top;
logic [3:0] a;
p u(a);
endmodule
