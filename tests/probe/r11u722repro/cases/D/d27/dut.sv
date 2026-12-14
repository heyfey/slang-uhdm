module m #(parameter int W = 8) (input logic [3:0] a, output logic [W-1:0] o);
  if (1) begin : g
    logic [W-1:0] v;
    assign v = {{(W-1){1'b1}}, 1'b0};
    assign o = v;
  end
endmodule
module dut (input logic [3:0] a, output logic [7:0] o, output logic [7:0] o2, output logic [7:0] o3);
  m u (.a(a), .o(o));
  m u2 (.a(a), .o(o2));
  m u3 (.a(a), .o(o3));
endmodule
