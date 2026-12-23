interface intf #(parameter int W = 32) ();
  logic [W-1:0] d;
  logic [W-1:0] e [2];
  modport mp (input d, e);
endinterface
module c(input logic [15:0] i, output logic [15:0] o); assign o = i; endmodule
module m(intf p, output logic [15:0] o);
  localparam HALF = 16;
  c cc (.i(p.d[HALF+:HALF]), .o(o));
endmodule
module top(output logic [15:0] o);
  intf #(.W(32)) i0 (); m u (.p(i0), .o(o));
endmodule
