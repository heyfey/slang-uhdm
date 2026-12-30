function automatic int uf(int a);
  $my_t(a);
  return a;
endfunction
module top;
  int r;
  initial r = uf(1);
endmodule
