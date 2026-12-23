interface bus;
  logic v;
endinterface
module cons(bus b, output logic o);
  assign o = b.v;
endmodule
module dut(bus b, output logic [1:0] o);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      cons c(.b(b), .o(o[i]));
    end
  end
endmodule
module top(output logic [1:0] o);
  bus b();
  dut d(.b(b), .o(o));
endmodule
