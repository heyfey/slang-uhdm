typedef struct packed {logic [1:0] a; logic [1:0] b;} S;
module dut (input logic [15:0] x, output logic y);
  S [3:0] d;
  assign d = x;
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
