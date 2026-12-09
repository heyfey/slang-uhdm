module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  child u (.w(d[0]), .ow(wr));
endmodule
module dut (input logic [9:0] d, input logic [3:0] e, output logic wr, output logic wr2);
  mid u_mid (.*);
  mid #(.W(3)) u_mid2 (.d(e), .wr(wr2));
endmodule
