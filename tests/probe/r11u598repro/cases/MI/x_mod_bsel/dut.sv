module top;
  string qq[$];
  int r;
  function automatic void f(int j);
    if (qq[j] == "") r = 1;
  endfunction
endmodule
