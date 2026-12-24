package p;
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
endpackage
module top (output logic [31:0] o, output logic [31:0] q);
  assign o = p::f(4);
  assign q = p::f(4);
endmodule
