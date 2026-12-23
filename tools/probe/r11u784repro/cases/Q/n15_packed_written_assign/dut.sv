// pass 784 grid Q: control of n10 on a packed port `[5:1]`
module dut (input logic [5:1] a, output logic [7:0] o);
  wire [7:0] w;
  assign w = $high(a);
  assign o = w;
endmodule
