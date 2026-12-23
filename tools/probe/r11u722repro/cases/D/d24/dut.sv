module m #(parameter int W = 8) (input logic [3:0] a, output logic [W-1:0] o);
  if (1) begin : g
    logic [W-1:0] v;
    assign v = 1'b1 ? {{(W-1){1'b1}}, 1'b0} : 8'd0;
    assign o = v;
  end
endmodule
module dut (input logic [3:0] a, output logic [7:0] o);
  m u (.a(a), .o(o));
endmodule
