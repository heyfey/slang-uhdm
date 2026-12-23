module child #(parameter P = 64'h0) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o);
  child #(.P(unsigned'(-1))) u (.o(o));
endmodule
