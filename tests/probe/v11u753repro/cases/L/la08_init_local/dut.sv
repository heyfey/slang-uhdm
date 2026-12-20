module top;
  function automatic int f();
    int a[$][$] = {};
    return a.size();
  endfunction
  int r;
  initial r = f();
endmodule
