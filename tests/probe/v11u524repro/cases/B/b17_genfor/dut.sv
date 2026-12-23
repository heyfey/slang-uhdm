module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [3:0] d, output logic [7:0] q);
  for (genvar i = 0; i < 2; i++) begin : g
    inner #(logic [3:0]) u_in (.d(d), .q(q[i*4 +: 4]));
  end
endmodule
