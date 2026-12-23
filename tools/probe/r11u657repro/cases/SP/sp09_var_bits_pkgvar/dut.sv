package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  logic [8:0] pv;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  logic [$bits(pk::pv)-1:0] v;
  assign v = d_i;
  assign q_o = v;
endmodule
