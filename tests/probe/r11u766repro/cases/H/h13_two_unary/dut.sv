module top #(parameter bit C = 1'b0) (input logic tw, input logic [1:0] ta, output logic o);
  localparam int unsigned P = 0;
  logic w;
  assign w = tw;
  if (C) begin : g_a
    assign o = 1'b0;
  end else begin : g_b
    logic u;
    assign u = (|P) & w & (&P);
    assign o = u;
  end
endmodule
