module c #(parameter int N = 2) (input logic [N-1:0] a, output logic [N-1:0] x);
  for (genvar i = 0; i < N; i++) begin : g
    always_comb begin
      automatic logic t;
      t = a[i];
      x[i] = t;
    end
  end
endmodule
module dut(input logic [2:0] a, output logic [1:0] x, output logic [2:0] y);
  c #(.N(2)) u0(a[1:0], x);
  c #(.N(3)) u1(a, y);
endmodule
