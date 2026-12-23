// pass 784 grid Q: n01 with the queried array a net array of the module
module dut (output logic [7:0] o);
  wire [3:0] a [5];
  wire [7:0] w = $high(a);
  assign o = w;
endmodule
