interface bus;
  logic v;
  modport m(output v);
  modport s(input v);
endinterface
module prod(bus.m b);
  assign b.v = 1'b1;
endmodule
module cons(bus.s b, output logic o);
  assign o = b.v;
endmodule
module dut(output logic [1:0] o);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      bus bi();
      prod p(.b(bi.m));
      cons c(.b(bi), .o(o[i]));
    end
  end
endmodule
