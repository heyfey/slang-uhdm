module top (output logic [63:0] o);
  typedef enum logic [1:0] { A, B, C } e_t;
  localparam int W = $bits(e_t);
  assign o = W;
endmodule
