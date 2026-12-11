module ch (output logic o);
  logic [7:0] a [4];
  logic d [$high(a) - $low(a) + 1:0];
  assign o = d[0];
endmodule
module dut (output logic o1, o2, o3);
  ch u1 (.o(o1));
  ch u2 (.o(o2));
  if (1) begin : g
    ch u3 (.o(o3));
  end
endmodule
