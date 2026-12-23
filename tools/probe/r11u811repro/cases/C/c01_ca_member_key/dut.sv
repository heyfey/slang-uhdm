module dut(output logic [11:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam logic [7:0] K = 8'hA5;
  s_t w;
  assign w = '{a: K, b: 4'h3};
  assign o = w;
endmodule
