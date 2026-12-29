package pk;
  parameter PD = 4;
endpackage
module top(input a, output y);
  assign #(pk::PD) y = a;
endmodule
