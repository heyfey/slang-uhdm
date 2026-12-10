module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  function automatic logic [7:0] f();
    word_u loc [2];
    loc[0] = '0;
    return loc[0].lo;
  endfunction
endmodule
