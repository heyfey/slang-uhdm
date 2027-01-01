module sub (input logic x);
endmodule
module top (input logic a);
  localparam logic P = 1'b1;
  sub u [2] (.x(P));
endmodule
