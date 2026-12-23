module top(input logic [7:0] pf, output logic [7:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } t;
  for (genvar x = 0; x < 1; x++) begin : g
    t a [2];
  end
endmodule
