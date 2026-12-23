module sub #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
module dut #(parameter int N = 5) (input logic [N-1:0] s, output logic o, o2);
  sub #(.N(N)) u (.s(s), .o(o));
  always_comb begin
    o2 = 1'b0;
    foreach (s[i]) o2 ^= s[i];
  end
endmodule
