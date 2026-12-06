module top (output logic [31:0] o);
  assign o = $bits(union packed { logic [3:0] a; logic [3:0] b; }) + 1;
endmodule
