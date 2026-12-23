package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (input logic [3:0] d, output logic [3:0] q);
  function automatic logic [3:0] f(input logic [3:0] a);
    wp::node_t t;
    t = a;
    return t;
  endfunction
  assign q = f(d);
endmodule
