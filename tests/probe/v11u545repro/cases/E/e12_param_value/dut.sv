module top #(parameter int P = 0) (output logic [7:0] o);
  localparam logic [7:0] X = (P != 0) ? 8'h1 : 8'h2;
  assign o = X;
endmodule
