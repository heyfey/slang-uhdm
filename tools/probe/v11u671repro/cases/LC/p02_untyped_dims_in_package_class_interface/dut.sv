package pk;
  parameter [1:0][7:0] PP = 16'h0102;
endpackage
class C;
  parameter [1:0][3:0] CP = 8'h12;
endclass
interface ifc #(parameter [1:0][7:0] IP = 16'h0304) ();
  logic [15:0] v;
  assign v = IP;
endinterface
module top #(parameter [2:0][3:0] HP = 12'h123) (output logic [15:0] o, output logic [11:0] h);
  ifc i();
  assign o = pk::PP ^ i.v;
  assign h = HP;
endmodule
