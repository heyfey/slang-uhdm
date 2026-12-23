package p;
  localparam int A [3] = '{1, 2, 3};
endpackage
module dut (output logic o);
  import p::*;
  logic [7:0] a [4];
  logic d [$high(a) + p::A[0]:0];
  assign o = d[0];
endmodule
