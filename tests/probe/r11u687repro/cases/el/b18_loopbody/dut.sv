module top(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  always_comb begin
    o = '0;
    for (int k = 0; k < 2; k++) begin
      e_t [1:0] v;
      v = i;
      o = o | v;
    end
  end
endmodule
