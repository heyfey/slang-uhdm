// an untyped ranged package localparam initialized by a size cast with a literal width
package p;
  localparam w = 20;
  localparam [19:0] A = 20'('h8);
endpackage
module dut import p::*; (input logic [19:0] a, output logic y);

  assign y = a == A;
endmodule
