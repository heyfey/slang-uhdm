module sub #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
module dut (input logic [4:0] s, input logic [1:0] t, output logic o, o2);
  sub #(.N(5)) u (.s(s), .o(o));
  sub #(.N(2)) u2 (.s(t), .o(o2));
endmodule
