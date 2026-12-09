module ch #(parameter W = 8) (input logic [W-1:0] di, output logic [W-1:0] o);
  assign o = di;
endmodule
module top (input logic [7:0] d, output logic [7:0] y);
  localparam int D = 8, K = 1;
  for (genvar n = 0; n < K; n++) begin : g
    ch #(.W(D/K)) u (.di(d[D/K-1:0]), .o(y));
  end
endmodule
