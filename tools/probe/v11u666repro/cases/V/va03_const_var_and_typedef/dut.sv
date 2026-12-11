module top(input logic [3:0] a, output logic [3:0] o);
  typedef logic [3:0] n_t;
  always_comb begin
    var n_t x;
    x = a;
    o = x;
  end
endmodule
