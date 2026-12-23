module child #(parameter int unsigned P = 32) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o);
  child #(.P($unsigned(-3))) u (.o(o));
endmodule
