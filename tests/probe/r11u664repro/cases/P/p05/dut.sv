module dut(w);
  function automatic integer bar(integer a);
    bar = 2 ** a;
  endfunction
  output integer w = bar(4);
endmodule
