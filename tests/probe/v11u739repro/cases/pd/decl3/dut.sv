package pk;
  typedef logic [15:0] word_t;
  class acc;
    function void run();
      word_t a, b, c;
      a = 1; b = a; c = b;
    endfunction
  endclass
endpackage
module top;
endmodule
