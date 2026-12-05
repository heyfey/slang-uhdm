module dut (input int a, output logic y);
  int v;
  assign v = a;
  always_comb begin
    y = 1'b0;
    foreach (v[i]) y = y ^ v[i];
  end
endmodule
