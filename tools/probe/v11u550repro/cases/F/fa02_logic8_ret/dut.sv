// v11u550 F/fa02_logic8_ret
module gate(w);
  function automatic logic [7:0] bar(int a);
    return a + 1;
  endfunction
  output logic [7:0] w = bar(4);
endmodule
