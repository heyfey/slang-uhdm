module inner #(int W = 4, type T = logic) (input T d, output T q, output logic [W-1:0] w);
  assign q = d;
  assign w = '0;
endmodule
module dut(input logic [7:0] d, output logic [7:0] q, output logic [4:0] w);
  inner #(5, logic [7:0]) u_in (.d(d), .q(q), .w(w));
endmodule
