`define LD localparam int X = 1; localparam int I = 2;
interface ifc;
  localparam int J0 = 0;
  `LD
  localparam int J = 3;
  logic [7:0] v;
  assign v = 8'(J0 + X + I + J);
endinterface
module top(output logic [7:0] o);
  ifc i();
  assign o = i.v;
endmodule
