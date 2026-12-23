module m #(parameter int W = 8) (input logic [3:0] a, output logic [15:0] o);
  if (1) begin : g
    assign o = {4'ha, 4'h5};
  end
endmodule
module dut (input logic [3:0] a, output logic [15:0] o);
  m u (.a(a), .o(o));
endmodule
