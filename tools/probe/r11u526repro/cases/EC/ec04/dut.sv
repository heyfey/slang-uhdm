// package typedef enum with size casts
package p;
  localparam int W = 3;
  typedef enum logic [W-1:0] { A = W'('d3), B = W'(1), C = (W)'('h7) } e_t;
endpackage
module top(output logic [2:0] o);
  p::e_t e;
  assign e = p::A;
  assign o = e;
endmodule
