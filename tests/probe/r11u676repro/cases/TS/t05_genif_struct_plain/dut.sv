module top #(parameter bit EN = 1) (input logic [7:0] p, output logic [7:0] c);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } comp_t;
  if (EN) begin : g
    comp_t k;
    always_comb begin
      k.a = p[3:0];
      k.b = p[7:4];
    end
    assign c = k;
  end
endmodule
