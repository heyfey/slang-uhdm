package p;
  parameter logic [7:0] W = {2{4'h3}};
endpackage
module dut(output logic [7:0] o);
  import p::*;
  assign o = W;
endmodule
