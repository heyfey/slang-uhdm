module top #(parameter int P = 255) (output logic [8-1:0] o);
  assign o = 8'(P) - 8'd1;
endmodule
