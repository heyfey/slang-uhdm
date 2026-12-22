module top(output int o);
  function automatic int f();
    return 5;
  endfunction
  localparam int L = f();
  assign o = L;
endmodule
