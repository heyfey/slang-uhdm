module child #(parameter logic [7:0] L = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [9:0] d, output logic wr);
  localparam int unsigned L = W;
  logic [L:0] v;
  assign v = d;
  child u (.w(v[0]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
