module dut (output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  localparam logic [3:0][7:0] P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C};
  s_t w;
  assign w = P[1];
  assign o = w;
endmodule
