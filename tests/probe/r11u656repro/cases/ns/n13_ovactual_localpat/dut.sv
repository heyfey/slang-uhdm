typedef struct packed { logic [31:0] a; } s_t;
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top;
  parameter s_t P = '{a: 5};
  child #(.R(P)) c ();
endmodule
