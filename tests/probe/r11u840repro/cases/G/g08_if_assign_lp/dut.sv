module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  if (1) begin : g
    localparam int K = 0;
    assign a[K] = $bits(a[K])'(1);
  end
  assign a[1] = 0;
  assign o = a;
endmodule
