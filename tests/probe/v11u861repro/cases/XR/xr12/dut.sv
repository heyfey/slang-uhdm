class C;
  function void m(real a); endfunction
endclass
module top;
  C c;
  initial begin c = new; c.m(2.5); end
endmodule
