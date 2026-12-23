module top(output integer w = bar(3));
  function automatic integer bar(integer a);
    bar = a * 3;
  endfunction
endmodule
