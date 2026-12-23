// r11u550 F/f05: an initialized port in an instantiated child.
module child(w);
  function automatic integer bar(integer a);
    bar = a + 1;
  endfunction
  output integer w = bar(4);
endmodule
module top(output integer o);
  child c(.w(o));
endmodule
