package p;
  typedef struct packed { logic x; logic y; } s_t;
endpackage
module dut (output logic [1:0] o);
  localparam p::s_t D = 2'b10;
  p::s_t arr [2];
  assign arr[0] = D;
  assign arr[1] = D;
  assign o = arr[0];
endmodule
