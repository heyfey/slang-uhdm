module m #(parameter int W = 6) (input logic [23:0] a, output logic [23:0] o);
  assign o = {<<W{a}};
endmodule
module dut (input logic [23:0] a, output logic [23:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    m #(.W(3)) u (.a(a), .o(o[i]));
  end
endmodule
