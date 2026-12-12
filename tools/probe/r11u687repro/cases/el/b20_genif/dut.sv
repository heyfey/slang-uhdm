module top #(parameter bit E = 1) (input logic [1:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  if (E) begin : gi
    always_comb begin
      e_t [1:0] v;
      v = i;
      o = v;
    end
  end
endmodule
