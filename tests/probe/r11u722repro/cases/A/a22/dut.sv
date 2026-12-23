package pk;
  parameter logic [31:0][4:0] T = {160'h1e35ecba467fd1b12e958152c04fa43878a8daed};
endpackage
module m #(parameter logic [31:0][4:0] SP = '0) (output logic [159:0] o);
  assign o = SP;
endmodule
module dut import pk::*; (output logic [159:0] o);
  m #(.SP(T)) u (.o(o));
endmodule
