module child #(parameter real R = 2.0) (output logic [31:0] o);
  assign o = R;
endmodule
module dut (output logic [31:0] o);
  child #(.R(1.5)) u (.o(o));
endmodule
