module top (output logic [15:0] o);
  localparam logic [7:0] A = '0;
  localparam logic [7:0] B = 8'h3;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: A, b: B};
  assign o = S;
endmodule
