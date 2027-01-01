module sub (input logic x, input logic y);
endmodule
module top (input logic a);
  sub u [2] (.x(1'b0), .y(a));
endmodule
