module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  localparam logic [31:0] L = $bits(a[0])'(3);
  assign a[0] = L;
  assign a[1] = 0;
  assign o = a;
endmodule
