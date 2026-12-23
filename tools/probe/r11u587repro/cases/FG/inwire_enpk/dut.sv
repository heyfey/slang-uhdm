typedef enum logic [3:0] {EA, EB} E;
module dut (input wire E [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
