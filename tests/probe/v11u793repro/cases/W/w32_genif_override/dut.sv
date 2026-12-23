module child #(parameter P = 32) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o);
  if (1) begin : g
    child #(.P($unsigned(-3))) u (.o(o));
  end
endmodule
