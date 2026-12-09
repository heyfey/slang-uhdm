module ch #(parameter W = 8) (input logic [W-1:0] di, output logic [W-1:0] o);
  assign o = di;
endmodule
module top #(parameter D = 8, parameter K = 1) (input logic [D-1:0] d, output logic [7:0] y);
  for (genvar n = 0; n < K; n++) begin : g
    if (1) begin : h
      ch #(.W(D/K)) u (.di(d[D/K-1:0]), .o(y));
    end
  end
endmodule
