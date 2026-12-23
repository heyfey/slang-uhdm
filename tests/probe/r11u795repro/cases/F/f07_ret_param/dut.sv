module top(output int o);
  parameter int H = 31;
  function automatic int f();
    return H;
  endfunction
  assign o = f();
endmodule
