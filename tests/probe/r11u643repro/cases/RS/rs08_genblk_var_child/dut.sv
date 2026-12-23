module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [9:0] d, output logic wr);
  if (1) begin : g
    logic [W:0] t;
    assign t = d;
    child u (.w(t[0]), .ow(wr));
  end
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
