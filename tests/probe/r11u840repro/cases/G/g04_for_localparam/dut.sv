module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  for (genvar i = 0; i < 2; i++) begin
    localparam logic [31:0] L = $bits(a[i])'(i);
    assign a[i] = L;
  end
  assign o = a;
endmodule
