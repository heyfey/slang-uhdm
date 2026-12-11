module dut (input logic [7:0] i, output logic [7:0] o, p);
  typedef enum logic [7:0] { A, B } e_t;
  typedef union packed { e_t e; logic [7:0] v; } u_t;
  u_t q;
  assign o = u_t'(i) ^ 8'h1;
  always_comb begin q = u_t'(i); p = q.v; end
endmodule
