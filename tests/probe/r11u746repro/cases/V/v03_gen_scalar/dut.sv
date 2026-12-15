package p;
  localparam int D = 0;
endpackage
interface I #(parameter int A = 16, parameter int B = 32);
  import p::*;
  logic [A-1:0] a;
  modport m (input a);
  modport h (output a);
endinterface
module C (input logic [7:0] x);
endmodule
module M (I.m ifc);
  C c (.x(ifc.a));
endmodule
module top;
  I #(8, 32) ifs[2]();
  if (1) begin : g
    M u0 (.ifc(ifs[1]));
  end
endmodule
