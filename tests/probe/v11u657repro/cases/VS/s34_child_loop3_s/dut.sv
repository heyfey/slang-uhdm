package sp;
  typedef struct packed { logic [3:0] x; logic y; } rec_t;
  parameter int W = 5;
  localparam int LW = 3;
  typedef enum logic [1:0] { E0, E1 } e_t;
  logic [6:0] pv;
endpackage

module child (input logic [$bits(sp::rec_t)-5'd1:0] a, output logic [4:0] b);
  assign b = a;
endmodule
module dut (input logic [4:0] d, output logic [4:0] q);
  for (genvar k = 0; k < 3; k++) begin : lp
    child u (.a(d), .b());
  end
  assign q = d;
endmodule
