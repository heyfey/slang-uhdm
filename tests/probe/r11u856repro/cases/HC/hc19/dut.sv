module sub;
  function integer t(input integer a);
    t = a + 1;
  endfunction
endmodule

module top;
  sub u();
  initial void'(u.t(1));
endmodule
