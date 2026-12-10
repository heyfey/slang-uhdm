package p;
  typedef enum logic [1:0] { A, B, C } e_t;
endpackage
package q;
  typedef struct packed { logic x; p::e_t m; } s_t;
endpackage
module dut (output logic [2:0] o);
  localparam q::s_t D = '{x: 1'b1, m: p::A};
  assign o = D;
endmodule
