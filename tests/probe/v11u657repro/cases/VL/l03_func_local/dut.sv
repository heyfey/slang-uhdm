package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
  typedef pair_s word_t;
endpackage

module dut (input logic [6:0] d, output logic [6:0] q);
  function automatic logic [6:0] f(input logic [6:0] x);
    logic [$bits(cfg_pkg::word_t)-1:0] tmp;
    tmp = x;
    return tmp;
  endfunction
  assign q = f(d);
endmodule
