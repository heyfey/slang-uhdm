module m (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  assign o = f(4);
endmodule
module top (output logic [31:0] o, output logic [31:0] q);
  m u1 (.o(o));
  m u2 (.o(q));
endmodule
