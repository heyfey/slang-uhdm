module top #(parameter type PT = type(int)) (input logic [3:0] a, output logic [3:0] o);
  var type(a) v;
  localparam type LT = type(a);
  LT w;
  typedef type(a) td_t;
  td_t x;
  PT y;
  always_comb begin
    v = a;
    w = v;
    x = w;
    y = 0;
    o = x;
  end
endmodule
