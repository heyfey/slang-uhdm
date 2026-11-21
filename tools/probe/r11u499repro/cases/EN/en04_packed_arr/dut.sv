module top (output logic [63:0] o);
  typedef enum { A, B } e_t;
  localparam int W = $bits(e_t [3:0]);
  assign o = W;
endmodule
