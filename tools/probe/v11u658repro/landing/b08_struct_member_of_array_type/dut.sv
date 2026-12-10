package pk;
  parameter int N = 4;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef struct packed { logic [1:0] x; logic y; } s_t;
  typedef e_t [N-1:0] ea_t;
  typedef struct packed { ea_t arr; logic z; } w_t;
endpackage
module top(input pk::w_t w, output logic o);
  assign o = w.arr[1][0] ^ w.z;
endmodule
