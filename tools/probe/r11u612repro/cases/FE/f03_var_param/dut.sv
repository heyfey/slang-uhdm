module top #(parameter int N = 3)(input logic [N-1:0] a, output logic [N-1:0] q);
  logic [N-1:0] v;
  assign v = a;
  always_comb begin
    q = '0;
    foreach (v[i]) q[i] = v[i];
  end
endmodule
