module m #(parameter int W = 8, type T = logic [W-1:0], type U = bit [W-1:0]) (input T a, output U b);
  assign b = a;
endmodule
module dut (input logic [7:0] a, output bit [7:0] b);
  m u (.a(a), .b(b));
endmodule
