// v11u550 F/fa01_int_ret
module gate(w);
  function automatic int bar(int a);
    return a * 3;
  endfunction
  output int w = bar(4);
endmodule
