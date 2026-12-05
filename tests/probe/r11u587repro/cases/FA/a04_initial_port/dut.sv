module dut (input logic [3:0] d, output logic y);
  int s;
  initial begin
    s = 0;
    foreach (d[i]) s = s + d[i];
  end
  assign y = s[0];
endmodule
