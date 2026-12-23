module top (input logic [7:0] p, output logic [1:0][7:0] c);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } comp_t;
  for (genvar j = 0; j < 2; j++) begin : g
    comp_t k;
    always_comb begin
      k.a = p[3:0];
      k.b = p[7:4];
    end
    assign c[j] = k;
  end
endmodule
