// r11u550 F/f01: the func_port_implied_dir shape, `output integer w = bar(4)`.
module gate(w);
  function automatic integer bar(integer a);
    bar = 2 ** a;
  endfunction
  output integer w = bar(4);
endmodule
