`define PL(OP) .i(NO``OP), .o(y)
module sub(input int i, output int o); assign o = i; endmodule
module top(output int y);
  localparam int NOEEEEE = 2;
  sub u(`PL(EEEEE));
endmodule
