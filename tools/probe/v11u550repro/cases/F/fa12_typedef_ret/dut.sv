// v11u550 F/fa12_typedef_ret
module gate(w);
  typedef logic [11:0] w_t;
  function automatic w_t bar(integer a);
    bar = a * 5;
  endfunction
  output w_t w = bar(4);
endmodule
