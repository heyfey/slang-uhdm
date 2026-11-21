package p1;
  localparam logic [3:0] V = 4'h1;
  localparam logic [31:0] ID = {V, 27'h0, 1'b1};
endpackage
module sub #(parameter logic [31:0] P = 32'h1) (output logic [31:0] q);
  assign q = P;
endmodule
module dut #(parameter logic [31:0] D = p1::ID) (output logic [31:0] q);
  sub #(.P(D)) u (.q(q));
endmodule
