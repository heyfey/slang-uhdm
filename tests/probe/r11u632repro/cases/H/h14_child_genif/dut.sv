module ch #(parameter W = 8) (input logic [W-1:0] di, output logic [W-1:0] o);
  assign o = di;
endmodule
module mid #(parameter D = 8, parameter K = 7) (input logic [D-1:0] d, output logic [7:0] y);
  if (1) begin : g
    ch #(.W(8)) u (.di(d[K:0]), .o(y));
  end
endmodule
module top (input logic [7:0] d, output logic [7:0] y);
  mid #(.K(7)) m (.d(d), .y(y));
endmodule
