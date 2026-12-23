module child (input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
module dut (output logic [7:0] o);
  localparam real R = 1.25;
  child u (.i(R), .o(o));
endmodule
