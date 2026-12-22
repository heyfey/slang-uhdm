// pass 784 grid Q: n01 with the size a parameter `[W]`
module dut #(parameter int W = 5) (input logic [3:0] a [W], output logic [7:0] o);
  wire [7:0] w = $high(a);
  assign o = w;
endmodule
