package p;
  typedef enum logic [1:0] {A, B} e;
  typedef e e2;
  parameter int PN = 3;
endpackage
package r;
  typedef enum logic [2:0] {C0, C1} f;
endpackage
module dut #(parameter int N = 4) (output p::e [N-1:0] a, c, input logic [7:0] b, output logic [7:0] o);
  assign a = b;
  assign c = b;
  assign o = b;
endmodule
