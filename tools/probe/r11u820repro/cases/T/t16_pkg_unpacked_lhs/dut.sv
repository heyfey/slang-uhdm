package p;
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
endpackage
module top (output logic [31:0] o [2]);
  assign o[0] = p::f(4);
  assign o[1] = 0;
endmodule
