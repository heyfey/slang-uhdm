package p;
  logic [3:-2] pv;
endpackage
module dut (input logic [5:0] s, output logic [5:0] w);
  assign w = s;
endmodule
