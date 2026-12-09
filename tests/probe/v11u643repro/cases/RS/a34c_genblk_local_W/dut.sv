module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned Z = 9) (input logic [9:0] d, output logic wr);
  if (1) begin : g
    localparam int unsigned W = 9;
    logic [W:0] v;
    assign v = d;
  end
  child u (.w(d[0]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
