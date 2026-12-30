module sub(input logic [7:0] i);
endmodule
module top;
  logic [7:0] a;
  sub u(.i($clog2(a)));
endmodule
