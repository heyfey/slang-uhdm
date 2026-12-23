module child #(parameter shortreal R = 1.5) (output logic [31:0] o);
  assign o = 0;
endmodule
module dut (output logic [31:0] o);
  child #(.R(1.0e10)) u (.o(o));
endmodule
