package p; parameter int PW = 7; endpackage
module ch #(parameter W = 8) (input logic [W-1:0] di, output logic [W-1:0] o);
  assign o = di;
endmodule
module top (input logic [7:0] d, output logic [7:0] y);
  if (1) begin : g
    ch #(.W(8)) u (.di(d[p::PW:0]), .o(y));
  end
endmodule
