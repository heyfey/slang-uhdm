package pk;
  function automatic int get();
    int a [3] = '{10, 11, 12};
    return a[2];
  endfunction
  localparam int Q = get();
endpackage
module top(output int o);
  assign o = pk::Q;
endmodule
