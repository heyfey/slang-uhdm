// pass 784 grid Q: n01 with two unpacked dimensions `[2][3]`
module dut (input logic [3:0] a [2][3], output logic [7:0] o);
  wire [7:0] w = $high(a);
  assign o = w;
endmodule
