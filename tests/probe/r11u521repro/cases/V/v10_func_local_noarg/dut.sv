module top(output int o);
  function automatic int f();
    int q[3][2];
    q[0][1] = 5;
    return q[0][1];
  endfunction
  assign o = f();
endmodule
