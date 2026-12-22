// pass 784 grid Q: a net declaration initialized with a bound query of an unpacked-array port
module dut (input logic [3:0] a [5], output logic [7:0] o);
  wire [7:0] w = $high(a);
  assign o = w;
endmodule
