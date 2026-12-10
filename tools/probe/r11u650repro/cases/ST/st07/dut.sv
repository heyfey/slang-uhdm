module dut (output logic [1:0] o);
  typedef struct packed { logic x; logic y; } s_t;
  localparam s_t D = 2'b10;
  s_t arr [2] = '{2'b00, 2'b01};
  assign o = arr[0] ^ D;
endmodule
