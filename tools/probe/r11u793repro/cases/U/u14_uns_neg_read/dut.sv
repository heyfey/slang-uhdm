module child #(parameter P = 32) (output logic [7:0] o);
  assign o = P;
endmodule
module dut (output logic [7:0] o);
  child #(.P($unsigned(-3))) u (.o(o));
endmodule
