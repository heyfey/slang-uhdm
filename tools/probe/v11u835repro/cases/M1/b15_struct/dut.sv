typedef struct packed {logic [3:0] a; logic [3:0] b;} s_t;
parameter s_t P = 8'hA5;
module top(output logic [31:0] o);
  assign o = P;
endmodule
