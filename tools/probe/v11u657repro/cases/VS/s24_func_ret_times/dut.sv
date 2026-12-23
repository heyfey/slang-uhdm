package sp;
  typedef struct packed { logic [3:0] x; logic y; } rec_t;
  parameter int W = 5;
  localparam int LW = 3;
  typedef enum logic [1:0] { E0, E1 } e_t;
  logic [6:0] pv;
endpackage

module dut (input logic [9:0] d, output logic [9:0] q);
  function automatic logic [$bits(sp::rec_t)*2-1:0] f(input logic [9:0] a); return a; endfunction
  assign q = f(d);
endmodule
