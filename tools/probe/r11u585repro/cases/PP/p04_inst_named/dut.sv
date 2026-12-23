`define INST child u
module child (input logic [3:0] i, output logic [3:0] q);
  assign q = i;
endmodule
module dut (input logic [3:0] a, output logic [3:0] o, output logic [3:0] p);
  `INST (.i(a), .q(o)); assign p = a;
endmodule
