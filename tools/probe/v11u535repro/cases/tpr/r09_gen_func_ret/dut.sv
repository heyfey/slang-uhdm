module sub #(parameter type T = logic [3:0]) (input logic [31:0] a, output logic [3:0] y);
  if (1) begin : g
    function automatic T f(logic [31:0] v); return v; endfunction
    assign y = f(a);
  end
endmodule
module dut(input logic [31:0] a, output logic [3:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
