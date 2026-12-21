module top #(parameter int unsigned P = 0) (input logic tw, input logic [1:0] ta, output logic o);
  localparam int unsigned L = 0;
  logic w;
  assign w = tw;

  if (1) begin : g_a
    logic u;
    if (1) begin : g_b
      assign u = w & (|P);
    end
    assign o = u;
  end
endmodule
