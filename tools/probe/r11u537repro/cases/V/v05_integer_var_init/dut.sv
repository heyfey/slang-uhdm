module top(output integer o);
  function automatic integer bar(integer a);
    bar = 2 ** a;
  endfunction
  integer w = bar(3);
  assign o = w;
endmodule
