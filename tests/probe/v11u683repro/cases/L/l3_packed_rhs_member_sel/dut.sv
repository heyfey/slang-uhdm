module top(input logic [7:0] x, output logic [2:0] o);
  typedef struct packed { logic [1:0] f; } e_t;
  e_t [3:0] s;
  assign s = x;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = s[i+1].f[0];
  end
endmodule
