module ch(output logic o);
  int q [$];
  initial o = q.size[0];
endmodule
module top(output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    ch u(.o(o[i]));
  end
endmodule
