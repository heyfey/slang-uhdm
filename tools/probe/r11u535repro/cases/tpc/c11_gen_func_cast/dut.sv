module sub #(parameter type T = logic [7:0]) (input logic [31:0] a, output T y);
  for (genvar i = 0; i < 1; i++) begin : g
    function automatic T f(logic [31:0] v);
      return T'(v);
    endfunction
    assign y = f(a);
  end
endmodule
module dut(input logic [31:0] a, output logic [7:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
