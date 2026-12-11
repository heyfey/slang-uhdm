module dut (output logic [7:0] o);
  tri [7:0] t [4];
  wire logic [7:0] w [4];
  always_comb begin
    o = 8'd0;
    foreach (t[i]) o = o ^ t[i];
    foreach (w[i]) o = o ^ w[i];
  end
endmodule
