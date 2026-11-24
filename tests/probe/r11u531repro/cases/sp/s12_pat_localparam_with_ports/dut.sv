module ip #(parameter int W = 16) (output logic [W-1:0] o);
  localparam logic [7:0] A = 8'h05;
  localparam logic [7:0] B = 8'h06;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: A, b: B};
  assign o = S;
endmodule
module top (output logic [15:0] o);
  ip u_ip (.o);
endmodule
