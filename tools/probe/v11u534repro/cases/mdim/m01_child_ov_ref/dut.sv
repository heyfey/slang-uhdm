module child #(parameter logic [31:0][4:0] Q = {160'h1e35ecba467fd1b12e958152c04fa43878a8daed},
               parameter logic [31:0][4:0] P = Q) (output logic o);
  assign o = P[0][0];
endmodule
module top (output logic o);
  child #(.P(160'h5)) u (.o(o));
endmodule
