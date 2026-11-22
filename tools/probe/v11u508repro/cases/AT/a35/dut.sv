module top #(parameter int W = 3) (input logic [W:0] i, output logic [W:0] o);
  localparam int b = W + 2;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
  e_t st;
  always_comb begin
    st = e_t'(i);
    o = st[W:0];
  end
endmodule
