module sub(output logic [31:0] o);
  logic [31:0] lv;
  if (1) begin : g
    assign lv = 1'b1 ? 8'd5 : '0;
  end
  assign o = lv;
endmodule
module dut(output logic [31:0] o, output logic [31:0] o2);
  sub u(.o(o));
  sub v(.o(o2));
endmodule
