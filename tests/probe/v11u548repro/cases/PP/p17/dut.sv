module m #(parameter int W = 2, type T = logic [W-1:0]) (input T a, output T o);
  for (genvar i = 0; i < W; i++) begin : g
    assign o[i] = a[i];
  end
endmodule
module dut (input logic [2:0] a, output logic [2:0] o);
  m #(.W(3)) u (.a(a), .o(o));
endmodule
