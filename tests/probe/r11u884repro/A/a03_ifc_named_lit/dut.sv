interface sub (input logic x);
endinterface
module top (input logic a);
  sub u [2] (.x(1'b1));
endmodule
