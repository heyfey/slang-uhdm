typedef struct packed { logic [2:0] f; logic g; } e_t;
typedef e_t q_t[];
class types;
  q_t q;
endclass
module top; initial begin types p = new; end endmodule
