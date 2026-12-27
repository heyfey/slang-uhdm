module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  always_comb begin
    logic [15:0] t;
    t = 0;
    a[0] = $bits(t)'(1);
    a[1] = 0;
  end
  assign o = a;
endmodule
