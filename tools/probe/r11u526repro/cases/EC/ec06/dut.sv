// $unit enum with size casts (SCR1 shape)
localparam int unsigned W_HI = 10;
localparam int unsigned W_LO = 8;
localparam int unsigned W = W_HI - W_LO;
typedef enum logic [W:0] { A = (W+1)'('d0), B = (W+1)'('d3), C = (W+1)'('d5) } e_t;
module top(output logic [2:0] o);
  e_t e;
  assign e = C;
  assign o = e;
endmodule
