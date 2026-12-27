module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  typedef enum {E0, E1, E2} e_t;
  sub u(.a(E1 + 1), .y(y));
endmodule
