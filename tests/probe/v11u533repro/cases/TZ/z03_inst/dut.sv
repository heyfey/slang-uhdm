typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
module child #(parameter logic [7:0] A = '0, parameter logic [7:0] B = '0) (output s_t o);
  localparam s_t S = '{a: A, b: B};
  assign o = S;
endmodule
module top();
  s_t x, y, z;
  child u1(.o(x));
  child #(.A(8'h5)) u2(.o(y));
  child #(.B('0)) u3(.o(z));
endmodule
