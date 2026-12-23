// pass 784 verifier grid QV: x16 with unsized based bounds (`['h6:'h2]`) and `$high`
module dut (input logic [3:0] d ['h6:'h2], output logic [7:0] o);
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
