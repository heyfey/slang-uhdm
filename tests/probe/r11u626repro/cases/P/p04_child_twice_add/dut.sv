module sub(output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? (32'd2 + 32'd3) : 32'd0;
  end
  assign o = g.lv;
endmodule
module dut(output logic [31:0] o, output logic [31:0] o2);
  sub u(.o(o));
  sub v(.o(o2));
endmodule
