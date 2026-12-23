module top(output real o);
  function automatic real f();
    localparam real p = 1.0/0.0;
    return p;
  endfunction
  assign o = f();
endmodule
