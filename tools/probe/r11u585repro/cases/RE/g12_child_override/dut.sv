module child #(parameter real R = 1.25) (output logic [7:0] o);
  assign o = R;
endmodule
module dut (output logic [7:0] o);
  child #(.R(2.75)) u (.o(o));
endmodule
