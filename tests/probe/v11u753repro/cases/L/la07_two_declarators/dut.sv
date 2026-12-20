module top;
  function automatic int f();
    int a[$][$], b[string][2];
    return a.size() + b.size();
  endfunction
  int r;
  initial r = f();
endmodule
