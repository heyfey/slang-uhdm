module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  for (genvar i = 0; i < 2; i++) begin
    localparam int K = 32;
    always_comb a[i] = K'(i);
  end
  assign o = a;
endmodule
