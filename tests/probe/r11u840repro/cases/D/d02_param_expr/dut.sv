module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  localparam int P = 31;
  for (genvar i = 0; i < 2; i++) begin
    always_comb a[i] = (P+1)'(i);
  end
  assign o = a;
endmodule
