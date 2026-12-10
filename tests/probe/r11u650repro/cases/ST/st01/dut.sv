module dut (output logic [1:0] o);
  typedef struct packed { logic x; logic y; } s_t;
  localparam s_t D = '{x: 1'b1, y: 1'b0};
  s_t arr [2];
  assign arr[0] = D;
  assign arr[1] = D;
  assign o = arr[0];
endmodule
