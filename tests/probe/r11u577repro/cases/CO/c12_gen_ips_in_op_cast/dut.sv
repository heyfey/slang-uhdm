// The indexed part select inside an operation under the cast.
module dut(input logic [15:0] x, input logic [3:0] z, output logic [3:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = 4'(x[s*4 +: 4] ^ z);
  end
endmodule
