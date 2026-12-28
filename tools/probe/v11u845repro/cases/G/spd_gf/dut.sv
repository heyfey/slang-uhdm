typedef struct packed { logic [7:0] f; logic [7:0] g; } st_t;

module sub (input st_t c);
endmodule

module top (input logic [7:0] x, y);
  for (genvar g = 0; g < 1; g++) begin : G
    sub u (.c('{default: 8'h0}));
  end
endmodule
