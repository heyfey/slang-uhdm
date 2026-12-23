typedef struct packed { logic a; logic [2:0] b; } s_t;
module sub (input logic [3:0] i [2], output logic [3:0] o);
  assign o = i[0] ^ i[1];
endmodule
module top (input logic [3:0] x, output logic [3:0] y [2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    s_t arr [2];
    assign arr = '{s_t'(x), s_t'(~x)};
    sub u (.i(arr), .o(y[g]));
  end
endmodule
