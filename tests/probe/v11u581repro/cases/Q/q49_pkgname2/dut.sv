package p;
  parameter int W = 8;
  localparam int L = 6;
  typedef logic [W-1:0] n_t;
  typedef n_t al_t;
endpackage
package q;
  parameter int V = 4;
endpackage
typedef logic [p::W+q::V-1:0] word_t;
module dut(input word_t a, output logic [7:0] b);
  assign b = a;
endmodule
