package p;
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
endpackage
module top (output logic [31:0] o);
  import p::*;
  assign o = f(1);
endmodule
