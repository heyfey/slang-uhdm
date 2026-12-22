// pass 784 grid Q: n01 with a descending range `[5:1]`
module dut (input logic [3:0] a [5:1], output logic [7:0] o);
  wire [7:0] w = $high(a);
  assign o = w;
endmodule
