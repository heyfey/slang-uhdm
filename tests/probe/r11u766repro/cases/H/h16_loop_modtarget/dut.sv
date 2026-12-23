module top #(parameter bit C = 1'b0) (input logic tw, input logic [1:0] ta, output logic [1:0] o);
  localparam int unsigned P = 0;
  logic w;
  assign w = tw;
  for (genvar i = 0; i < 2; i++) begin : g_b
    assign o[i] = w & (|P);
  end
endmodule
