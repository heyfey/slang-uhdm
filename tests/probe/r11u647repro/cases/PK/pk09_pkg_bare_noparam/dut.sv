package pk;
  typedef logic [1:0] w_t;
  typedef struct packed { w_t a; logic [1:0] b; } s_t;
endpackage
module leaf (input pk::s_t i, output pk::s_t o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  leaf u (.i(i), .o(o));
endmodule
