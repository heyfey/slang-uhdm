typedef logic [7:0] T;
module dut(input T [3:0] d, input logic en, output logic [7:0] y);
  always_comb begin
    y = '0;
    if (en) foreach (d[i]) y ^= d[i];
  end
endmodule
