package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  parameter int P = 9;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  function automatic logic [$bits(pk::base_t)-1:0] f(input logic [8:0] x);
    return x;
  endfunction
  assign q_o = f(d_i);
endmodule
