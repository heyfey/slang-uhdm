module top(in, out, inv);
  parameter N = 8;
  typedef enum {Z0, Z1, Z2, Z3} e_t;
  input [7:0] in;
  input inv;
  output [7:0] out;
  and A[Z3:0] (out[3:0], in[3:0], inv);
endmodule
