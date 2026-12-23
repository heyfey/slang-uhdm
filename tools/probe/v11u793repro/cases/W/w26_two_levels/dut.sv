module child #(parameter P = 32) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module mid #(parameter P = 16) (output logic [7:0] o);
  child #(.P(P)) c (.o(o));
endmodule
module dut (output logic [7:0] o);
  mid #(.P($unsigned(-3))) m (.o(o));
endmodule
