module top(output logic o);
  typedef logic [8-1:0] td_t;
  function automatic logic f();
    td_t [1:0] vv;
    vv = '0;
    return vv[0][0];
  endfunction
  assign o = f();
endmodule
