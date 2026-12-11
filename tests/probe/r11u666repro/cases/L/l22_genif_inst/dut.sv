module sub(input logic a, b, output logic z);
  always_comb begin
    lbl: if (a) z = b; else z = 1'b1;
  end
endmodule
module dut #(parameter P = 1)(input logic a, b, output logic z);
  if (P == 1) begin : g
    sub u(a, b, z);
  end
endmodule
