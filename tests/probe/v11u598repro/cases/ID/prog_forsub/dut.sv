program pg;
  int r;
  function automatic int f(int k);
    int cur;
    for (int i = 0; i < 2; i++) begin cur++; end
    return 0;
  endfunction
endprogram
module top; endmodule
