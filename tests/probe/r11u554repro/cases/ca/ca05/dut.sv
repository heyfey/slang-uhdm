// a logic-typed package localparam initialized by a size cast whose width is a parameter
package p;
  localparam w = 20;
  localparam logic [w-1:0] A = (w)'('h8);
endpackage
module dut import p::*; (input logic [19:0] a, output logic y);

  assign y = a == A;
endmodule
