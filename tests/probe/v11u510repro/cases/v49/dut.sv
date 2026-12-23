module sub #(parameter type T = logic [3:0]) (input T [1:0] d, output T [1:0] q);
  T [1:0] x;
  always_comb begin
    x = '0;
    foreach (x[i]) x[i] = d[i];
  end
  assign q = x;
endmodule
module top(input logic [7:0] d, output logic [7:0] q);
  sub u(.d(d), .q(q));
endmodule
