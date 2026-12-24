module top(output logic [31:0] o);
  localparam string P = $typename(real);
  initial $display(P);
endmodule
