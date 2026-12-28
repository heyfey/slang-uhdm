module top #(parameter logic [7:0] T = ~4'b0101,
             parameter [7:0] R = ~4'b0101,
             parameter int I = ~4'd5,
             parameter U = ~4'b0101) (output logic [7:0] o);
  assign o = T ^ R ^ I[7:0] ^ U;
endmodule
