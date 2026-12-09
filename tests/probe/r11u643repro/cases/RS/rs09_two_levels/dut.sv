module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  child u (.w(d[0]), .ow(wr));
endmodule
module upper #(parameter int unsigned V = 9) (input logic [V:0] d, output logic wr);
  mid #(.W(V)) u_mid (.*);
endmodule
module dut (input logic [9:0] d, output logic wr);
  upper u_up (.*);
endmodule
