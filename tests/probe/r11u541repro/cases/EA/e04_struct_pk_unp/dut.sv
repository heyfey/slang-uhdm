// rank 29 neighbour: the element is a packed STRUCT typedef.
module dut (input logic [5:0] x, output logic [11:0] o);
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  s_t [1:0] v [2];
  assign v[0] = x;
  assign v[1] = x;
  assign o = {v[1], v[0]};
endmodule
