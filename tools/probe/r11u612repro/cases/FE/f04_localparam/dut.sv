module top(input logic [2:0] a, output logic [2:0] q);
  localparam int N = 3;
  logic [N-1:0] v;
  assign v = a;
  always_comb begin
    q = '0;
    foreach (v[i]) q[i] = v[i];
  end
endmodule
