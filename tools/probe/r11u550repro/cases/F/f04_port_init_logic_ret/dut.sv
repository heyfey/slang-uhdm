// r11u550 F/f04: a port initialized by a call with a logic vector return type.
module gate(w);
  function automatic logic [5:0] dbl(logic [5:0] a);
    dbl = a << 1;
  endfunction
  output logic [5:0] w = dbl(6'd5);
endmodule
