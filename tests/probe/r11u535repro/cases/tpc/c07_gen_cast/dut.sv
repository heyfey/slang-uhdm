module sub #(parameter type T = logic [7:0], parameter bit EN = 1) (input logic [31:0] a, output T y);
  if (EN) begin : g
    assign y = T'(a);
  end else begin : h
    assign y = '0;
  end
endmodule
module dut(input logic [31:0] a, output logic [7:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
