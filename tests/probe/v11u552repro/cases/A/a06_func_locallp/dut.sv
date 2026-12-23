interface intf #(parameter int W = 32) ();
  logic [W-1:0] d;
  logic [W-1:0] e [2];
  modport mp (input d, e);
endinterface
module m(intf p, output logic [15:0] o);
  function automatic logic [15:0] f();
    localparam int FH = 16;
    return p.d[0+:FH];
  endfunction
  assign o = f();
endmodule
module top(output logic [15:0] o);
  intf #(.W(32)) i0 (); m u (.p(i0), .o(o));
endmodule
