package a;
  typedef enum logic [1:0] { S0, S1, S2 } t;
endpackage
package b;
  import a::*;
  typedef logic [3:0] t;
  localparam t Z = 4'd2;
endpackage
module dut import b::*; (input t i, output t o);
  assign o = i + Z;
endmodule
