package pk;
  
  parameter logic signed [7:0] P = '0;
endpackage
module top(output logic signed [7:0] o);
  always_comb o = pk::P;
endmodule
