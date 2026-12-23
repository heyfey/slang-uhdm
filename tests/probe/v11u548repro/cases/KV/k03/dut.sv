module m #(parameter int W = 2) (input logic [W-1:0] a, output logic [$bits(reg [5:0])-1:0] p);
  assign p = {3{a}};
endmodule
module dut (input logic [1:0] a, output logic [5:0] p);
  m u (.a(a), .p(p));
endmodule
