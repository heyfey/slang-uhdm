module dut (output logic o);
  integer n [4];
  reg signed [7:0] m [4][2];
  initial begin
    foreach (n[i]) n[i] = 0;
    foreach (m[i]) m[i][0] = 8'sd0;
  end
  assign o = 1'b0;
endmodule
