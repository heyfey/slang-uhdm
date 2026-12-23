module top #(parameter bit C = 1'b0) (input logic tw, input logic [1:0] ta, output logic o);
  logic w;
  logic v;
  assign w = tw;
  assign v = ta[0];
  if (1) begin : g_b
    logic u;
    assign u = w & v;
    assign o = u;
  end
endmodule
