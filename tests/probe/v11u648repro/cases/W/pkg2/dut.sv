package p0;
  typedef logic [1:0] t;
endpackage
package p;
  typedef logic [1:0] t;
  parameter int PW = 3;
endpackage
module dut #(parameter int N = 3) (input logic [7:0] a, output logic [7:0] b);
  localparam int L = N + 1;
  p0::t [N-1:0] w;
  p::t [N-1:0] v;
  assign v = a;
  assign b = v;
endmodule
