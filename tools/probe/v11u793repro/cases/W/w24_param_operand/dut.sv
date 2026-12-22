module child #(parameter P = 32) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o);
  localparam N = 3;
  child #(.P($unsigned(-N))) u (.o(o));
endmodule
