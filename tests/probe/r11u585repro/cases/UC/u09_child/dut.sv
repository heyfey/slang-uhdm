module child (output logic [15:0] o);
  assign o = $unsigned({4'h5, 4'h3});
endmodule
module dut (output logic [15:0] o);
  child u (.o(o));
endmodule
