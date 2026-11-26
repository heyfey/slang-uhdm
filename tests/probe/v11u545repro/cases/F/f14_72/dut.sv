module top #(parameter int P = 0) (input logic [71:0] x, output logic [71:0] o);
  assign o = (P != 0) ? x + 72'd1 : 72'hFF_0000_0000_0000_0001;
endmodule
