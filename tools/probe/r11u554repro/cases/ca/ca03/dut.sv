// an untyped ranged package localparam initialized by an unsized literal
package p;
  localparam w = 20;
  localparam [w-1:0] A = 'h8;
endpackage
module dut import p::*; (input logic [19:0] a, output logic y);

  assign y = a == A;
endmodule
