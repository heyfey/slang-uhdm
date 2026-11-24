module inner (d, q);
  parameter int W = 2;
  parameter type T = logic;
  input T d;
  output T q;
  assign q = d;
endmodule
module dut(input logic [7:0] d, output logic [7:0] q);
  inner #(3, logic [7:0]) u_in (.d(d), .q(q));
endmodule
