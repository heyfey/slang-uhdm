function automatic int ux();
  int la [2:-1];
  la[0] = 1;
  return la[0];
endfunction
module top(output int o);
  assign o = ux();
endmodule
