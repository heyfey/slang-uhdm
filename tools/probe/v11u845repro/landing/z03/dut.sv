module y03 #(parameter type T = logic [5:0]) (input T d, output logic [$bits(T)-1:0] q);
  typedef struct packed { logic [2:0] x; T y; } w_t;
  logic [$bits(w_t)-1:0] flat;
  logic [$bits(d):1] r1;
  localparam int BW = $bits(w_t);
  logic [BW-1:0] r2;
  wire [$bits(T)*2-1:0] dbl = {d, d};
  assign flat = {3'b0, d};
  assign q = d;
endmodule
