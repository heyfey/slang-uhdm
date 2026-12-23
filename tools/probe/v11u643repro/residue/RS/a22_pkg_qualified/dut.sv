package p;
  parameter int W = 9;
endpackage
module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int Z = 1) (input logic [p::W:0] d, output logic wr);
  child u (.w(d[0]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
