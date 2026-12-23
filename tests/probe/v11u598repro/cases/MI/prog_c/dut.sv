program pg;
  int qq[$][$];
  int r;
  function automatic int f(int j);
    if (qq[j].size() == 0) r = 1;
    return 0;
  endfunction
endprogram
module top; endmodule
