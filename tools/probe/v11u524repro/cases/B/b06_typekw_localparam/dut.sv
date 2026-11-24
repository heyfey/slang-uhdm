module inner #(type T = logic) (input T d, output T q);
  localparam int X = 3;
  assign q = d;
endmodule
module dut(input logic [7:0] d, output logic [7:0] q);
  inner #(logic [7:0]) u_in (.d(d), .q(q));
endmodule
