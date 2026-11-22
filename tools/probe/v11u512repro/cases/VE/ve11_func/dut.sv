module top();
  function automatic int f();
    enum {F[2:0]} x;
    x = F1;
    return x;
  endfunction
  int r = f();
endmodule
