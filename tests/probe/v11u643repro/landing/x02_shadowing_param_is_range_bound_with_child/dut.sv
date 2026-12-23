package p;
  localparam int unsigned W = 10;
endpackage
module child #(parameter longint W = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid import p::*; #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  child u (.w(d[0]), .ow(wr));
endmodule
module dut #(parameter int unsigned W = 7) (input logic [9:0] d, output logic wr);
  mid u_mid (.d(d), .wr(wr));
endmodule
