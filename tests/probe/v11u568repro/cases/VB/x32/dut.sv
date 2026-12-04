package pk;
  parameter P = 3'h5;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
endpackage
module dut import pk::*; (output logic [6:0] o);
  localparam s_t V = '{a: 4'd1, c: P};
  assign o = V;
endmodule
