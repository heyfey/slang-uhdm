module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  assign a[0] = $bits(a[1])'(1);
  assign a[1] = 0;
  assign o = a;
endmodule
