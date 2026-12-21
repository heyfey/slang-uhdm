module top #(parameter bit C = 1'b0) (input logic tw, input logic [1:0] ta, output logic o);
  localparam int unsigned P = 0;
  logic w;
  logic u;
  assign w = tw;
  if (1) begin : g_b
    assign u = w & (|P);
  end
  assign o = u;
endmodule
