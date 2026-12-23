package pk; localparam int PW = 16; endpackage
interface intf #(parameter int W = 32) ();
  logic [W-1:0] d;
  logic [W-1:0] e [2];
  modport mp (input d, e);
endinterface
module m import pk::*; (intf p, output logic [15:0] o);
  assign o = p.d[PW+:PW];
endmodule
module top(output logic [15:0] o);
  intf #(.W(32)) i0 (); m u (.p(i0), .o(o));
endmodule
