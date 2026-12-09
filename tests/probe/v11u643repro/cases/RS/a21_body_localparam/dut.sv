module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid (input logic [9:0] d, output logic wr);
  localparam int W = 9;
  logic [W:0] q;
  assign q = d;
  child u (.w(q[0]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
