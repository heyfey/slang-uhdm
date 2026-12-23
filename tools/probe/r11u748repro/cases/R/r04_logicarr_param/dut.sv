package p;
  parameter logic [1:0][3:0] PartInfo = '{4'd6, 4'd2};
endpackage
module c import p::*; #(parameter int W = 8) (output logic [7:0] q);
  assign q = W;
endmodule
module dut import p::*; (output logic [7:0] q);
  c u (.q);
endmodule
