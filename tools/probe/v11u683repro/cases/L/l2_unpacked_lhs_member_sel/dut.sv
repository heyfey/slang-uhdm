module top(output logic [7:0] o);
  typedef struct packed { logic [1:0] f; } e_t;
  e_t s [3:0];
  for (genvar i = 0; i < 3; i++) begin : g
    assign s[i+1].f[0] = 1'b1;
    assign s[i+1].f[1] = 1'b0;
  end
  assign s[0] = '0;
  assign o = {s[3], s[2], s[1], s[0]};
endmodule
