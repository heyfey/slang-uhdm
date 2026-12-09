module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [9:0] d, output logic [W:0] q, output logic wr);
  assign q = d;
  child u (.w(d[0]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic [9:0] q, output logic wr);
  mid u_mid (.*);
endmodule
