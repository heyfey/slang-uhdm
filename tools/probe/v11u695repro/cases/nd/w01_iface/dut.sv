package p;
  typedef logic [7:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
interface bus_if;
  p::sh_t d;
endinterface
module top (input logic [15:0] r, output logic [15:0] o);
  bus_if bi ();
  assign bi.d = r;
  assign o = bi.d;
endmodule
