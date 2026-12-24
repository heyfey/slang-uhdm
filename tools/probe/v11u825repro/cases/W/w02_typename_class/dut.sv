class Kc; int k; endclass
module top(output logic [31:0] o);
  localparam string P = $typename(Kc);
  initial $display(P);
endmodule
