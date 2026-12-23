module child (output logic [7:0] o);
  wire [7:0] w = 1.25;
  assign o = w;
endmodule
module dut (output logic [7:0] o);
  child u (.o(o));
endmodule
