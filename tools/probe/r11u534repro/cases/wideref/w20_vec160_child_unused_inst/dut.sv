package p;
  parameter logic [159:0] D = 160'h1e35ecba467fd1b12e958152c04fa43878a8daed;
endpackage
module child import p::*; #(parameter logic [159:0] P = D) (output logic o);
  assign o = 1'b0;
endmodule
module top (output logic o);
  child u (.o(o));
endmodule
