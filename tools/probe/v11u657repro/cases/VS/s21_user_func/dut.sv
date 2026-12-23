package sp;
  typedef struct packed { logic [3:0] x; logic y; } rec_t;
  parameter int W = 5;
  localparam int LW = 3;
  typedef enum logic [1:0] { E0, E1 } e_t;
  logic [6:0] pv;
endpackage

module dut (input logic [7:0] d, output logic [7:0] q);
  function automatic int f(input int a); return a; endfunction
  logic [f(sp::W):0] v;
  assign v = d;
  assign q = v;
endmodule
