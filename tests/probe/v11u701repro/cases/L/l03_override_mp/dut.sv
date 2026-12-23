package pk;
  typedef logic [7:0] byte_t;
endpackage
interface bus_if import pk::*; #(parameter int D = 2) ();
  typedef logic [3:0] loc_t;
  loc_t lv [D];
  byte_t bv [D];
  modport src (output lv, output bv);
endinterface
module drv (bus_if.src b, input logic [7:0] v);
  assign b.lv[0] = v[3:0];
  assign b.bv[0] = v;
endmodule
module top (input logic [7:0] v);
  bus_if #(.D(3)) i ();
  drv d (.b(i.src), .v(v));
endmodule
