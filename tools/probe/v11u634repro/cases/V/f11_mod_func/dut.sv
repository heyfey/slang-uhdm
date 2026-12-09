module top(output logic o);
  function automatic int fw(int x); return x-1; endfunction
  typedef logic [fw(8):0] td_t;
  td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
