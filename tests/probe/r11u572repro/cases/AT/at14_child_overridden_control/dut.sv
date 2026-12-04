// control: an overridden parameter is the override pipeline's
module child #(parameter byte P = 2'b10) (output logic o);
  assign o = 1'b0;
endmodule
module dut (output logic o);
  child #(.P(2'b01)) u (.o(o));
endmodule
