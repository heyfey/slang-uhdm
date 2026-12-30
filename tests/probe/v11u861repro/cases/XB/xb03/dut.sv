package p;
  function automatic int f(int a);
    begin : fb
      int k;
      k = a;
      $my_t(k);
    end
    return a;
  endfunction
endpackage
module top;
  int r;
  initial r = p::f(1);
endmodule
