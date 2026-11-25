module child #(parameter logic [31:0][4:0] Q = {160'h1e35ecba467fd1b12e958152c04fa43878a8daed},
               parameter logic [31:0][4:0] P = Q) (output logic o);
  assign o = 1'b0;
endmodule
module top (output logic o);
  child #(.Q(160'h7)) u (.o(o));
endmodule
