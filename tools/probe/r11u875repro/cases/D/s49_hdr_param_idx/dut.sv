module top #(parameter logic [7:0] P = 8'h3C) (input logic [7:0] n, output logic o);
  assign o = n[P & 8'h3];
endmodule
