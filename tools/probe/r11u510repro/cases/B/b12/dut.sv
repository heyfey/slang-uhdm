module top #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] q);
  typedef struct packed { T [1:0] m; } st_t;
  st_t x;
  assign x = d;
  assign q = x;
endmodule
