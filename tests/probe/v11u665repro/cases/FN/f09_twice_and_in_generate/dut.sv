module ch (output logic o);
  reg [7:0] m [4];
  initial foreach (m[i]) m[i] = 8'd0;
  assign o = 1'b0;
endmodule
module dut (output logic o1, o2, o3);
  ch u1 (.o(o1));
  ch u2 (.o(o2));
  if (1) begin : g
    ch u3 (.o(o3));
  end
endmodule
