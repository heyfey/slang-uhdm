module top #(parameter int N = 3)(input logic [N-1:0] a, output logic [N-1:0] q);
  always_comb begin
    q = '0;
    foreach (a[i]) q[i] = a[i];
  end
endmodule
