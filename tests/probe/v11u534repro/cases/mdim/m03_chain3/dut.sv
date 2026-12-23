module top #(parameter logic [31:0][4:0] A = {160'h1e35ecba467fd1b12e958152c04fa43878a8daed},
             parameter logic [31:0][4:0] B = A,
             parameter logic [31:0][4:0] C = B) (output logic o);
  assign o = 1'b0;
endmodule
