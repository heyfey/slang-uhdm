module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  wire [W:0] n = d;
  child u (.w(d[0]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
