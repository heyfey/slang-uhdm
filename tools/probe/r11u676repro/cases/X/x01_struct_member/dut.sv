module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  if (EN) begin : g
    s_t v;
    always_comb begin
      v = '0;
      v.a = x[3:0];
    end
    assign o = v;
  end
endmodule
