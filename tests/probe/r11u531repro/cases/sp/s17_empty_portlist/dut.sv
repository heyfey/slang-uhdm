module ip #() (output logic [15:0] o);
  localparam logic [7:0] A = 8'h05;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: A, b: 8'h06};
  assign o = S;
endmodule
module top (output logic [15:0] o);
  ip u_ip (.o);
endmodule
