// r11u506 B/b22: size cast inside an interface
interface ifc #(parameter int W = 8);
  logic [15:0] a, o;
  assign o = W'(a);
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc i ();
  assign i.a = a;
  assign o = i.o;
endmodule
