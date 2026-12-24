module top #(parameter int D = 128) (output logic [31:0] o);
  localparam logic [D-1:0] P = D'(1'b1) << 7;
  assign o = D;
endmodule
