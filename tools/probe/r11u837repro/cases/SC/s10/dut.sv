interface ifc;
  logic [31:0] v;
  assign v = $rtoi(21.37);
endinterface
module top(input logic [3:0] x, output logic [31:0] o, output logic [3:0] w);
  ifc i();
  assign o = i.v;
  assign w = x;
endmodule
