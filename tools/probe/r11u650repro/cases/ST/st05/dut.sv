module dut (output logic [1:0] o);
  typedef union packed { logic [1:0] x; logic [1:0] y; } s_t;
  localparam s_t D = 2'b10;
  s_t arr [2];
  assign arr[0] = D;
  assign arr[1] = D;
  assign o = arr[0];
endmodule
