program pg;
  int r;
  function automatic int f(int k);
    for (int i = 0; i < 2; i++) begin int cur; cur++; end
    return 0;
  endfunction
endprogram
module top; endmodule
