module child #(parameter int N = 3, parameter type T = logic) (input T d, input logic [N-1:0] s, output logic o);
  always_comb begin
    o = ^d;
    foreach (s[i]) o ^= s[i];
  end
endmodule
module dut #(parameter int TW = 5) (input logic [TW-1:0] d, input logic [3:0] s, output logic o);
  typedef logic [TW-1:0] tag_t;
  child #(.N(4), .T(tag_t)) c (.d(d), .s(s), .o(o));
endmodule
