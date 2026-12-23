module dut (output logic [1:0] o);
  typedef struct packed { logic x; logic y; } s_t;
  localparam s_t D = 2'b10;
  localparam s_t E = 2'b01;
  s_t arr [2];
  assign arr[0] = D;
  assign arr[1] = E;
  assign o = arr[0];
endmodule
