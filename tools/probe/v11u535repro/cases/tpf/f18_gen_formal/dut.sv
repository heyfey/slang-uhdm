module sub #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [3:0] y);
  if (1) begin : g
    function automatic logic [3:0] pick(T [1:0] v); return v[1]; endfunction
    assign y = pick(d);
  end
endmodule
module dut(input logic [7:0] d, output logic [3:0] y0);
  sub u0(.d(d), .y(y0));
endmodule
