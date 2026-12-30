module top(output int z);
  function automatic int f();
    const reg rx = 1'b1;
    return rx;
  endfunction
  assign z = f();
endmodule
