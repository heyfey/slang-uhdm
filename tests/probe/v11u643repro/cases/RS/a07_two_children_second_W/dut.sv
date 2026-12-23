module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module child2 #(parameter longint W = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  child u (.w(d[0]), .ow());
  child2 u2 (.w(d[1]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
