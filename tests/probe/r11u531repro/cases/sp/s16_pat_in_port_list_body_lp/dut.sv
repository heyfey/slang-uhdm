package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module ip import p::*; #(parameter logic [7:0] A = 8'h05, parameter s_t S = '{a: A, b: 8'h06}) (output logic [15:0] o);
  localparam int K = 3;
  assign o = S;
endmodule
module top (output logic [15:0] o);
  ip u_ip (.o);
endmodule
