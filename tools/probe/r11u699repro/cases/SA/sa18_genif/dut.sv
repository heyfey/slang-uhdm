module top #(parameter bit E = 1) (input logic [3:0] d, output logic [3:0] q);
  if (E) begin : g
    typedef struct {
      struct { logic [3:0] x; logic y; } m[2];
      logic b;
    } t_t;
    t_t v;
    assign v.m[0].x = d;
    assign q = v.m[0].x;
  end
endmodule
