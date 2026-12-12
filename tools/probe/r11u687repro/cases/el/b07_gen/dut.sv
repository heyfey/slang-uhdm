module top(input logic [1:0] i, output logic [3:0] o [3]);
  typedef struct packed {logic a; logic b;} e_t;
  for (genvar g = 0; g < 3; g++) begin : gg
    always_comb begin
      e_t [1:0] v;
      v = i;
      o[g] = v;
    end
  end
endmodule
