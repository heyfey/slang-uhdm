module child(b);
  output reg b = 1;
endmodule
module dut(output [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    child u(.b(o[i]));
  end
endmodule
