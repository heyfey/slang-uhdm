module top(output logic [31:0] o);
  localparam string P = $typename(logic [3:0]);
  initial $display(P);
endmodule
