module top(output int z);
  function automatic int f();
    const int rx = 1;
    return rx;
  endfunction
  assign z = f();
endmodule
