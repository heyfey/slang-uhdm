module top(input logic [1:0] a, output logic [1:0] o);
  typedef logic [1:0] t;
  always_comb begin : b
    t w [2];
    w[0] = a;
    o = w[0];
  end
endmodule
