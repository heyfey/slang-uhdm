module top (input logic [7:0] d, output logic [7:0] o);
  typedef logic [7:0] tab_t [2];
  assign o = f(d);
  function automatic logic [7:0] f(input logic [7:0] x);
    tab_t t;
    t = '{x, ~x};
    return t[1];
  endfunction
endmodule
