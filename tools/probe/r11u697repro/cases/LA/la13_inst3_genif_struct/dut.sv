typedef struct packed { logic a; logic [2:0] b; } s_t;
module m (input logic [3:0] x, output logic [3:0] y);
  if (1) begin : gg
    s_t arr [2];
    assign arr = '{s_t'(x), s_t'(~x)};
    assign y = arr[1];
  end
endmodule
module top (input logic [3:0] x, output logic [3:0] y, output logic [3:0] z, output logic [3:0] w);
  m u1 (.x(x), .y(y));
  m u2 (.x(~x), .y(z));
  m u3 (.x(x ^ 4'h5), .y(w));
endmodule
