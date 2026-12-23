interface ifc;
  function automatic int g();
    int la [2:-1];
    la[0] = 1;
    return la[0];
  endfunction
endinterface
module top(output int o);
  ifc u();
  assign o = u.g();
endmodule
