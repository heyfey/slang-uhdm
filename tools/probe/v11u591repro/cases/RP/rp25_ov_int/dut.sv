module child #(parameter real R = 1.5) (output logic [31:0] o);
  assign o = 0;
endmodule
module dut(output logic [31:0] o);
  child #(.R(64'd10000000000)) u(.o(o));
endmodule
