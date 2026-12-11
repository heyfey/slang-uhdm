module m #(parameter int W = 6) (input logic [23:0] a, output logic [23:0] o);
  assign o = {<<W{a}};
endmodule
module dut (input logic [23:0] a, output logic [23:0] o1, o2);
  m #(.W(6)) u1 (.a(a), .o(o1));
  m #(.W(3)) u2 (.a(a), .o(o2));
endmodule
