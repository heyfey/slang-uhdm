module child #(parameter P = 32, parameter R = 8'd7) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o);
  child #(.P($unsigned(-3)), .R($unsigned(-2))) u (.o(o));
endmodule
