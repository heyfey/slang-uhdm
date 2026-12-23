typedef enum logic [1:0] { E0, E1, E2 } e_t;
module top(input logic [3:0] d, output logic [7:0] o);
  wire e_t [1:0] w [2];
  assign w[0] = d;
  assign w[1] = ~d;
  assign o = {w[0], w[1]};
endmodule
