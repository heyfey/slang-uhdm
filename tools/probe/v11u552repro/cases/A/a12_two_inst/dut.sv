interface intf #(parameter int W = 32) ();
  logic [W-1:0] d;
  logic [W-1:0] e [2];
  modport mp (input d, e);
endinterface
module m #(parameter int WW = 32) (intf p, output logic [15:0] o);
  localparam int HH = 16;
  assign o = p.d[0+:HH];
endmodule
module top(output logic [15:0] o, output logic [15:0] o2);
  intf #(.W(32)) i0 (); intf #(.W(64)) i1 ();
  m u (.p(i0), .o(o));
  m #(.WW(64)) v (.p(i1), .o(o2));
endmodule
