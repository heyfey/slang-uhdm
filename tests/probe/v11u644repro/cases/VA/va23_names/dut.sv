package cfg_pkg;
  typedef logic [3:0] word_t;
endpackage
module dut_core import cfg_pkg::*; (input logic s, output logic [3:0] o);
  function automatic word_t make_word(input logic a);
    make_word = {4{a}};
  endfunction
  assign o = make_word(s);
endmodule
