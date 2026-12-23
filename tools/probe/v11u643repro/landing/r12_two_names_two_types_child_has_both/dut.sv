module child #(parameter longint W = 4, parameter longint L = 1) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [9:0] d, output logic wr);
  localparam logic [3:0] L = 4'd2;
  logic [W:L] v;
  assign v = d[9:2];
  child u (.w(v[2]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
