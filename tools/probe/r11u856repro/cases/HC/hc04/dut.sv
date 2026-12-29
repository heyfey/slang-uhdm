module sub;
  function integer t(input integer a);
    t = a + 1;
  endfunction
endmodule

module top;
  sub u();
  integer x;
  initial x = u.t(1);
endmodule
