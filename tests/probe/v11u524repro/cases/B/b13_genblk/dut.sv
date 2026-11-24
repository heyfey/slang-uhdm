module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [3:0] d, output logic [3:0] q);
  if (1) begin : g
    inner #(logic [3:0]) u_in (.d(d), .q(q));
  end
endmodule
