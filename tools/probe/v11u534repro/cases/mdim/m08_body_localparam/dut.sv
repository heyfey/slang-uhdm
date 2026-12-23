module top (output logic o);
  localparam logic [31:0][4:0] A = {160'h1e35ecba467fd1b12e958152c04fa43878a8daed};
  localparam logic [31:0][4:0] B = A;
  assign o = B[1][0];
endmodule
