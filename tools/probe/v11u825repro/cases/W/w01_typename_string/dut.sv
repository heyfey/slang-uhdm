module top(output logic [31:0] o);
  localparam string P = $typename(string);
  initial $display(P);
endmodule
