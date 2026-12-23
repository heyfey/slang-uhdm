module dut(output logic [7:0] y);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  localparam s_t [1:0] T = {8'h12, 8'h34};
  assign y = T[1];
endmodule
