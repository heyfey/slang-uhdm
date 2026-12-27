module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  for (genvar i = 0; i < 2; i++) begin
    task automatic t(output logic [31:0] y);
      y = $bits(a[i])'(i);
    endtask
    always_comb t(a[i]);
  end
  assign o = a;
endmodule
