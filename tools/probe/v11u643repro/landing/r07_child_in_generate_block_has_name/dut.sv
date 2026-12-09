module child #(parameter longint W = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  if (W > 2) begin : g
    child u (.w(d[0]), .ow(wr));
  end
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
