typedef logic [7:0] T;
module dut(output logic [7:0] y);
  T v [4];
  always_comb begin
    y = '0;
    foreach (v[i]) y ^= v[i];
  end
endmodule
