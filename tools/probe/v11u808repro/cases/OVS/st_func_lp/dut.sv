module top(output int o);
  function automatic int f();
    localparam p = 2'b11 + 2'b01;
    return p;
  endfunction
  assign o = f();
endmodule
