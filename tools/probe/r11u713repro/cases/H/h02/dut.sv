typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
interface ifc;
  sh_t x [2];
endinterface
module top(input logic [63:0] r, output logic [63:0] o);
  ifc i();
  assign i.x[0] = r;
  assign o = i.x[0];
endmodule
