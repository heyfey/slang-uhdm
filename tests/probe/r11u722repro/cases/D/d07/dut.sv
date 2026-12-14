module m #(parameter int W = 8) (input logic [3:0] a, output logic [2:0][W-1:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [W-1:0] v;
    assign v = {{(W-1){1'b1}}, 1'b0};
    assign o[i] = v;
  end
endmodule
module dut (input logic [3:0] a, output logic [2:0][7:0] o);
  m u (.a(a), .o(o));
endmodule
