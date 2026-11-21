module top (output logic [63:0] o);
  typedef enum { A, B } e_t;
  typedef e_t [3:0] a_t;
  localparam int W = $bits(a_t);
  assign o = W;
endmodule
