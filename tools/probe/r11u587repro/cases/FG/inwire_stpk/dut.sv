typedef struct packed {logic [1:0] a; logic [1:0] b;} S;
module dut (input wire S [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
