module child #(parameter P = 8'hff) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o);
  child #(.P($unsigned(-3))) u (.o(o));
endmodule
