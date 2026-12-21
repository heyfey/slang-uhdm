module top #(parameter int unsigned P = 0) (input logic tw, input logic [1:0] ta, output logic o);
  localparam int unsigned L = 0;
  logic w;
  assign w = tw;

  if (1) begin : g_b
    logic u;
    logic x;
    assign x = tw;
    assign u = x & (|P);
    assign o = u;
  end
endmodule
