module m #(parameter int N = 2) (output logic [7:0] o);
  typedef enum logic [1:0] { A, B } e_t;
  typedef e_t [N-1:0] d_t;
  d_t x;
  assign x = '0;
  assign o = 8'(x);
endmodule
module top (output logic [7:0] o);
  m #(.N(4)) u (.o(o));
endmodule
