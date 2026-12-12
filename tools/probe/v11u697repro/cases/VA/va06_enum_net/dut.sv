module m (input logic [1:0] x, output logic [1:0] y [2]);
  typedef enum logic [1:0] { A, B, C, D } e_t;
  for (genvar i = 0; i < 2; i++) begin : gg
    wire e_t arr [2];
    e_t v [2];
    assign arr = '{e_t'(x), e_t'(~x)};
    assign v = arr;
    assign y[i] = v[i];
  end
endmodule
module top (input logic [1:0] x, output logic [1:0] y [2]);
  m u (.x(x), .y(y));
endmodule
