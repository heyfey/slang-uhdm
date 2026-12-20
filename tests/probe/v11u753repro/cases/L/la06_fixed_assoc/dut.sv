module top;
  function automatic int f();
    int a[2][string];
    a[1]["x"] = 3;
    return a[1].size();
  endfunction
  int r;
  initial r = f();
endmodule
