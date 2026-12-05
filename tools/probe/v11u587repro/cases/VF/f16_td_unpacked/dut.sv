typedef logic [3:0] arr_t [2];
module dut (output logic y);
  arr_t a;
  always_comb begin
    y = 1'b0;
    foreach (a[i]) y = y ^ a[i][0];
  end
endmodule
