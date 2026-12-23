module c #(parameter int N = 3)(input logic [N-1:0] a, output logic [N-1:0] q);
  always_comb begin
    q = '0;
    foreach (a[i]) q[i] = a[i];
  end
endmodule
module top(input logic [4:0] a, output logic [4:0] q);
  c #(.N(5)) u(.a(a), .q(q));
endmodule
