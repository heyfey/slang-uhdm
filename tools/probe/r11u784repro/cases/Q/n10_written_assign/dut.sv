// pass 784 grid Q: n01 with a written continuous assignment in place of the net declaration's initializer
module dut (input logic [3:0] a [5], output logic [7:0] o);
  wire [7:0] w;
  assign w = $high(a);
  assign o = w;
endmodule
