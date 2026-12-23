module leaf (output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? 32'd5 : 32'd0;
    assign o = lv;
  end
endmodule
module dut (output logic [31:0] o, output logic [31:0] p);
  leaf u (.o(o)); leaf v (.o(p));
endmodule
