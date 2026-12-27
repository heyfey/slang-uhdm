module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  for (genvar i = 1; i < 3; i++) begin
    always_comb a[i-1] = (i+0)'(i);
  end
  assign o = a;
endmodule
