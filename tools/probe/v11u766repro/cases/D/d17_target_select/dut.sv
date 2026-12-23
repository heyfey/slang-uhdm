module top #(parameter int unsigned P = 0) (input logic tw, input logic [1:0] ta, output logic o);
  localparam int unsigned L = 0;
  logic w;
  assign w = tw;

  if (1) begin : g_b
    logic [1:0] u;
    assign u[0] = w & (|P);
    assign u[1] = 1'b0;
    assign o = u[0];
  end
endmodule
