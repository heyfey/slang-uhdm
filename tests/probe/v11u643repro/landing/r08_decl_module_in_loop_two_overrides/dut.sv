module child #(parameter shortint W = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  child u (.w(d[0]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic [1:0] wr);
  for (genvar i = 0; i < 2; i++) begin : g
    mid #(.W(i + 3)) u_mid (.d(d[i+3:0]), .wr(wr[i]));
  end
endmodule
