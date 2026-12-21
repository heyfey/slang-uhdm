module top #(parameter int unsigned P = 0) (input logic tw, input logic [1:0] ta, output logic o);
  localparam int unsigned L = 0;
  logic w;
  assign w = tw;

  for (genvar k = 0; k < 1; k++) begin : g_b
    logic u;
    assign u = w & (|P);
    assign o = u;
  end
endmodule
