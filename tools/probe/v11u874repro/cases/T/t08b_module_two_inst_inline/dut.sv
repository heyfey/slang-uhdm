module m;
  class c;
    function int f(int a);
      return a;
    endfunction
  endclass
  c o;
endmodule
module top;
  m u1();
  m u2();
endmodule
