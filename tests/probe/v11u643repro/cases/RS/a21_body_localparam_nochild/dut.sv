module mid (input logic [9:0] d, output logic wr);
  localparam int W = 9;
  logic [W:0] q;
  assign q = d;
  assign wr = q[0];
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
