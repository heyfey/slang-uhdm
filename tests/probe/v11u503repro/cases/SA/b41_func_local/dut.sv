module top(output int o);
  function automatic int f();
    int l = 4'b1010;
    return l;
  endfunction
  assign o = f();
endmodule
