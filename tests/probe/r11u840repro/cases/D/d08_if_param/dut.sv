module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  localparam int P = 32;
  if (1) begin : g
    always_comb a[0] = P'(1);
  end
  always_comb a[1] = 0;
  assign o = a;
endmodule
