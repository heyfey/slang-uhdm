module m(input logic [7:0] a, output logic [31:0] o);
  assign o = f(a);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
module dut(input logic [7:0] a, output logic [31:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    m u(.a(a), .o(o[i]));
  end
endmodule
