module top;
  string qq[$];
  int r;
  function automatic void f(int j);
    if (qq[j].len() == 0) r = 1;
  endfunction
endmodule
