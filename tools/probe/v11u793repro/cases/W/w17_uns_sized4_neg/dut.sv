module child #(parameter P = 4'd1) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o);
  child #(.P($unsigned(-4'sd1))) u (.o(o));
endmodule
