package pk;
  parameter int N = 4;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef struct packed { logic [1:0] x; logic y; } s_t;
  typedef s_t [N-1:0] sa_t;
endpackage
module ch(input pk::sa_t d, output logic q);
  assign q = d[0].y;
endmodule
module top(input pk::sa_t d, output logic [4:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    ch c (.d(d), .q(o[i]));
  end
  ch c1 (.d(d), .q(o[3]));
  ch c2 (.d(d), .q(o[4]));
endmodule
