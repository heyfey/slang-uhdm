package a;
  typedef enum logic [1:0] { X0, X1 } t;
  typedef enum logic [1:0] { Y0, Y1 } k;
endpackage
package b;
  import a::*;
  typedef enum logic [2:0] { Z0, Z1, Z2 } t;
  localparam k KK = Y1;
endpackage
module dut import b::*; (input t i, output t o, output logic [1:0] o2);
  assign o = i;
  assign o2 = KK;
endmodule
