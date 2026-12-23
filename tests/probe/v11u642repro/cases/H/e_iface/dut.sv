interface ifc;
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  localparam q_t P = '{x: 64'('1), y: 64'(2)};
  logic [63:0] v;
  assign v = P.x;
endinterface
module dut (output logic [63:0] o);
  ifc i0 ();
  assign o = i0.v;
endmodule
