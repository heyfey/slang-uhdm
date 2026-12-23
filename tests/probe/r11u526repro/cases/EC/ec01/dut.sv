// module typedef enum, size casts of unsized based literals, width a parameter
module top(input logic [1:0] s, output logic [2:0] o);
  localparam int W = 2;
  typedef enum logic [W:0] { A = (W+1)'('d0), B = (W+1)'('d1), C = (W+1)'('d4) } e_t;
  e_t e;
  assign e = s[0] ? B : C;
  assign o = e;
endmodule
