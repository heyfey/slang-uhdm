module m #(parameter int W = 70) (input logic [3:0] a, output logic [W-1:0] o);
  if (1) begin : g
    logic [W-1:0] v;
    assign v = {{(W-1){1'b1}}, 1'b0};
    assign o = v;
  end
endmodule
module dut (input logic [3:0] a, output logic [69:0] o);
  m u (.a(a), .o(o));
endmodule
