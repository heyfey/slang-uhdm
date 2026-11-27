// an untyped ranged package localparam initialized by a size cast of a sized literal
package p;
  localparam w = 20;
  localparam [w-1:0] A = (w)'(8'h8);
endpackage
module dut import p::*; (input logic [19:0] a, output logic y);

  assign y = a == A;
endmodule
