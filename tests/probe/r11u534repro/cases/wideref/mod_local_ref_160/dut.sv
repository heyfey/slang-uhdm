module top #(parameter logic [159:0] P = 160'h1e35ecba467fd1b12e958152c04fa43878a8daed,
             parameter logic [159:0] Q = P) (output logic [159:0] o);
  assign o = Q;
endmodule
