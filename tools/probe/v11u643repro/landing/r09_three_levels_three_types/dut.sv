module leaf #(parameter longint W = 2) (input logic [W:0] d, output logic wr);
  assign wr = d[0];
endmodule
module sub #(parameter logic [7:0] W = 5) (input logic [W:0] d, output logic wr);
  leaf u (.d(d[2:0]), .wr(wr));
endmodule
module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  sub u (.d(d[5:0]), .wr(wr));
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
