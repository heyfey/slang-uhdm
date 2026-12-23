// an untyped ranged package localparam initialized by a size cast whose width is a parameter of a separated hex literal, read qualified
package p;
  localparam w = 20;
  localparam [w-1:0] A = (w)'('h0_8000);
endpackage
module dut (input logic [19:0] a, output logic y);
  assign y = a == p::A;
endmodule
