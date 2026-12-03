interface intf #(parameter int W = 32) ();
  logic [W-1:0] d;
  logic [W-1:0] e [2];
  modport mp (input d, e);
endinterface
module m(intf p, output logic [15:0] o);
  localparam HALF = 16;
  function automatic logic [15:0] id(logic [15:0] x); return x; endfunction
  assign o = id(p.d[HALF+:HALF]);
endmodule
module top(output logic [15:0] o);
  intf #(.W(32)) i0 (); m u (.p(i0), .o(o));
endmodule
