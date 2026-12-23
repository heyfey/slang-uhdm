module sub(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  always_comb begin
    e_t [1:0] v;
    v = i;
    o = v;
  end
endmodule
module top(input logic [1:0] i, output logic [3:0] o [3]);
  for (genvar g = 0; g < 3; g++) begin : gg
    sub u(.i(i), .o(o[g]));
  end
endmodule
