package pk;
  parameter int unsigned Q = 0;
endpackage
module top #(parameter int unsigned P = 0) (input logic tw, input logic [1:0] ta, output logic o);
  localparam int unsigned L = 0;
  logic w;
  assign w = tw;

  if (1) begin : g_b
    logic u;
    assign u = w & (|pk::Q);
    assign o = u;
  end
endmodule
