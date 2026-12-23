module m #(parameter int W = 4) (input logic [W-1:0] a, output logic [$bits(logic [W-1:0])-1:0] p);
  assign p = a;
endmodule
module dut (input logic [5:0] a, output logic [5:0] p);
  m #(.W(6)) u (.a(a), .p(p));
endmodule
