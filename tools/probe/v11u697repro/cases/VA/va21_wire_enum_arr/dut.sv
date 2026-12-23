module m (input logic [1:0] x, output logic [1:0] y);
  typedef enum logic [1:0] { A, B, C, D } e_t;
  if (1) begin : gg
    wire e_t arr [2];
    assign arr = '{e_t'(x), e_t'(~x)};
    assign y = arr[1];
  end
endmodule
module top (input logic [1:0] x, output logic [1:0] y);
  m u (.x(x), .y(y));
endmodule
