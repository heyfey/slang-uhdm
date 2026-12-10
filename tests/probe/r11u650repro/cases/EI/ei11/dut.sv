package p;
  typedef enum logic [1:0] { A, B, C } e_t;
endpackage
interface ifc (output logic [2:0] o);
  typedef struct packed { logic x; p::e_t m; } s_t;
  localparam s_t D = '{x: 1'b1, m: p::A};
  assign o = D;
endinterface
module dut (output logic [2:0] o);
  ifc u (.o(o));
endmodule
